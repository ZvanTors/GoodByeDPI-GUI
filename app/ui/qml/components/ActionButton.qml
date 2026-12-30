import QtQuick
import ".."

Item {
    id: root
    property string label: ""
    property color gradA: Theme.accent
    property color gradB: Theme.accent2
    property color textColor: "#0B0E16"
    property bool active: true
    signal clicked()

    implicitWidth: 148
    implicitHeight: 46
    scale: ma.pressed ? 0.97 : 1.0
    Behavior on scale {
        NumberAnimation { duration: 120; easing.type: Easing.OutCubic }
    }

    Rectangle {
        anchors.fill: parent
        radius: 12
        visible: root.active
        gradient: Gradient {
            orientation: Gradient.Horizontal
            GradientStop { position: 0.0; color: root.gradA }
            GradientStop { position: 1.0; color: root.gradB }
        }
    }
    Rectangle {
        anchors.fill: parent
        radius: 12
        visible: !root.active
        color: Theme.surface
        border.color: Theme.border
        border.width: 1
    }
    Rectangle {
        anchors.fill: parent
        radius: 12
        color: "#FFFFFF"
        opacity: root.active && ma.containsMouse ? (ma.pressed ? 0.14 : 0.08) : 0
        Behavior on opacity { NumberAnimation { duration: 120 } }
    }

    Text {
        anchors.centerIn: parent
        text: root.label
        color: root.active ? root.textColor : Theme.textFaint
        font.family: Theme.fontFamily
        font.pixelSize: 13
        font.weight: Font.Bold
    }

    MouseArea {
        id: ma
        anchors.fill: parent
        hoverEnabled: true
        enabled: root.active
        cursorShape: root.active ? Qt.PointingHandCursor : Qt.ArrowCursor
        onClicked: root.clicked()
    }
}
