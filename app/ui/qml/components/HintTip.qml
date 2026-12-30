import QtQuick
import QtQuick.Controls
import ".."

Popup {
    id: tip
    property string text: ""
    padding: 9
    closePolicy: Popup.NoAutoClose

    background: Rectangle {
        color: Theme.surfaceDeep
        radius: 8
        border.color: Theme.borderHi
        border.width: 1
    }
    contentItem: Text {
        text: tip.text
        color: Theme.text
        font.family: Theme.fontFamily
        font.pixelSize: 11
        wrapMode: Text.Wrap
        width: Math.min(implicitWidth, 340)
    }
    enter: Transition {
        NumberAnimation { property: "opacity"; from: 0; to: 1; duration: 120 }
    }
    exit: Transition {
        NumberAnimation { property: "opacity"; from: 1; to: 0; duration: 100 }
    }
}
