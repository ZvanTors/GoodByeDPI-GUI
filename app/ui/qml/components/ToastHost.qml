import QtQuick
import QtQuick.Layouts
import ".."

ListView {
    id: host
    property int maxToasts: 3

    interactive: false
    spacing: 8
    width: 360
    height: Math.min(contentHeight, 260)
    verticalLayoutDirection: ListView.BottomToTop
    model: ListModel { id: toastModel }

    function show(message, kind, duration) {
        if (toastModel.count >= maxToasts)
            toastModel.remove(0)
        toastModel.append({
            "message": message,
            "kind": kind,
            "duration": Math.max(1500, duration)
        })
    }

    function kindColor(kind) {
        if (kind === "success") return Theme.success
        if (kind === "warning") return Theme.warning
        if (kind === "error")   return Theme.danger
        return Theme.info
    }
    function kindIcon(kind) {
        if (kind === "success") return "✓"
        if (kind === "warning") return "⚠"
        if (kind === "error")   return "✕"
        return "ℹ"
    }

    delegate: Rectangle {
        id: toast
        required property int index
        required property string message
        required property string kind
        required property int duration

        width: host.width
        implicitHeight: row.implicitHeight + 22
        radius: 12
        color: Qt.rgba(Theme.surfaceDeep.r, Theme.surfaceDeep.g,
                       Theme.surfaceDeep.b, 0.96)
        border.color: Theme.alpha(host.kindColor(kind), 0.40)
        border.width: 1

        Rectangle {
            width: 3
            height: parent.height - 16
            y: 8
            x: 7
            radius: 2
            color: host.kindColor(toast.kind)
        }

        RowLayout {
            id: row
            anchors.fill: parent
            anchors.leftMargin: 18
            anchors.rightMargin: 12
            anchors.topMargin: 10
            anchors.bottomMargin: 10
            spacing: 10

            Text {
                text: host.kindIcon(toast.kind)
                color: host.kindColor(toast.kind)
                font.pixelSize: 14
                font.weight: Font.Bold
            }
            Text {
                text: toast.message
                color: Theme.text
                font.family: Theme.fontFamily
                font.pixelSize: 12
                wrapMode: Text.Wrap
                Layout.fillWidth: true
            }
            Text {
                text: "✕"
                color: closeMa.containsMouse ? Theme.text : Theme.textFaint
                font.pixelSize: 12
                MouseArea {
                    id: closeMa
                    anchors.fill: parent
                    anchors.margins: -6
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: toastModel.remove(toast.index)
                }
            }
        }

        Timer {
            interval: toast.duration
            running: true
            onTriggered: toastModel.remove(toast.index)
        }
    }

    add: Transition {
        NumberAnimation { property: "opacity"; from: 0; to: 1; duration: 180 }
    }
    remove: Transition {
        NumberAnimation { property: "opacity"; to: 0; duration: 160 }
    }
    displaced: Transition {
        NumberAnimation {
            properties: "x,y"; duration: 180; easing.type: Easing.OutCubic
        }
    }
}
