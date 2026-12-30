import QtQuick
import ".."

Item {
    id: root
    property bool checked: false
    signal toggled(bool checked)

    implicitWidth: 46
    implicitHeight: 26

    Rectangle {
        anchors.fill: parent
        radius: height / 2
        color: Theme.surfaceHi
        border.color: Theme.border
        border.width: 1
    }
    Rectangle {
        anchors.fill: parent
        radius: height / 2
        visible: root.checked
        gradient: Gradient {
            orientation: Gradient.Horizontal
            GradientStop { position: 0.0; color: Theme.accent }
            GradientStop { position: 1.0; color: Theme.accent2 }
        }
    }
    Rectangle {
        id: knob
        width: 20; height: 20; radius: 10
        y: 3
        x: root.checked ? root.width - width - 3 : 3
        color: "#FFFFFF"
        Behavior on x {
            NumberAnimation { duration: 160; easing.type: Easing.OutCubic }
        }
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: root.toggled(!root.checked)
    }
}
