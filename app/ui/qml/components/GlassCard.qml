import QtQuick
import QtQuick.Layouts
import ".."

Rectangle {
    id: card
    default property alias content: inner.data
    property alias innerSpacing: inner.spacing

    radius: Theme.radius
    color: Theme.alpha(Theme.surface, 0.82)
    border.color: Theme.border
    border.width: 1
    implicitHeight: inner.implicitHeight + 36

    ColumnLayout {
        id: inner
        anchors.fill: parent
        anchors.margins: 18
        spacing: 12
    }
}
