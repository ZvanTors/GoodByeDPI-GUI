"""List model backing the QML live-log view."""
from PySide6.QtCore import QAbstractListModel, QModelIndex, Qt

_MAX_ROWS = 2000


def classify(text: str) -> str:
    low = text.lstrip().lower()
    if text.startswith("───"):
        return "sep"
    if "[error]" in low:
        return "error"
    if "[warn" in low:
        return "warn"
    if low.startswith(("error", "failed", "fatal")):
        return "error"
    if low.startswith(("warning", "warn")):
        return "warn"
    return "ok"


class LogModel(QAbstractListModel):
    TextRole = Qt.UserRole + 1
    LevelRole = Qt.UserRole + 2

    def __init__(self, parent=None) -> None:
        super().__init__(parent)
        self._rows: list[tuple[str, str]] = []

    def roleNames(self):
        return {self.TextRole: b"text", self.LevelRole: b"level"}

    def rowCount(self, parent=QModelIndex()) -> int:
        return 0 if parent.isValid() else len(self._rows)

    def data(self, index, role=Qt.DisplayRole):
        if not index.isValid() or not (0 <= index.row() < len(self._rows)):
            return None
        text, level = self._rows[index.row()]
        if role == self.TextRole:
            return text
        if role == self.LevelRole:
            return level
        return None

    def append_text(self, text: str) -> None:
        lines = text.splitlines() or [""]
        if len(self._rows) + len(lines) > _MAX_ROWS:
            excess = len(self._rows) + len(lines) - _MAX_ROWS
            self.beginRemoveRows(QModelIndex(), 0, excess - 1)
            del self._rows[:excess]
            self.endRemoveRows()
        first = len(self._rows)
        self.beginInsertRows(QModelIndex(), first, first + len(lines) - 1)
        self._rows.extend((line, classify(line)) for line in lines)
        self.endInsertRows()

    def clear(self) -> None:
        self.beginResetModel()
        self._rows.clear()
        self.endResetModel()

    def to_plain_text(self) -> str:
        return "\n".join(text for text, _ in self._rows)
