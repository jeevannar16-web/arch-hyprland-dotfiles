import QtQuick
import qs.services
import qs.modules.common
import qs.modules.common.widgets

Item {
    id: root

    property color iconColor
    property color accentColor
    property bool notificationPanelOpen: false

    signal clicked()

    implicitWidth: icon.implicitWidth
    implicitHeight: icon.implicitHeight

    readonly property bool hasUnread: !Notifications.silent && Notifications.unread > 0
    readonly property bool silentMode: Notifications.silent

    MaterialSymbol {
        id: icon
        iconSize: Appearance.font.pixelSize.larger
        color: root.iconColor

        text: root.silentMode ? "notifications_paused"
            : root.hasUnread ? "notifications_active"
            : "notifications"

        Behavior on text {
            enabled: !root.silentMode
            SequentialAnimation {
                PropertyAction { target: icon; property: "text" }
                NumberAnimation { target: iconScale; property: "xScale"; to: 1.15; duration: 80 }
                NumberAnimation { target: iconScale; property: "yScale"; to: 1.15; duration: 80 }
                NumberAnimation { target: iconScale; property: "xScale"; to: 1.0; duration: 120; easing.type: Easing.OutCubic }
                NumberAnimation { target: iconScale; property: "yScale"; to: 1.0; duration: 120; easing.type: Easing.OutCubic }
            }
        }

        transform: Scale {
            id: iconScale
            origin.x: icon.width / 2
            origin.y: icon.height / 2
            xScale: root.notificationPanelOpen ? 0.92 : 1.0
            yScale: root.notificationPanelOpen ? 0.92 : 1.0
            Behavior on xScale {
                NumberAnimation { duration: 120; easing.type: Easing.OutCubic }
            }
            Behavior on yScale {
                NumberAnimation { duration: 120; easing.type: Easing.OutCubic }
            }
        }
    }

    Rectangle {
        id: badge
        visible: root.hasUnread
        anchors {
            right: parent.right
            top: parent.top
            rightMargin: -3
            topMargin: -4
        }
        radius: Math.min(width, height) / 2
        color: root.accentColor || "#000000"
        z: 2
        implicitWidth: Math.max(badgeText.implicitWidth + 8, 16)
        implicitHeight: 16

        StyledText {
            id: badgeText
            anchors.centerIn: parent
            font.pixelSize: 9
            font.weight: Font.DemiBold
            color: Appearance.m3colors.m3OnPrimary
            text: Notifications.unread > 99 ? "99+" : Notifications.unread
            horizontalAlignment: Text.AlignHCenter

            onTextChanged: if (root.hasUnread) root.animateIncrement()
        }

        Behavior on implicitWidth {
            enabled: badge.visible
            NumberAnimation { duration: 120; easing.type: Easing.OutBack }
        }
        Behavior on implicitHeight {
            enabled: badge.visible
            NumberAnimation { duration: 120; easing.type: Easing.OutBack }
        }
    }

    Rectangle {
        id: hoverBg
        anchors.centerIn: parent
        width: parent.width + 12
        height: parent.height + 12
        radius: 8
        color: root.iconColor
        opacity: mouseArea.containsMouse ? 0.08 : 0
        z: 0

        Behavior on opacity {
            NumberAnimation { duration: 150; easing.type: Easing.OutCubic }
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }

    SequentialAnimation {
        id: pulseAnim
        NumberAnimation { target: iconScale; property: "xScale"; to: 1.25; duration: 100; easing.type: Easing.OutQuad }
        NumberAnimation { target: iconScale; property: "yScale"; to: 1.25; duration: 100; easing.type: Easing.OutQuad }
        NumberAnimation { target: iconScale; property: "xScale"; to: 1.0; duration: 200; easing.type: Easing.OutBack }
        NumberAnimation { target: iconScale; property: "yScale"; to: 1.0; duration: 200; easing.type: Easing.OutBack }
    }

    function animateIncrement() {
        pulseAnim.running = true
    }
}
