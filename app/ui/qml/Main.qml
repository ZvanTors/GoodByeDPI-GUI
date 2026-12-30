import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Shapes
import "components"

ApplicationWindow {
    id: root
    visible: true
    title: "GoodByeDPI GUI"
    color: Theme.bg
    minimumWidth: 720
    minimumHeight: 620
    font.family: Theme.fontFamily

    x: backend.initialRect.x
    y: backend.initialRect.y
    width: backend.initialRect.width
    height: backend.initialRect.height

    Component.onCompleted: backend.attachWindow(root)

    onClosing: function(close) {
        close.accepted = false
        closeDialog.open()
    }

    // ---- Aurora background -----------------------------------------
    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#0A0D18" }
            GradientStop { position: 1.0; color: Theme.bg }
        }
    }
    Shape {
        anchors.fill: parent
        ShapePath {
            strokeColor: "transparent"
            fillGradient: RadialGradient {
                centerX: root.width * 0.18
                centerY: -80
                centerRadius: root.width * 0.55
                focalX: centerX
                focalY: centerY
                GradientStop { position: 0.0; color: Qt.rgba(0.55, 0.48, 1.0, 0.14) }
                GradientStop { position: 1.0; color: "transparent" }
            }
            PathRectangle { width: root.width; height: root.height }
        }
        ShapePath {
            strokeColor: "transparent"
            fillGradient: RadialGradient {
                centerX: root.width * 0.86
                centerY: root.height * 0.08
                centerRadius: root.width * 0.5
                focalX: centerX
                focalY: centerY
                GradientStop { position: 0.0; color: Qt.rgba(0.22, 0.74, 0.97, 0.09) }
                GradientStop { position: 1.0; color: "transparent" }
            }
            PathRectangle { width: root.width; height: root.height }
        }
    }

    // ---- Layout ------------------------------------------------------
    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 22
        spacing: 14
        objectName: "rootCol"

        // Header
        RowLayout {
            Layout.fillWidth: true
            spacing: 14
            objectName: "headerRow"

            Rectangle {
                width: 46; height: 46; radius: 13
                gradient: Gradient {
                    orientation: Gradient.Horizontal
                    GradientStop { position: 0.0; color: Theme.accent }
                    GradientStop { position: 1.0; color: Theme.accent2 }
                }
                Text {
                    anchors.centerIn: parent
                    text: "🛡"
                    font.pixelSize: 22
                }
            }
            ColumnLayout {
                spacing: 2
                Layout.fillWidth: true
                Layout.minimumWidth: 0
                Text {
                    text: "GoodByeDPI GUI"
                    color: Theme.text
                    font.pixelSize: 19
                    font.weight: Font.Bold
                    Layout.fillWidth: true
                    elide: Text.ElideRight
                }
                Text {
                    text: "Bypass Deep Packet Inspection on Windows"
                    color: Theme.textDim
                    font.pixelSize: 11
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    elide: Text.ElideRight
                }
            }
            Item { Layout.fillWidth: true }

            Rectangle {
                radius: 12
                implicitWidth: verLbl.implicitWidth + 26
                implicitHeight: 28
                color: verMa.containsMouse ? Theme.surfaceHi : Theme.surface
                border.color: verMa.containsMouse ? Theme.borderHi : Theme.border
                border.width: 1
                Behavior on color { ColorAnimation { duration: 120 } }
                Text {
                    id: verLbl
                    anchors.centerIn: parent
                    text: "v" + backend.about.version
                    color: Theme.accent
                    font.pixelSize: 11
                    font.weight: Font.Bold
                }
                MouseArea {
                    id: verMa
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: aboutDialog.open()
                }
            }
        }

        // Settings card
        GlassCard {
            Layout.fillWidth: true
            objectName: "settingsCard"

            SectionLabel { text: "Mode" }

            RowLayout {
                Layout.fillWidth: true
                spacing: 12
                objectName: "modeRow"
                Repeater {
                    model: backend.modes
                    ModeCard {
                        required property var modelData
                        required property int index
                        preset: modelData
                        selected: backend.modeIndex === index
                        interactive: !backend.running
                        onClicked: backend.setModeIndex(index)
                    }
                }
            }

            // Custom arguments — animated reveal
            Item {
                id: customSection
                Layout.fillWidth: true
                property bool shown: backend.modeIndex === backend.customModeIndex
                implicitHeight: shown ? customCol.implicitHeight : 0
                opacity: shown ? 1.0 : 0.0
                clip: true
                Behavior on implicitHeight {
                    NumberAnimation { duration: 220; easing.type: Easing.InOutCubic }
                }
                Behavior on opacity { NumberAnimation { duration: 180 } }

                ColumnLayout {
                    id: customCol
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.top: parent.top
                    spacing: 6

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 10

                        TextField {
                            id: argsField
                            Layout.fillWidth: true
                            placeholderText: "e.g.  -f 2 -e 40 --native-frag --reverse-frag"
                            readOnly: backend.running
                            color: Theme.text
                            placeholderTextColor: Theme.textFaint
                            selectedTextColor: "#0B0E16"
                            selectionColor: Theme.accent
                            font.family: Theme.monoFamily
                            font.pixelSize: 13
                            background: Rectangle {
                                radius: 10
                                color: Theme.surfaceDeep
                                border.color: argsField.activeFocus ? Theme.accent : Theme.border
                                border.width: 1
                            }
                            onTextEdited: backend.setCustomArgs(text)
                            Component.onCompleted: text = backend.customArgs
                        }
                        GhostButton {
                            label: "📖"
                            implicitWidth: 44
                            implicitHeight: 40
                            enabled: !backend.running
                            onClicked: guideDialog.open()
                        }
                    }

                    Text {
                        id: validationLbl
                        Layout.fillWidth: true
                        elide: Text.ElideRight
                        font.pixelSize: 11
                        font.weight: Font.DemiBold
                        property var errs: backend.argsErrors
                        property var warns: backend.argsWarnings
                        visible: text !== ""
                        text: errs.length > 0
                              ? "✕  " + errs[0] + (errs.length > 1 ? "   (+" + (errs.length - 1) + " more)" : "")
                              : warns.length > 0
                              ? "⚠  " + warns[0] + (warns.length > 1 ? "   (+" + (warns.length - 1) + " more)" : "")
                              : backend.customArgs.trim() !== "" ? "✓  Arguments look valid" : ""
                        color: errs.length > 0 ? Theme.danger
                             : warns.length > 0 ? Theme.warning
                             : Theme.success

                        HintTip {
                            id: validationTip
                            y: validationLbl.height + 4
                            text: validationLbl.errs.map(function(e) { return "✕  " + e })
                                  .concat(validationLbl.warns.map(function(w) { return "⚠  " + w }))
                                  .join("\n")
                        }
                        HoverHandler { id: validationHover }
                        Connections {
                            target: validationHover
                            function onHoveredChanged() {
                                if (validationHover.hovered
                                        && (validationLbl.errs.length > 1 || validationLbl.warns.length > 0))
                                    validationTip.open()
                                else
                                    validationTip.close()
                            }
                        }
                    }
                }
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 10
                ToggleSwitch {
                    checked: backend.autostart
                    onToggled: function(checked) { backend.setAutostart(checked) }
                }
                Text {
                    text: "Run on Windows startup  (Task Scheduler)"
                    color: Theme.textDim
                    font.pixelSize: 12
                }
                Item { Layout.fillWidth: true }
            }
        }

        // Controls
        RowLayout {
            Layout.fillWidth: true
            spacing: 12

            ActionButton {
                label: "▶  Start"
                gradA: Theme.success
                gradB: Theme.successDeep
                textColor: "#052E22"
                active: !backend.running
                onClicked: backend.start()
            }
            ActionButton {
                label: "⏹  Stop"
                gradA: Theme.danger
                gradB: Theme.dangerDeep
                textColor: "#3F0D1B"
                active: backend.running
                onClicked: backend.stop()
            }
            Item { implicitWidth: 8 }
            StatusPill { running: backend.running }
            UptimeChip { since: backend.runningSince }
            Item { Layout.fillWidth: true }
        }

        // Output card
        GlassCard {
            Layout.fillWidth: true
            Layout.fillHeight: true

            RowLayout {
                Layout.fillWidth: true
                spacing: 8
                SectionLabel { text: "Output" }
                Item { Layout.fillWidth: true }
                GhostButton {
                    label: "📂  Open log folder"
                    onClicked: backend.openLogFolder()
                }
                GhostButton {
                    label: "Clear"
                    onClicked: backend.clearLog()
                }
                GhostButton {
                    label: "Copy"
                    onClicked: backend.copyLog()
                }
            }

            LogView {
                Layout.fillWidth: true
                Layout.fillHeight: true
            }
        }

        // Footer
        RowLayout {
            Layout.fillWidth: true
            spacing: 12
            objectName: "footerRow"

            GhostButton {
                label: backend.updateBusy ? "🔄  Checking…" : "🔄  Check for updates"
                enabled: !backend.updateBusy
                onClicked: backend.checkForUpdates()
            }
            Rectangle {
                visible: backend.updateBusy
                width: 9; height: 9; radius: 5
                color: Theme.info
                SequentialAnimation on opacity {
                    running: backend.updateBusy
                    loops: Animation.Infinite
                    NumberAnimation { to: 0.3; duration: 600; easing.type: Easing.InOutSine }
                    NumberAnimation { to: 1.0; duration: 600; easing.type: Easing.InOutSine }
                }
            }
            GhostButton {
                label: "❤  Donate"
                tint: Theme.danger
                onClicked: donateDialog.open()
            }
            Item { Layout.fillWidth: true }

            Rectangle {
                radius: 13
                implicitHeight: 28
                implicitWidth: creditRow.implicitWidth + 26
                color: Theme.alpha(Theme.surface, 0.7)
                border.color: Theme.border
                border.width: 1
                RowLayout {
                    id: creditRow
                    anchors.centerIn: parent
                    spacing: 6
                    Text { text: "❤"; color: Theme.danger; font.pixelSize: 10 }
                    Text {
                        text: "Made with"
                        color: Theme.textFaint
                        font.pixelSize: 10
                    }
                    Text {
                        text: backend.about.author
                        color: Theme.accent
                        font.pixelSize: 10
                        font.weight: Font.Bold
                    }
                    Text { text: "·"; color: Theme.textFaint; font.pixelSize: 10 }
                    Text {
                        text: backend.about.brand
                        color: Theme.success
                        font.pixelSize: 10
                        font.weight: Font.Bold
                    }
                }
            }
        }
    }

    // ---- Overlays ------------------------------------------------------
    ToastHost {
        id: toastHost
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.margins: 18
        z: 100
    }

    CloseChoiceDialog {
        id: closeDialog
        objectName: "closeDialog"
        onChosen: function(choice) {
            if (choice === "exit") backend.exitApp()
            else if (choice === "tray") backend.hideToTray()
        }
    }
    ConfirmDialog {
        id: confirmDialog
        objectName: "confirmDialog"
        title: "Invalid Arguments"
        confirmLabel: "Start anyway"
        message: "The custom arguments contain errors:\n\n"
                 + backend.argsErrors.map(function(e) { return "•  " + e }).join("\n")
                 + "\n\nDo you want to start anyway?"
        onConfirmed: backend.start(true)
    }
    ErrorDialog { id: errorDialog; objectName: "errorDialog" }
    UpdateDialog { id: updateDialog; objectName: "updateDialog" }
    AboutDialog { id: aboutDialog; objectName: "aboutDialog" }
    DonateDialog { id: donateDialog; objectName: "donateDialog" }
    ArgsGuideDialog { id: guideDialog; objectName: "guideDialog" }

    Connections {
        target: backend
        function onToast(message, kind, duration) {
            toastHost.show(message, kind, duration)
        }
        function onErrorRaised(title, message) {
            errorDialog.title = title
            errorDialog.message = message
            errorDialog.open()
        }
        function onConfirmInvalidArgs() { confirmDialog.open() }
        function onUpdateAvailable(version) {
            updateDialog.latest = version
            updateDialog.open()
        }
        function onShowRequested() {
            root.show()
            root.raise()
            root.requestActivate()
        }
    }

    Connections {
        target: backend
        function onCustomArgsChanged() {
            if (argsField.text !== backend.customArgs)
                argsField.text = backend.customArgs
        }
    }
}
