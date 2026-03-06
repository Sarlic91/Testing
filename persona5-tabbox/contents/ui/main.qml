import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import org.kde.kwin 2.0 as KWin

KWin.Switcher {
    id: root

    property int sideVisibleCount: 2
    property color accentColor: "#ff2d55"

    anchors.fill: parent

    Rectangle {
        anchors.fill: parent
        color: "#000000"
        opacity: 0.62
    }

    Item {
        id: viewport
        anchors.fill: parent

        Repeater {
            id: previewRepeater
            model: tabBox.model

            delegate: Item {
                required property int index
                required property var modelData

                readonly property int current: tabBox.currentIndex
                readonly property int total: Math.max(1, tabBox.model ? tabBox.model.count : 1)
                readonly property int leftDistance: (current - index + total) % total
                readonly property int rightDistance: (index - current + total) % total
                readonly property int signedDistance: {
                    if (index === current) {
                        return 0
                    }
                    if (rightDistance <= sideVisibleCount) {
                        return rightDistance
                    }
                    if (leftDistance <= sideVisibleCount) {
                        return -leftDistance
                    }
                    return sideVisibleCount + 1
                }
                readonly property bool visibleAroundCenter: Math.abs(signedDistance) <= sideVisibleCount
                readonly property bool activeCard: index === current
                readonly property real cardWidth: activeCard ? 680 : 390
                readonly property real cardHeight: activeCard ? 400 : 235
                readonly property real spacing: 320

                visible: visibleAroundCenter
                z: activeCard ? 10 : 5 - Math.abs(signedDistance)
                opacity: activeCard ? 1.0 : 0.42

                x: (viewport.width - cardWidth) / 2 + signedDistance * spacing
                y: (viewport.height - cardHeight) / 2 + Math.abs(signedDistance) * 36
                rotation: signedDistance * 7
                scale: activeCard ? 1.0 : 0.85

                Behavior on x { NumberAnimation { duration: 120; easing.type: Easing.OutCubic } }
                Behavior on y { NumberAnimation { duration: 120; easing.type: Easing.OutCubic } }
                Behavior on rotation { NumberAnimation { duration: 120; easing.type: Easing.OutCubic } }
                Behavior on scale { NumberAnimation { duration: 120; easing.type: Easing.OutCubic } }
                Behavior on opacity { NumberAnimation { duration: 120; easing.type: Easing.OutCubic } }

                Rectangle {
                    anchors.fill: parent
                    radius: 14
                    color: activeCard ? "#f5f5f5" : "#b8b8b8"
                    border.color: activeCard ? accentColor : "#3f3f3f"
                    border.width: activeCard ? 8 : 4
                }

                Rectangle {
                    anchors {
                        fill: parent
                        margins: activeCard ? 18 : 12
                    }
                    radius: 10
                    color: "#111111"

                    KWin.ThumbnailItem {
                        anchors.fill: parent
                        clip: true
                        wId: modelData.windowId
                    }
                }

                Rectangle {
                    width: parent.width
                    height: 56
                    anchors.bottom: parent.bottom
                    radius: 10
                    color: activeCard ? "#1a1a1a" : "#242424"
                    border.color: activeCard ? accentColor : "#4a4a4a"
                    border.width: 3

                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: 12
                        spacing: 8

                        Text {
                            Layout.fillWidth: true
                            text: modelData.caption
                            color: activeCard ? "#ffffff" : "#9e9e9e"
                            font.pixelSize: activeCard ? 24 : 18
                            font.bold: true
                            elide: Text.ElideRight
                            verticalAlignment: Text.AlignVCenter
                        }

                        Button {
                            id: closeButton
                            visible: activeCard
                            text: "✕"
                            font.pixelSize: 18
                            onClicked: tabBox.model.close(index)
                            background: Rectangle {
                                radius: 6
                                color: closeButton.hovered ? "#f04b4b" : "#2b2b2b"
                                border.width: 2
                                border.color: "#ffffff"
                            }
                            contentItem: Text {
                                text: closeButton.text
                                color: "#ffffff"
                                font: closeButton.font
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                        }
                    }
                }

                Rectangle {
                    visible: activeCard
                    width: parent.width + 20
                    height: parent.height + 20
                    anchors.centerIn: parent
                    color: "transparent"
                    border.color: "#ffffff"
                    border.width: 4
                    radius: 16
                    z: -1
                }
            }
        }
    }

    Text {
        text: "ALT+TAB"
        color: "#ffffff"
        opacity: 0.15
        font.pixelSize: 72
        font.bold: true
        anchors {
            top: parent.top
            topMargin: 42
            horizontalCenter: parent.horizontalCenter
        }
    }
}
