import qs
import qs.modules.common
import qs.modules.common.widgets
import qs.services
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland

Scope {
    id: notificationPopup

    readonly property real popupRightMargin: 8
    readonly property real popupTopMargin: 16

    property var _clearQueue: []
    Timer {
        id: clearTimer
        interval: 45
        repeat: true
        onTriggered: {
            if (_clearQueue.length === 0) {
                stop()
                return
            }
            var next = _clearQueue.shift()
            if (next) Notifications.discardNotification(next.notificationId)
        }
    }

    PanelWindow {
        id: root
        visible: (Notifications.popupList.length > 0) && !GlobalStates.screenLocked
        screen: Quickshell.screens.find(s => Config.options.notifications.monitor.enable ? s.name === Config.options.notifications.monitor.name : s.name === Hyprland.focusedMonitor?.name) ?? null

        WlrLayershell.namespace: "quickshell:notificationPopup"
        WlrLayershell.layer: WlrLayer.Overlay
        exclusiveZone: 0

        anchors {
            top: true
            right: true
            bottom: true
        }

        color: "transparent"
        implicitWidth: Appearance.sizes.notificationPopupWidth

        Item {
            anchors.fill: parent
            anchors.rightMargin: popupRightMargin
            anchors.topMargin: popupTopMargin

            ColumnLayout {
                anchors.fill: parent
                spacing: 10

                Item { // Clear-all header
                    Layout.fillWidth: true
                    Layout.preferredHeight: 32
                    visible: Notifications.popupAppNameList.length > 1

                    Rectangle {
                        anchors.bottom: parent.bottom
                        anchors.left: parent.left
                        anchors.right: parent.right
                        height: 1
                        color: Appearance.m3colors.m3outlineVariant
                        opacity: 0.15
                    }

                    RowLayout {
                        anchors.fill: parent
                        anchors.leftMargin: 4
                        anchors.bottomMargin: 4
                        spacing: 6

                        MaterialSymbol {
                            iconSize: 12
                            text: "notifications"
                            color: Appearance.m3colors.m3primary
                            opacity: 0.6
                        }

                        StyledText {
                            Layout.fillWidth: true
                            text: Notifications.popupList.length + " notifications"
                            font.pixelSize: Appearance.font.pixelSize.smaller
                            font.weight: Font.Medium
                            color: Appearance.colors.colOnSurfaceVariant
                        }

                        Rectangle {
                            implicitWidth: clearBtn.implicitWidth + 16
                            implicitHeight: 24
                            radius: 12
                            color: clearMouse.containsMouse ? Appearance.colors.colOnSurface : "transparent"
                            opacity: clearMouse.containsMouse ? 0.1 : 0.06
                            Behavior on opacity { NumberAnimation { duration: 100 } }

                            RowLayout {
                                anchors.centerIn: parent
                                spacing: 4

                                MaterialSymbol {
                                    iconSize: 12
                                    text: "clear_all"
                                    color: Appearance.colors.colOnSurface
                                    opacity: 0.7
                                }

                                StyledText {
                                    id: clearBtn
                                    text: "Clear all"
                                    font.pixelSize: Appearance.font.pixelSize.smaller
                                    font.weight: Font.Medium
                                    color: Appearance.colors.colOnSurface
                                    opacity: 0.7
                                }
                            }

                            MouseArea {
                                id: clearMouse
                                anchors.fill: parent
                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor
                                onClicked: {
                                    _clearQueue = Notifications.popupList.slice()
                                    if (_clearQueue.length > 0) clearTimer.start()
                                }
                            }
                        }
                    }
                }

                NotificationListView {
                    id: listview
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    implicitWidth: parent.width - Appearance.sizes.elevationMargin * 2
                    popup: true

                    add: Transition {
                        NumberAnimation {
                            property: "opacity"
                            from: 0
                            to: 1
                            duration: 280
                            easing.type: Easing.OutBack
                            easing.overshoot: 1.08
                        }
                        NumberAnimation {
                            property: "x"
                            from: 60
                            to: 0
                            duration: 280
                            easing.type: Easing.OutBack
                            easing.overshoot: 1.08
                        }
                    }

                    displaced: Transition {
                        NumberAnimation {
                            property: "y"
                            duration: 280
                            easing.type: Easing.OutCubic
                        }
                    }

                    remove: Transition {
                        ParallelAnimation {
                            NumberAnimation {
                                property: "opacity"
                                from: 1
                                to: 0
                                duration: 180
                                easing.type: Easing.InCubic
                            }
                            NumberAnimation {
                                property: "x"
                                from: 0
                                to: 120
                                duration: 220
                                easing.type: Easing.InBack
                                easing.overshoot: 1.5
                            }
                            NumberAnimation {
                                property: "height"
                                to: 0
                                duration: 260
                                easing.type: Easing.InCubic
                            }
                        }
                    }

                    removeDisplaced: Transition {
                        NumberAnimation {
                            property: "y"
                            duration: 280
                            easing.type: Easing.OutCubic
                        }
                    }
                }
            }
        }
    }
}
