import QtQuick
import ".."

Item {
    id: root
    property string label: ""
    signal clicked()

    implicitWidth: Math.max(110, lbl.implicitWidth + 40)
    implicitHeight: 40
    scale: ma.pressed ? 0.97 : 1.0
    Behavior on scale {
        NumberAnimation { duration: 120; easing.type: Easing.OutCubic }
    }

    Rectangle {
        anchors.fill: parent
        radius: 11
        gradient: Gradient {
            orientation: Gradient.Horizontal
            GradientStop { position: 0.0; color: Theme.accent }
            GradientStop { position: 1.0; color: Theme.accent2 }
        }
    }
    Rectangle {
        anchors.fill: parent
        radius: 11
        color: "#FFFFFF"
        opacity: ma.containsMouse ? (ma.pressed ? 0.14 : 0.08) : 0
        Behavior on opacity { NumberAnimation { duration: 120 } }
    }

    Text {
        id: lbl
        anchors.centerIn: parent
        text: root.label
        color: "#0B0E16"
        font.family: Theme.fontFamily
        font.pixelSize: 13
        font.weight: Font.Bold
    }

    MouseArea {
        id: ma
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
}
