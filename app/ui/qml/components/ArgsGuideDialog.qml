import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import ".."
import "ArgsGuideData.js" as Guide

AppDialog {
    id: dlg
    title: "Arguments Guide"
    width: Math.min(720, Overlay.overlay ? Overlay.overlay.width - 60 : 720)
    height: Math.min(660, Overlay.overlay ? Overlay.overlay.height - 80 : 660)

    property int currentTab: 0
    property var filteredItems: {
        var items = Guide.categories[currentTab].items
        var needle = searchField.text.toLowerCase().trim()
        if (needle === "") return items
        return items.filter(function(it) {
            return (it.flag + " " + it.desc + " " + it.insert)
                    .toLowerCase().indexOf(needle) !== -1
        })
    }

    onAboutToShow: {
        previewField.text = backend.customArgs
        searchField.text = ""
        currentTab = 0
    }

    function badgeColor(badge) {
        if (badge === "recommended") return Theme.success
        if (badge === "dangerous")   return Theme.warning
        return Theme.info
    }

    function applyValue(value, replace) {
        if (replace) {
            previewField.text = value
            return
        }
        var current = previewField.text.trim()
        previewField.text = current !== "" ? current + " " + value : value
    }

    Text {
        text: "Click + to append a flag. In the Presets tab, + replaces the whole line."
        color: Theme.textFaint
        font.family: Theme.fontFamily
        font.pixelSize: 11
        wrapMode: Text.Wrap
        Layout.fillWidth: true
    }

    TextField {
        id: searchField
        Layout.fillWidth: true
        placeholderText: "🔍  Search arguments…  (e.g.  frag,  ttl,  sni)"
        color: Theme.text
        placeholderTextColor: Theme.textFaint
        font.family: Theme.fontFamily
        font.pixelSize: 12
        background: Rectangle {
            radius: 9
            color: Theme.surfaceDeep
            border.color: searchField.activeFocus ? Theme.accent : Theme.border
            border.width: 1
        }
    }

    RowLayout {
        Layout.fillWidth: true
        spacing: 6
        Repeater {
            model: Guide.categories
            Rectangle {
                required property var modelData
                required property int index
                property bool isCurrent: dlg.currentTab === index
                radius: 9
                implicitHeight: 30
                implicitWidth: tabLbl.implicitWidth + 22
                color: isCurrent ? Theme.accent
                     : (tabMa.containsMouse ? Theme.surfaceHi : Theme.surface)
                border.color: isCurrent ? Theme.accent : Theme.border
                border.width: 1
                Behavior on color { ColorAnimation { duration: 120 } }
                Text {
                    id: tabLbl
                    anchors.centerIn: parent
                    text: modelData.name
                    color: isCurrent ? "#0B0E16" : Theme.textDim
                    font.family: Theme.fontFamily
                    font.pixelSize: 11
                    font.weight: Font.DemiBold
                }
                MouseArea {
                    id: tabMa
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: dlg.currentTab = index
                }
            }
        }
        Item { Layout.fillWidth: true }
    }

    ListView {
        id: flagList
        Layout.fillWidth: true
        Layout.fillHeight: true
        clip: true
        spacing: 8
        model: dlg.filteredItems
        ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }

        delegate: Rectangle {
            width: flagList.width - 12
            implicitHeight: itemRow.implicitHeight + 18
            radius: 10
            color: itemMa.containsMouse ? Theme.surfaceHi : Theme.surface
            border.color: itemMa.containsMouse ? Theme.borderHi : Theme.border
            border.width: 1
            Behavior on color { ColorAnimation { duration: 120 } }

            HoverHandler { id: itemMa }

            RowLayout {
                id: itemRow
                anchors.fill: parent
                anchors.margins: 12
                spacing: 12

                Text {
                    text: modelData.flag
                    color: Theme.accent
                    font.family: Theme.monoFamily
                    font.pixelSize: 12
                    font.weight: Font.Bold
                    Layout.preferredWidth: 165
                    elide: Text.ElideRight
                }
                Rectangle {
                    visible: modelData.badge !== ""
                    radius: 8
                    implicitWidth: badgeLbl.implicitWidth + 14
                    implicitHeight: 18
                    property color tint: dlg.badgeColor(modelData.badge)
                    color: Theme.alpha(tint, 0.12)
                    border.color: Theme.alpha(tint, 0.35)
                    border.width: 1
                    Text {
                        id: badgeLbl
                        anchors.centerIn: parent
                        text: modelData.badge.toUpperCase()
                        color: parent.tint
                        font.family: Theme.fontFamily
                        font.pixelSize: 8
                        font.weight: Font.Bold
                        font.letterSpacing: 0.6
                    }
                }
                Text {
                    text: modelData.desc
                    color: Theme.textDim
                    font.family: Theme.fontFamily
                    font.pixelSize: 12
                    wrapMode: Text.Wrap
                    Layout.fillWidth: true
                }
                Rectangle {
                    radius: 9
                    implicitWidth: 32
                    implicitHeight: 32
                    color: Theme.alpha(Theme.success, addMa.containsMouse ? 0.22 : 0.10)
                    border.color: Theme.alpha(Theme.success, addMa.containsMouse ? 0.55 : 0.30)
                    border.width: 1
                    Text {
                        anchors.centerIn: parent
                        text: "+"
                        color: Theme.success
                        font.pixelSize: 17
                        font.weight: Font.Bold
                    }
                    MouseArea {
                        id: addMa
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: dlg.applyValue(
                            modelData.insert,
                            Guide.categories[dlg.currentTab].replace)
                    }
                }
            }
        }
    }

    ColumnLayout {
        Layout.fillWidth: true
        spacing: 5
        SectionLabel { text: "Current arguments" }
        TextField {
            id: previewField
            Layout.fillWidth: true
            readOnly: true
            color: Theme.success
            font.family: Theme.monoFamily
            font.pixelSize: 12
            background: Rectangle {
                radius: 9
                color: Theme.surfaceDeep
                border.color: Theme.border
                border.width: 1
            }
        }
    }

    RowLayout {
        Layout.fillWidth: true
        spacing: 10
        GhostButton {
            label: "Clear"
            onClicked: previewField.text = ""
        }
        Item { Layout.fillWidth: true }
        GhostButton {
            label: "Cancel"
            onClicked: dlg.close()
        }
        PrimaryButton {
            label: "Apply"
            onClicked: {
                backend.setCustomArgs(previewField.text.trim())
                dlg.close()
            }
        }
    }
}
