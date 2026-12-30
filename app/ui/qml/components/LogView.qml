import QtQuick
import QtQuick.Controls
import ".."

Item {
    id: root

    ListView {
        id: lv
        anchors.fill: parent
        model: backend.logModel
        clip: true
        spacing: 2

        ScrollBar.vertical: ScrollBar {
            policy: ScrollBar.AsNeeded
        }

        delegate: Text {
            width: lv.width - 16
            text: model.text
            color: model.level === "error" ? Theme.danger
                 : model.level === "warn"  ? Theme.warning
                 : model.level === "sep"   ? Theme.accent2
                 : Theme.success
            font.family: Theme.monoFamily
            font.pixelSize: 12
            wrapMode: Text.WrapAnywhere
            textFormat: Text.PlainText
        }

        onCountChanged: Qt.callLater(lv.positionViewAtEnd)
    }

    Text {
        anchors.centerIn: parent
        visible: lv.count === 0
        text: "No output yet. Press  ▶ Start  to see live output here."
        color: Theme.textFaint
        font.family: Theme.fontFamily
        font.pixelSize: 12
    }
}
