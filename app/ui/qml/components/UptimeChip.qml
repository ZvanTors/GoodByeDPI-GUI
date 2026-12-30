import QtQuick
import ".."

Rectangle {
    id: root
    property double since: 0
    property double now: Date.now()

    visible: since > 0
    opacity: visible ? 1.0 : 0.0
    Behavior on opacity { NumberAnimation { duration: 250 } }

    implicitHeight: 30
    implicitWidth: lbl.implicitWidth + 24
    radius: height / 2
    color: Theme.alpha(Theme.accent2, 0.08)
    border.color: Theme.alpha(Theme.accent2, 0.25)
    border.width: 1

    function fmt(ms) {
        var s = Math.max(0, Math.floor(ms / 1000))
        var h = Math.floor(s / 3600)
        var m = Math.floor((s % 3600) / 60)
        var sec = s % 60
        function p(n) { return (n < 10 ? "0" : "") + n }
        return p(h) + ":" + p(m) + ":" + p(sec)
    }

    onSinceChanged: now = Date.now()

    Timer {
        interval: 1000
        running: root.since > 0
        repeat: true
        onTriggered: root.now = Date.now()
    }

    Text {
        id: lbl
        anchors.centerIn: parent
        text: "⏱ " + root.fmt(root.now - root.since)
        color: Theme.accent2
        font.family: Theme.monoFamily
        font.pixelSize: 12
        font.weight: Font.DemiBold
    }
}
