import QtQuick
import QtQuick.Layouts
import ".."

AppDialog {
    id: dlg
    property string latest: ""
    title: "Update Available"
    width: 480

    Text {
        text: "A new version of GoodByeDPI GUI is ready.\n"
              + "Download it now to get the latest improvements."
        color: Theme.textDim
        font.family: Theme.fontFamily
        font.pixelSize: 12
        wrapMode: Text.Wrap
        Layout.fillWidth: true
    }

    RowLayout {
        Layout.fillWidth: true
        spacing: 12

        component VersionCard: Rectangle {
            property string caption: ""
            property string value: ""
            property bool highlight: false
            Layout.fillWidth: true
            implicitHeight: 84
            radius: 12
            color: highlight ? Theme.alpha(Theme.success, 0.08)
                             : Theme.alpha(Theme.info, 0.06)
            border.color: highlight ? Theme.alpha(Theme.success, 0.35)
                                    : Theme.alpha(Theme.info, 0.30)
            border.width: 1
            ColumnLayout {
                anchors.centerIn: parent
                spacing: 3
                Text {
                    text: caption
                    color: Theme.textFaint
                    font.family: Theme.fontFamily
                    font.pixelSize: 9
                    font.weight: Font.Bold
                    font.letterSpacing: 1.2
                    Layout.alignment: Qt.AlignHCenter
                }
                Text {
                    text: value
                    color: highlight ? Theme.success : Theme.info
                    font.family: Theme.fontFamily
                    font.pixelSize: 22
                    font.weight: Font.Bold
                    Layout.alignment: Qt.AlignHCenter
                }
            }
        }

        VersionCard {
            caption: "CURRENT"
            value: "v" + backend.about.version
        }
        Text {
            text: "→"
            color: Theme.textFaint
            font.pixelSize: 20
        }
        VersionCard {
            caption: "LATEST"
            value: "v" + dlg.latest
            highlight: true
        }
    }

    RowLayout {
        Layout.fillWidth: true
        spacing: 10
        Item { Layout.fillWidth: true }
        GhostButton {
            label: "Later"
            onClicked: dlg.close()
        }
        PrimaryButton {
            label: "⬇  Download"
            onClicked: { backend.downloadUpdate(dlg.latest); dlg.close() }
        }
    }
}
