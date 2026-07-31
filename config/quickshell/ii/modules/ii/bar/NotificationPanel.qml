import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import Quickshell
import qs.services
import qs.modules.common
import qs.modules.common.widgets
import qs.modules.common.functions
import Quickshell

Item {
    id: root

    property bool open: false
    property var targetButton: null
    property real panelWidth: 380
    property real panelMaxHeight: 540

    signal closed()

    visible: open

    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.AllButtons
        onClicked: root.close()
    }

    Item {
        id: panel
        x: root.targetButton
            ? root.targetButton.mapToItem(root, 0, 0).x + root.targetButton.width - panelWidth + 24
            : 0
        y: root.targetButton
            ? root.targetButton.mapToItem(root, 0, 0).y + root.targetButton.height + 8
            : 0
        width: panelWidth
        height: Math.min(contentArea.implicitHeight + 20, root.panelMaxHeight)
        clip: false

        opacity: root.open ? 1 : 0
        scale: root.open ? 1 : 0.92

        Behavior on opacity {
            NumberAnimation { duration: 150; easing.type: Easing.OutCubic }
        }
        Behavior on scale {
            NumberAnimation { duration: 150; easing.type: Easing.OutCubic }
        }

        transformOrigin: Item.TopRight

        StyledRectangularShadow {
            target: panelBg
            radius: 14
            opacity: root.open ? 1 : 0
            Behavior on opacity {
                NumberAnimation { duration: 150; easing.type: Easing.OutCubic }
            }
        }

        Rectangle {
            id: panelBg
            anchors.fill: parent
            radius: 14
            color: Appearance.colors.colLayer2
            border.width: 1
            border.color: Appearance.colors.colOutlineVariant
            opacity: 0.96
        }

        ColumnLayout {
            id: contentArea
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            spacing: 0

            Item {
                id: headerArea
                Layout.fillWidth: true
                implicitHeight: 48

                RowLayout {
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.leftMargin: 16
                    anchors.rightMargin: 8
                    spacing: 8

                    StyledText {
                        text: Translation.tr("Notifications")
                        font.pixelSize: Appearance.font.pixelSize.medium
                        font.weight: Font.DemiBold
                        color: Appearance.colors.colOnLayer2
                        Layout.fillWidth: true
                    }

                    StyledText {
                        text: Notifications.unread > 0 ? Notifications.unread : ""
                        font.pixelSize: Appearance.font.pixelSize.smaller
                        color: Appearance.colors.colSubtext
                        visible: Notifications.unread > 0
                        Layout.alignment: Qt.AlignVCenter
                    }

                    Item {
                        implicitWidth: 28
                        implicitHeight: 28
                        Layout.alignment: Qt.AlignVCenter

                        Rectangle {
                            anchors.fill: parent
                            radius: 6
                            color: snoozeMouse.containsMouse ? Appearance.colors.colOnLayer0Hover : "transparent"
                            Behavior on color { ColorAnimation { duration: 100 } }
                        }

                        MaterialSymbol {
                            anchors.centerIn: parent
                            iconSize: 16
                            text: Notifications.silent ? "notifications_on" : "alarm"
                            color: Notifications.silent ? Appearance.m3colors.m3Primary : Appearance.colors.colOnLayer2
                        }

                        MouseArea {
                            id: snoozeMouse
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: Notifications.silent = !Notifications.silent
                        }
                    }

                    Item {
                        implicitWidth: 28
                        implicitHeight: 28
                        visible: Notifications.list.length > 0
                        Layout.alignment: Qt.AlignVCenter

                        Rectangle {
                            anchors.fill: parent
                            radius: 6
                            color: clearMouse.containsMouse ? Appearance.colors.colOnLayer0Hover : "transparent"
                            Behavior on color { ColorAnimation { duration: 100 } }
                        }

                        MaterialSymbol {
                            anchors.centerIn: parent
                            iconSize: 16
                            text: "delete_sweep"
                            color: Appearance.colors.colOnLayer2
                        }

                        MouseArea {
                            id: clearMouse
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: Notifications.list.forEach(n => Notifications.discardNotification(n.notificationId))
                        }
                    }
                }
            }

            Rectangle {
                Layout.fillWidth: true
                implicitHeight: 1
                color: Appearance.colors.colOutlineVariant
                opacity: 0.3
            }

            Item {
                Layout.fillWidth: true
                Layout.preferredHeight: Math.min(notifList.implicitHeight + 8, root.panelMaxHeight - 56)
                clip: true

                NotificationListView {
                    id: notifList
                    anchors.fill: parent
                    anchors.margins: 4
                    implicitWidth: parent.width
                    popup: false
                }

                StyledText {
                    anchors.centerIn: parent
                    text: Translation.tr("No new notifications")
                    font.pixelSize: Appearance.font.pixelSize.small
                    color: Appearance.colors.colSubtext
                    visible: Notifications.list.length === 0
                }
            }
        }
    }

    function open_() {
        open = true
    }

    function close() {
        open = false
        closed()
    }

    function toggle() {
        if (open) close()
        else open_()
    }
}
