import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import ".."

Popup {
    id: dlg
    property string title: ""
    default property alias content: body.data

    modal: true
    anchors.centerIn: Overlay.overlay
    width: 480
    padding: 0
    closePolicy: Popup.CloseOnEscape
    transformOrigin: Popup.Center

    Overlay.modal: Rectangle {
        color: Qt.rgba(0, 0, 0, 0.55)
    }

    background: Rectangle {
        radius: Theme.radius
        color: Theme.bgSoft
        border.color: Theme.borderHi
        border.width: 1
    }

    enter: Transition {
        NumberAnimation { property: "opacity"; from: 0; to: 1; duration: 160 }
        NumberAnimation {
            property: "scale"; from: 0.94; to: 1
            duration: 180; easing.type: Easing.OutCubic
        }
    }
    exit: Transition {
        NumberAnimation { property: "opacity"; from: 1; to: 0; duration: 120 }
    }

    contentItem: ColumnLayout {
        spacing: 16

        RowLayout {
            Layout.fillWidth: true
            Layout.topMargin: 20
            Layout.leftMargin: 22
            Layout.rightMargin: 16
            spacing: 10

            Text {
                text: dlg.title
                color: Theme.text
                font.family: Theme.fontFamily
                font.pixelSize: 16
                font.weight: Font.Bold
                Layout.fillWidth: true
            }
            Text {
                text: "✕"
                color: closeMa.containsMouse ? Theme.text : Theme.textFaint
                font.pixelSize: 14
                MouseArea {
                    id: closeMa
                    anchors.fill: parent
                    anchors.margins: -8
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: dlg.close()
                }
            }
        }

        ColumnLayout {
            id: body
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.leftMargin: 22
            Layout.rightMargin: 22
            Layout.bottomMargin: 22
            spacing: 14
        }
    }
}
