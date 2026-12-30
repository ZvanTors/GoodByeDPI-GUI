import QtQuick
import QtQuick.Layouts
import ".."

AppDialog {
    id: dlg
    property string message: ""

    width: 460
    title: "Error"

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
        Item { Layout.fillWidth: true }
        PrimaryButton {
            label: "OK"
            onClicked: dlg.close()
        }
    }
}
