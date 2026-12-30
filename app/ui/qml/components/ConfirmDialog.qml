import QtQuick
import QtQuick.Layouts
import ".."

AppDialog {
    id: dlg
    property string message: ""
    property string confirmLabel: "Confirm"
    signal confirmed()

    width: 460

    Text {
        text: dlg.message
        color: Theme.textDim
        font.family: Theme.fontFamily
        font.pixelSize: 12
        wrapMode: Text.Wrap
        Layout.fillWidth: true
    }

    RowLayout {
        Layout.fillWidth: true
        spacing: 10
        Item { Layout.fillWidth: true }
        GhostButton {
            label: "Cancel"
            onClicked: dlg.close()
        }
        PrimaryButton {
            label: dlg.confirmLabel
            onClicked: { dlg.confirmed(); dlg.close() }
        }
    }
}
