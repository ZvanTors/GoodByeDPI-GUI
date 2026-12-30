import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import ".."

AppDialog {
    id: dlg
    title: "Support the Project"
    width: 560

    Text {
        text: "GoodByeDPI GUI is free, open source, and built with love.\n"
              + "If it helped you browse freely, consider a small donation."
        color: Theme.textDim
        font.family: Theme.fontFamily
        font.pixelSize: 12
        wrapMode: Text.Wrap
        Layout.fillWidth: true
    }

    SectionLabel { text: "Supported networks" }

    ListView {
        id: walletList
        Layout.fillWidth: true
        implicitHeight: Math.min(contentHeight, 300)
        Layout.preferredHeight: implicitHeight
        clip: true
        spacing: 8
        model: backend.wallets
        ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }

        delegate: Rectangle {
            id: row
            width: walletList.width - 12
            implicitHeight: col.implicitHeight + 18
            radius: 10
            color: rowMa.containsMouse ? Theme.surfaceHi : Theme.surface
            border.color: rowMa.containsMouse ? Theme.borderHi : Theme.border
            border.width: 1
            Behavior on color { ColorAnimation { duration: 120 } }

            property bool copied: false

            HoverHandler { id: rowMa }

            ColumnLayout {
                id: col
                anchors.fill: parent
                anchors.margins: 12
                spacing: 4

                RowLayout {
                    spacing: 8
                    Layout.fillWidth: true
                    Rectangle {
                        width: 10; height: 10; radius: 5
                        color: modelData.color
                    }
                    Text {
                        text: modelData.symbol
                        color: Theme.text
                        font.family: Theme.fontFamily
                        font.pixelSize: 13
                        font.weight: Font.Bold
                    }
                    Text {
                        text: modelData.network
                        color: Theme.textFaint
                        font.family: Theme.fontFamily
                        font.pixelSize: 11
                        font.weight: Font.DemiBold
                    }
                    Item { Layout.fillWidth: true }
                    Rectangle {
                        radius: 8
                        implicitWidth: 84
                        implicitHeight: 26
                        color: Theme.alpha(Theme.success, copyMa.containsMouse ? 0.20 : 0.10)
                        border.color: Theme.alpha(Theme.success, 0.35)
                        border.width: 1
                        Text {
                            anchors.centerIn: parent
                            text: row.copied ? "✓  Copied" : "Copy"
                            color: Theme.success
                            font.family: Theme.fontFamily
                            font.pixelSize: 11
                            font.weight: Font.Bold
                        }
                        MouseArea {
                            id: copyMa
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: {
                                backend.copyText(modelData.address)
                                row.copied = true
                                resetTimer.restart()
                            }
                        }
                        Timer {
                            id: resetTimer
                            interval: 1500
                            onTriggered: row.copied = false
                        }
                    }
                }
                Text {
                    text: modelData.address
                    color: Theme.textDim
                    font.family: Theme.monoFamily
                    font.pixelSize: 11
                    wrapMode: Text.WrapAnywhere
                    Layout.fillWidth: true
                }
            }
        }
    }

    Rectangle {
        Layout.fillWidth: true
        implicitHeight: warnRow.implicitHeight + 20
        radius: 10
        color: Theme.alpha(Theme.warning, 0.07)
        border.color: Theme.alpha(Theme.warning, 0.30)
        border.width: 1

        RowLayout {
            id: warnRow
            anchors.fill: parent
            anchors.margins: 12
            spacing: 10
            Text {
                text: "⚠"
                color: Theme.warning
                font.pixelSize: 14
                font.weight: Font.Bold
                Layout.alignment: Qt.AlignTop
            }
            Text {
                text: "Always match the asset to its correct network.\n"
                      + "Sending the wrong asset (e.g. BTC to an ETH address, or "
                      + "using an incompatible chain) will result in permanent loss of funds."
                color: Theme.warning
                font.family: Theme.fontFamily
                font.pixelSize: 11
                wrapMode: Text.Wrap
                Layout.fillWidth: true
            }
        }
    }

    RowLayout {
        Layout.fillWidth: true
        Item { Layout.fillWidth: true }
        PrimaryButton {
            label: "Close"
            onClicked: dlg.close()
        }
    }
}
