import QtQuick
import QtQuick.Layouts
import ".."

Rectangle {
    id: root
    property string label: ""
    property color tint: Theme.textDim
    signal clicked()

    implicitWidth: lbl.implicitWidth + 30
    implicitHeight: 36
    Layout.minimumWidth: 0
    radius: 10
    opacity: enabled ? 1.0 : 0.5
    color: ma.pressed ? Theme.surfaceHi
         : (ma.containsMouse ? Theme.surface : "transparent")
    border.color: ma.containsMouse ? Theme.borderHi : Theme.border
    border.width: 1
    Behavior on color { ColorAnimation { duration: 120 } }

    Text {
        id: lbl
        anchors.centerIn: parent
        width: root.width - 24
        horizontalAlignment: Text.AlignHCenter
        elide: Text.ElideRight
        text: root.label
        color: ma.containsMouse ? Theme.text : root.tint
        font.family: Theme.fontFamily
        font.pixelSize: 12
        font.weight: Font.DemiBold
    }

    MouseArea {
        id: ma
        anchors.fill: parent
        hoverEnabled: true
        enabled: root.enabled
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
}
