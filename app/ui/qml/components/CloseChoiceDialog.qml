import QtQuick
import QtQuick.Layouts
import ".."

AppDialog {
    id: dlg
    title: "Exit Options"
    width: 440
    signal chosen(string choice)

    Text {
        text: "What would you like to do?"
        color: Theme.textDim
        font.family: Theme.fontFamily
        font.pixelSize: 12
        Layout.fillWidth: true
    }

    RowLayout {
        Layout.fillWidth: true
        spacing: 10

        GhostButton {
            label: "Exit"
            tint: Theme.danger
            onClicked: { dlg.chosen("exit"); dlg.close() }
        }
        Item { Layout.fillWidth: true }
        GhostButton {
            label: "Cancel"
            onClicked: { dlg.chosen("cancel"); dlg.close() }
        }
        PrimaryButton {
            label: "Minimize to Tray"
            onClicked: { dlg.chosen("tray"); dlg.close() }
        }
    }
}
