"""Application controller: QML backend owning state, process, tray, updater."""
import logging
import os
import subprocess
import time

from PySide6.QtCore import (
    QObject, QProcess, QTimer, Property, Signal, Slot, QUrl,
)
from PySide6.QtGui import QDesktopServices
from PySide6.QtWidgets import QApplication

from app.constants import (
    APP_VERSION,
    DPI_EXE_REL,
    MODE_PRESETS,
    CUSTOM_MODE_INDEX,
    TASK_NAME,
    DONATION_WALLETS,
    AUTHOR_NAME,
    AUTHOR_BRAND,
    GITHUB_URL,
    WIKI_URL,
    RELEASES_PAGE,
    LANDING_URL,
    DONATE_PAGE_URL,
    GOODBYEDPI_URL,
    PYSIDE_URL,
    WINDIVERT_URL,
    download_url,
)
from app.settings import AppSettings
from app.ui.tray import TrayManager
from app.core.updater import UpdateChecker
from app.core.log_model import LogModel
from app.utils import executable_path, resource_path
from app.validator import validate_args

log = logging.getLogger(__name__)

DPI_EXE = resource_path(DPI_EXE_REL)

_STOP_GRACE_MS = 1500
_SCHTASKS_TIMEOUT_S = 10


class AppController(QObject):
    """Exposes application state to QML via properties, signals and slots."""

    runningChanged = Signal()
    modeIndexChanged = Signal()
    customArgsChanged = Signal()
    validationChanged = Signal()
    autostartChanged = Signal()
    updateBusyChanged = Signal()
    runningSinceChanged = Signal()

    toast = Signal(str, str, int)               # message, kind, duration ms
    errorRaised = Signal(str, str)              # title, message
    confirmInvalidArgs = Signal()
    updateAvailable = Signal(str)               # latest version
    showRequested = Signal()

    def __init__(self) -> None:
        super().__init__()

        self.settings = AppSettings()
        self.tray = TrayManager(self)
        self.updater = UpdateChecker(self)
        self.log_model = LogModel(self)

        self.process: QProcess | None = None
        self._running = False
        self._stopping = False
        self._running_since = 0
        self._update_busy = False
        self._window: QObject | None = None

        self._mode_index = self.settings.mode_index
        self._saved_custom_args = self.settings.custom_args
        self._custom_args = (
            self._saved_custom_args
            if self._mode_index == CUSTOM_MODE_INDEX else ""
        )
        self._errors: list[str] = []
        self._warnings: list[str] = []
        self._autostart = self._is_autostart_enabled()
        self._initial_rect = self._compute_initial_rect()

        self._wire_signals()
        self._revalidate()

    # ------------------------------------------------------------------
    def _wire_signals(self) -> None:
        self.tray.start_requested.connect(self.start)
        self.tray.stop_requested.connect(self.stop)
        self.tray.exit_requested.connect(self.exitApp)
        self.tray.restore_requested.connect(self.showRequested.emit)

        self.updater.update_available.connect(self.updateAvailable.emit)
        self.updater.up_to_date.connect(self._on_up_to_date)
        self.updater.error.connect(self._on_update_error)
        self.updater.finished.connect(self._on_update_finished)

    def _compute_initial_rect(self) -> dict:
        s = self.settings
        screen = QApplication.primaryScreen()
        avail = screen.availableGeometry() if screen else None
        aw = avail.width() if avail else 1280
        ah = avail.height() if avail else 800

        w = s.win_w or min(920, int(aw * 0.66))
        h = s.win_h or min(760, int(ah * 0.82))
        w = max(720, min(w, aw))
        h = max(620, min(h, ah))

        if s.win_x is not None and s.win_y is not None and avail:
            x = max(avail.left(), min(s.win_x, avail.right() - 120))
            y = max(avail.top(), min(s.win_y, avail.bottom() - 120))
        elif avail:
            x = avail.center().x() - w // 2
            y = avail.center().y() - h // 2
        else:
            x, y = 100, 100
        return {"x": x, "y": y, "width": w, "height": h}

    # ------------------------------------------------------------------
    # Properties exposed to QML
    # ------------------------------------------------------------------
    @Property(bool, notify=runningChanged)
    def running(self) -> bool:
        return self._running

    @Property(int, notify=modeIndexChanged)
    def modeIndex(self) -> int:
        return self._mode_index

    @Property(str, notify=customArgsChanged)
    def customArgs(self) -> str:
        return self._custom_args

    @Property("QStringList", notify=validationChanged)
    def argsErrors(self) -> list[str]:
        return self._errors

    @Property("QStringList", notify=validationChanged)
    def argsWarnings(self) -> list[str]:
        return self._warnings

    @Property(bool, notify=autostartChanged)
    def autostart(self) -> bool:
        return self._autostart

    @Property(bool, notify=updateBusyChanged)
    def updateBusy(self) -> bool:
        return self._update_busy

    @Property(float, notify=runningSinceChanged)
    def runningSince(self) -> float:
        return self._running_since

    @Property(QObject, constant=True)
    def logModel(self) -> QObject:
        return self.log_model

    @Property("QVariantList", constant=True)
    def modes(self) -> list:
        return [m._asdict() for m in MODE_PRESETS]

    @Property(int, constant=True)
    def customModeIndex(self) -> int:
        return CUSTOM_MODE_INDEX

    @Property("QVariantList", constant=True)
    def wallets(self) -> list:
        return DONATION_WALLETS

    @Property("QVariantMap", constant=True)
    def about(self) -> dict:
        return {
            "version": APP_VERSION,
            "author": AUTHOR_NAME,
            "brand": AUTHOR_BRAND,
            "github": GITHUB_URL,
            "wiki": WIKI_URL,
            "releases": RELEASES_PAGE,
            "landing": LANDING_URL,
            "donate": DONATE_PAGE_URL,
            "goodbyedpi": GOODBYEDPI_URL,
            "pyside": PYSIDE_URL,
            "windivert": WINDIVERT_URL,
        }

    @Property("QVariantMap", constant=True)
    def initialRect(self) -> dict:
        return self._initial_rect

    # ------------------------------------------------------------------
    # Lifecycle
    # ------------------------------------------------------------------
    @Slot(QObject)
    def attachWindow(self, window: QObject) -> None:
        self._window = window

    def show(self) -> None:
        self.tray.show()
        self.tray.set_running(False)
        self.updater.check_async(manual=False)

    def _set_running(self, running: bool) -> None:
        if self._running == running:
            return
        self._running = running
        self._running_since = int(time.time() * 1000) if running else 0
        self.runningChanged.emit()
        self.runningSinceChanged.emit()
        self.tray.set_running(running)

    # ------------------------------------------------------------------
    # Start / Stop
    # ------------------------------------------------------------------
    @Slot()
    @Slot(bool)
    def start(self, force: bool = False) -> None:
        if self._running:
            return

        idx = self._mode_index
        self.settings.mode_index = idx

        if idx == CUSTOM_MODE_INDEX:
            custom = self._custom_args.strip()
            self.settings.custom_args = custom
            self._saved_custom_args = custom

            result = validate_args(custom)
            if result.has_errors and not force:
                self.confirmInvalidArgs.emit()
                return
            args = custom.split() if custom else []
        else:
            self.settings.custom_args = self._saved_custom_args
            args = list(MODE_PRESETS[idx].args)

        self.settings.sync()

        if not os.path.exists(DPI_EXE):
            log.error("GoodbyeDPI executable missing at %s", DPI_EXE)
            self.errorRaised.emit(
                "Error", f"GoodbyeDPI executable not found:\n{DPI_EXE}",
            )
            return

        try:
            self.process = QProcess(self)
            self.process.setProgram(DPI_EXE)
            self.process.setArguments(args)
            self.process.setProcessChannelMode(QProcess.MergedChannels)
            self.process.readyReadStandardOutput.connect(self._handle_output)
            self.process.finished.connect(self._on_process_finished)
            self.process.errorOccurred.connect(self._on_process_error)

            self.process.start()
            if not self.process.waitForStarted(3000):
                raise RuntimeError("waitForStarted timed out")
        except Exception as exc:
            log.exception("Failed to start GoodbyeDPI: %s", exc)
            self._reset_after_start_failure()
            self.errorRaised.emit(
                "Error",
                "Failed to start GoodbyeDPI.\n"
                "Make sure the app is running as Administrator.",
            )
            return

        self._set_running(True)
        self.log_model.append_text("─── GoodbyeDPI started ───")

    @Slot()
    def stop(self) -> None:
        if not self._running or self.process is None or self._stopping:
            return
        self._stopping = True
        log.info("Stopping GoodbyeDPI (graceful)")
        self.process.terminate()
        QTimer.singleShot(_STOP_GRACE_MS, self._force_kill_if_needed)

    def _force_kill_if_needed(self) -> None:
        if (self._stopping
                and self.process is not None
                and self.process.state() != QProcess.NotRunning):
            log.warning("Process did not exit in time; killing")
            self.process.kill()

    @Slot()
    def _handle_output(self) -> None:
        proc = self.process
        if proc is None:
            return
        try:
            data = proc.readAllStandardOutput()
            if data:
                text = bytes(data).decode("utf-8", errors="replace").rstrip()
                self.log_model.append_text(text)
        except RuntimeError as exc:
            log.debug("readAll after process deleted: %s", exc)

    def _on_process_finished(self, *_):
        if not self._running:
            return
        self._stopping = False
        self._set_running(False)
        self.log_model.append_text("─── GoodbyeDPI stopped ───")
        if self.process is not None:
            self.process.deleteLater()
            self.process = None

    def _on_process_error(self, error) -> None:
        if error == QProcess.FailedToStart:
            self.log_model.append_text("[error] Process failed to start.")
            log.error("QProcess failed to start")
            self._reset_after_start_failure()

    def _reset_after_start_failure(self) -> None:
        self._stopping = False
        if self.process is not None:
            try:
                if self.process.state() != QProcess.NotRunning:
                    self.process.kill()
                    self.process.waitForFinished(2000)
            except RuntimeError:
                pass
            self.process.deleteLater()
            self.process = None
        self._set_running(False)

    # ------------------------------------------------------------------
    # Mode / custom args
    # ------------------------------------------------------------------
    @Slot(int)
    def setModeIndex(self, idx: int) -> None:
        if self._running:
            return
        idx = max(0, min(int(idx), len(MODE_PRESETS) - 1))
        if idx == self._mode_index:
            return
        if idx == CUSTOM_MODE_INDEX:
            self._custom_args = self._saved_custom_args
            self.customArgsChanged.emit()
        else:
            self._saved_custom_args = self._custom_args
        self._mode_index = idx
        self.modeIndexChanged.emit()
        self._revalidate()

    @Slot(str)
    def setCustomArgs(self, text: str) -> None:
        if self._running or text == self._custom_args:
            return
        self._custom_args = text
        self._saved_custom_args = text
        self.customArgsChanged.emit()
        self._revalidate()

    def _revalidate(self) -> None:
        result = validate_args(self._custom_args)
        self._errors = result.errors
        self._warnings = result.warnings
        self.validationChanged.emit()

    # ------------------------------------------------------------------
    # Autostart (Task Scheduler)
    # ------------------------------------------------------------------
    def _is_autostart_enabled(self) -> bool:
        try:
            r = subprocess.run(
                ["schtasks", "/query", "/tn", TASK_NAME,
                 "/fo", "CSV", "/nh"],
                capture_output=True, text=True,
                timeout=_SCHTASKS_TIMEOUT_S, shell=False,
            )
            if r.returncode != 0:
                return False
            first_line = (r.stdout or "").strip().splitlines()[0] \
                if r.stdout else ""
            return (
                first_line.startswith(f'"{TASK_NAME}"')
                or first_line.startswith(f"{TASK_NAME},")
            )
        except Exception as exc:
            log.debug("autostart query failed: %s", exc)
            return False

    @Slot(bool)
    def setAutostart(self, checked: bool) -> None:
        try:
            if checked:
                exe = executable_path()
                subprocess.run(
                    ["schtasks", "/delete", "/tn", TASK_NAME, "/f"],
                    capture_output=True, shell=False,
                    timeout=_SCHTASKS_TIMEOUT_S,
                )
                subprocess.run(
                    ["schtasks", "/create", "/tn", TASK_NAME,
                     "/tr", f'"{exe}"', "/sc", "onlogon",
                     "/rl", "highest", "/f"],
                    capture_output=True, check=True, text=True,
                    timeout=_SCHTASKS_TIMEOUT_S, shell=False,
                )
                self.toast.emit("Startup task created", "success", 3500)
            else:
                subprocess.run(
                    ["schtasks", "/delete", "/tn", TASK_NAME, "/f"],
                    capture_output=True, check=True, text=True,
                    timeout=_SCHTASKS_TIMEOUT_S, shell=False,
                )
                self.toast.emit("Startup task removed", "success", 3500)
        except subprocess.TimeoutExpired:
            log.error("schtasks timed out")
            self.errorRaised.emit(
                "Error", "The system command timed out. Please try again.",
            )
        except subprocess.CalledProcessError as exc:
            log.error("schtasks failed: %s", exc)
            self.errorRaised.emit(
                "Error",
                f"Failed to update task:\n{exc.stderr or exc.stdout or exc}",
            )
        except Exception as exc:
            log.exception("Unexpected error updating autostart")
            self.errorRaised.emit("Error", f"Unexpected error:\n{exc}")
        finally:
            self._autostart = self._is_autostart_enabled()
            self.autostartChanged.emit()

    # ------------------------------------------------------------------
    # Window / tray / exit
    # ------------------------------------------------------------------
    @Slot()
    def hideToTray(self) -> None:
        if self._window is not None:
            self._window.setProperty("visible", False)
        self.tray.show()

    @Slot()
    def exitApp(self) -> None:
        if self.process is not None and self._running:
            try:
                self.process.kill()
                self.process.waitForFinished(2000)
            except Exception as exc:
                log.warning("Error while killing process on exit: %s", exc)

        try:
            if self._window is not None:
                self.settings.set_window_rect(
                    int(self._window.property("x")),
                    int(self._window.property("y")),
                    int(self._window.property("width")),
                    int(self._window.property("height")),
                )
            self.settings.sync()
        except Exception as exc:
            log.warning("Could not persist geometry on exit: %s", exc)

        self.tray.hide()
        QApplication.quit()

    # ------------------------------------------------------------------
    # Log actions
    # ------------------------------------------------------------------
    @Slot()
    def clearLog(self) -> None:
        self.log_model.clear()

    @Slot()
    def copyLog(self) -> None:
        text = self.log_model.to_plain_text()
        if not text.strip():
            self.toast.emit("The log is empty", "warning", 3500)
            return
        try:
            QApplication.clipboard().setText(text)
            self.toast.emit("Log copied to clipboard", "success", 3500)
        except Exception as exc:
            log.exception("copy_log failed: %s", exc)
            self.toast.emit("Could not copy log", "error", 3500)

    @Slot()
    def openLogFolder(self) -> None:
        try:
            from app.core.logging_setup import get_log_dir
            ok = QDesktopServices.openUrl(QUrl.fromLocalFile(get_log_dir()))
            if not ok:
                raise OSError("openUrl failed")
        except Exception as exc:
            log.exception("open_log_folder failed: %s", exc)
            self.toast.emit("Could not open log folder", "error", 3500)

    @Slot(str)
    def copyText(self, text: str) -> None:
        try:
            QApplication.clipboard().setText(text)
        except Exception as exc:
            log.warning("clipboard write failed: %s", exc)
            self.toast.emit("Could not copy to clipboard", "error", 3500)

    @Slot(str)
    def openUrl(self, url: str) -> None:
        if not QDesktopServices.openUrl(QUrl(url)):
            log.warning("openUrl returned False for %s", url)
            self.toast.emit(
                "Could not open browser — copy the URL manually",
                "warning", 4000,
            )

    # ------------------------------------------------------------------
    # Updates
    # ------------------------------------------------------------------
    @Slot()
    def checkForUpdates(self) -> None:
        if not self.updater.check_async(manual=True):
            return
        self._update_busy = True
        self.updateBusyChanged.emit()

    def _on_update_finished(self) -> None:
        self._update_busy = False
        self.updateBusyChanged.emit()

    def _on_up_to_date(self) -> None:
        self.toast.emit(
            f"You're on the latest version (v{APP_VERSION})", "success", 4000,
        )

    def _on_update_error(self) -> None:
        self.toast.emit(
            "Couldn't check for updates — verify your connection",
            "warning", 4500,
        )

    @Slot(str)
    def downloadUpdate(self, version: str) -> None:
        try:
            url = download_url(version)
        except ValueError as exc:
            log.error("Bad version for download: %s", exc)
            self.toast.emit("Invalid download URL", "error", 3500)
            return
        self.openUrl(url)
