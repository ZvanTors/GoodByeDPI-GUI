import QtQuick
import QtQuick.Layouts
import ".."

Item {
    id: root
    property var preset: ({})
    property bool selected: false
    property bool interactive: true
    signal clicked()

    implicitHeight: 112
    Layout.fillWidth: true
    Layout.minimumWidth: 0
    scale: hover.hovered && interactive ? (ma.pressed ? 0.98 : 1.02) : 1.0
    Behavior on scale {
        NumberAnimation { duration: 150; easing.type: Easing.OutCubic }
    }

    Rectangle {
        anchors.fill: parent
        radius: 14
        visible: root.selected
        gradient: Gradient {
            orientation: Gradient.Horizontal
            GradientStop { position: 0.0; color: Theme.accent }
            GradientStop { position: 1.0; color: Theme.accent2 }
        }
    }

    Rectangle {
        id: body
        anchors.fill: parent
        anchors.margins: root.selected ? 1.5 : 0
        radius: root.selected ? 12.5 : 14
        color: hover.hovered && root.interactive ? Theme.surfaceHi : Theme.surface
        border.color: root.selected ? "transparent"
                     : (hover.hovered && root.interactive ? Theme.borderHi : Theme.border)
        border.width: 1
        Behavior on color { ColorAnimation { duration: 140 } }

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 14
            spacing: 5

            Text {
                text: root.preset.icon || ""
                font.pixelSize: 20
            }
            RowLayout {
                spacing: 8
                Text {
                    text: root.preset.title || ""
                    color: Theme.text
                    font.family: Theme.fontFamily
                    font.pixelSize: 14
                    font.weight: Font.Bold
                    Layout.fillWidth: true
                    elide: Text.ElideRight
                }
                Rectangle {
                    visible: (root.preset.badge || "") !== ""
                    radius: 8
                    implicitWidth: badgeText.implicitWidth + 14
                    implicitHeight: 18
                    property color tint: (root.preset.badge === "Recommended")
                                         ? Theme.success : Theme.info
                    color: Theme.alpha(tint, 0.12)
                    border.color: Theme.alpha(tint, 0.35)
                    border.width: 1
                    Text {
                        id: badgeText
                        anchors.centerIn: parent
                        text: (root.preset.badge || "").toUpperCase()
                        color: parent.tint
                        font.family: Theme.fontFamily
                        font.pixelSize: 8
                        font.weight: Font.Bold
                        font.letterSpacing: 0.6
                    }
                }
            }
            Text {
                text: root.preset.description || ""
                color: Theme.textDim
                font.family: Theme.fontFamily
                font.pixelSize: 11
                Layout.fillWidth: true
                elide: Text.ElideRight
            }
            Item { Layout.fillHeight: true }
        }
    }

    HoverHandler { id: hover }
    MouseArea {
        id: ma
        anchors.fill: parent
        enabled: root.interactive
        cursorShape: root.interactive ? Qt.PointingHandCursor : Qt.ArrowCursor
        onClicked: root.clicked()
    }

    HintTip {
        id: hint
        text: root.preset.tooltip || ""
        y: root.height + 6
        x: 0
    }
    Timer {
        id: hintTimer
        interval: 550
        onTriggered: if (hint.text !== "") hint.open()
    }
    Connections {
        target: hover
        function onHoveredChanged() {
            if (hover.hovered) hintTimer.restart()
            else { hintTimer.stop(); hint.close() }
        }
    }
}
