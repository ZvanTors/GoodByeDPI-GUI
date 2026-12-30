import QtQuick
import QtQuick.Layouts
import ".."

Rectangle {
    id: root
    property bool running: false

    implicitHeight: 30
    implicitWidth: row.implicitWidth + 26
    radius: height / 2
    color: running ? Theme.alpha(Theme.success, 0.10)
                   : Theme.alpha(Theme.textFaint, 0.10)
    border.color: running ? Theme.alpha(Theme.success, 0.35) : Theme.border
    border.width: 1
    Behavior on color { ColorAnimation { duration: 200 } }

    RowLayout {
        id: row
        anchors.centerIn: parent
        spacing: 8

        Rectangle {
            id: dot
            width: 8; height: 8; radius: 4
            color: root.running ? Theme.success : Theme.textFaint

            SequentialAnimation on opacity {
                running: root.running
                loops: Animation.Infinite
                NumberAnimation { to: 0.35; duration: 800; easing.type: Easing.InOutSine }
                NumberAnimation { to: 1.0; duration: 800; easing.type: Easing.InOutSine }
                onStopped: dot.opacity = 1.0
            }
        }
        Text {
            text: root.running ? "RUNNING" : "STOPPED"
            color: root.running ? Theme.success : Theme.textDim
            font.family: Theme.fontFamily
            font.pixelSize: 10
            font.weight: Font.Bold
            font.letterSpacing: 1.4
        }
    }
}
