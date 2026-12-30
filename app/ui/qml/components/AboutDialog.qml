import QtQuick
import QtQuick.Layouts
import ".."

AppDialog {
    id: dlg
    title: "About"
    width: 520

    RowLayout {
        Layout.fillWidth: true
        spacing: 14

        Rectangle {
            width: 52; height: 52; radius: 14
            gradient: Gradient {
                orientation: Gradient.Horizontal
                GradientStop { position: 0.0; color: Theme.accent }
                GradientStop { position: 1.0; color: Theme.accent2 }
            }
            Text {
                anchors.centerIn: parent
                text: "🛡"
                font.pixelSize: 24
            }
        }
        ColumnLayout {
            spacing: 2
            Layout.fillWidth: true
            Text {
                text: "GoodByeDPI GUI"
                color: Theme.text
                font.family: Theme.fontFamily
                font.pixelSize: 17
                font.weight: Font.Bold
            }
            Text {
                text: "Bypass Deep Packet Inspection on Windows"
                color: Theme.textDim
                font.family: Theme.fontFamily
                font.pixelSize: 11
            }
        }
        Rectangle {
            radius: 11
            implicitWidth: vBadge.implicitWidth + 22
            implicitHeight: 24
            color: Theme.alpha(Theme.success, 0.12)
            border.color: Theme.alpha(Theme.success, 0.35)
            border.width: 1
            Text {
                id: vBadge
                anchors.centerIn: parent
                text: "v" + backend.about.version
                color: Theme.success
                font.family: Theme.fontFamily
                font.pixelSize: 11
                font.weight: Font.Bold
            }
        }
    }

    component LinkSection: Rectangle {
        property string caption: ""
        property var items: []
        Layout.fillWidth: true
        implicitHeight: secCol.implicitHeight + 28
        radius: 12
        color: Theme.surface
        border.color: Theme.border
        border.width: 1

        ColumnLayout {
            id: secCol
            anchors.fill: parent
            anchors.margins: 14
            spacing: 9

            SectionLabel { text: caption }

            Repeater {
                model: items
                Item {
                    required property var modelData
                    Layout.fillWidth: true
                    implicitHeight: 22

                    RowLayout {
                        anchors.fill: parent
                        spacing: 10
                        Text {
                            text: "●"
                            color: Theme.accent2
                            font.pixelSize: 8
                        }
                        Text {
                            text: modelData.name
                            color: linkMa.containsMouse ? Theme.accentHi : Theme.accent
                            font.family: Theme.fontFamily
                            font.pixelSize: 12
                            font.weight: Font.DemiBold
                            font.underline: linkMa.containsMouse
                        }
                        Item { Layout.fillWidth: true }
                        Text {
                            text: modelData.desc
                            color: Theme.textFaint
                            font.family: Theme.fontFamily
                            font.pixelSize: 11
                        }
                    }
                    MouseArea {
                        id: linkMa
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: backend.openUrl(modelData.url)
                    }
                }
            }
        }
    }

    LinkSection {
        caption: "Links"
        items: [
            { name: "GitHub Repository", desc: "Source code & issues",   url: backend.about.github },
            { name: "Wiki",              desc: "Docs & troubleshooting", url: backend.about.wiki },
            { name: "Releases",          desc: "Download latest build",  url: backend.about.releases },
            { name: "Website",           desc: "Landing page",           url: backend.about.landing },
            { name: "Donate",            desc: "Support the project",    url: backend.about.donate }
        ]
    }

    LinkSection {
        caption: "Powered by"
        items: [
            { name: "GoodbyeDPI", desc: "Core engine",    url: backend.about.goodbyedpi },
            { name: "PySide6",    desc: "GUI framework",  url: backend.about.pyside },
            { name: "WinDivert",  desc: "Packet capture", url: backend.about.windivert }
        ]
    }

    Rectangle {
        Layout.fillWidth: true
        implicitHeight: 40
        radius: 12
        gradient: Gradient {
            orientation: Gradient.Horizontal
            GradientStop { position: 0.0; color: Theme.alpha(Theme.accent, 0.08) }
            GradientStop { position: 1.0; color: Theme.alpha(Theme.success, 0.08) }
        }
        border.color: Theme.alpha(Theme.accent, 0.20)
        border.width: 1

        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 16
            anchors.rightMargin: 16
            spacing: 6
            Text { text: "❤"; color: Theme.danger; font.pixelSize: 12 }
            Text {
                text: "Made with"
                color: Theme.textFaint
                font.family: Theme.fontFamily; font.pixelSize: 11
            }
            Text {
                text: backend.about.author
                color: Theme.accent
                font.family: Theme.fontFamily; font.pixelSize: 11
                font.weight: Font.Bold
            }
            Text { text: "·"; color: Theme.textFaint; font.pixelSize: 11 }
            Text {
                text: backend.about.brand
                color: Theme.success
                font.family: Theme.fontFamily; font.pixelSize: 11
                font.weight: Font.Bold
            }
            Item { Layout.fillWidth: true }
        }
    }

    RowLayout {
        Layout.fillWidth: true
        spacing: 10
        GhostButton {
            label: "⭐  GitHub"
            onClicked: backend.openUrl(backend.about.github)
        }
        GhostButton {
            label: "📖  Wiki"
            onClicked: backend.openUrl(backend.about.wiki)
        }
        Item { Layout.fillWidth: true }
        PrimaryButton {
            label: "Close"
            onClicked: dlg.close()
        }
    }
}
