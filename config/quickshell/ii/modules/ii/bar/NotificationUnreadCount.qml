import QtQuick
import qs.services
import qs.modules.common
import qs.modules.common.widgets

MaterialSymbol {
    id: root

    property color iconColor: Appearance.colors.colOnLayer0

    text: Notifications.silent ? "notifications_paused" : "notifications"
    iconSize: Appearance.font.pixelSize.larger
    color: iconColor

    Rectangle {
        id: notifPing
        visible: !Notifications.silent && Notifications.unread > 0
        anchors {
            right: parent.right
            top: parent.top
        }
        radius: Appearance.rounding.full
        color: Appearance.colors.colOnLayer0
        z: 1
        implicitWidth: 16
        implicitHeight: 16

        StyledText {
            anchors.centerIn: parent
            font.pixelSize: 9
            color: Appearance.colors.colLayer0
            text: Notifications.unread > 99 ? "99+" : Notifications.unread
            visible: Config.options.bar.indicators.notifications.showUnreadCount
        }
    }
}
