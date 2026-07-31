import qs.services
import qs.modules.common
import qs.modules.common.functions
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.Notifications

/**
 * A group of notifications from the same app.
 * Similar to Android's notifications
 */
MouseArea { // Notification group area
    id: root
    property var notificationGroup
    property var notifications: notificationGroup?.notifications ?? []
    property int notificationCount: notifications.length
    property bool multipleNotifications: notificationCount > 1
    property bool expanded: false
    property bool popup: false
    property real padding: 10
    implicitHeight: background.implicitHeight

    property real dragConfirmThreshold: 70 // Drag further to discard notification
    property real dismissOvershoot: 20 // Account for gaps and bouncy animations
    property var qmlParent: root?.parent?.parent // There's something between this and the parent ListView
    property var parentDragIndex: qmlParent?.dragIndex
    property var parentDragDistance: qmlParent?.dragDistance
    property var dragIndexDiff: Math.abs(parentDragIndex - index)
    property real xOffset: dragIndexDiff == 0 ? parentDragDistance : 
        Math.abs(parentDragDistance) > dragConfirmThreshold ? 0 :
        dragIndexDiff == 1 ? (parentDragDistance * 0.3) :
        dragIndexDiff == 2 ? (parentDragDistance * 0.1) : 0

    function destroyWithAnimation(left = false) {
        root.qmlParent.resetDrag()
        background.anchors.leftMargin = background.anchors.leftMargin; // Break binding
        destroyAnimation.left = left;
        destroyAnimation.running = true;
    }

    hoverEnabled: true
    onContainsMouseChanged: {
        if (!root.popup) return;
        if (root.containsMouse) {
            root.notifications.forEach(notif => Notifications.cancelTimeout(notif.notificationId));
            if (progressAnim) progressAnim.pause();
        } else {
            root.notifications.forEach(notif => Notifications.timeoutNotification(notif.notificationId));
            if (progressAnim) progressAnim.resume();
        }
    }

    SequentialAnimation { // Drag finish animation
        id: destroyAnimation
        property bool left: true
        running: false

        NumberAnimation {
            target: background.anchors
            property: "leftMargin"
            to: (root.width + root.dismissOvershoot) * (destroyAnimation.left ? -1 : 1)
            duration: Appearance.animation.elementMove.duration
            easing.type: Appearance.animation.elementMove.type
            easing.bezierCurve: Appearance.animation.elementMove.bezierCurve
        }
        onFinished: () => {
            root.notifications.forEach((notif) => {
                Qt.callLater(() => {
                    Notifications.discardNotification(notif.notificationId);
                });
            });
        }
    }

    function toggleExpanded() {
        if (expanded) implicitHeightAnim.enabled = true;
        else implicitHeightAnim.enabled = false;
        root.expanded = !root.expanded;
    }

    DragManager { // Drag manager
        id: dragManager
        anchors.fill: parent
        interactive: !expanded
        automaticallyReset: false
        acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton

        onPressed: {
            if (mouse.button === Qt.RightButton) 
                root.toggleExpanded();
        }

        onClicked: (mouse) => {
            if (mouse.button === Qt.MiddleButton) 
                root.destroyWithAnimation();
        }

        onDraggingChanged: () => {
            if (dragging) {
                root.qmlParent.dragIndex = root.index ?? root.parent.children.indexOf(root);
            }
        }

        onDragDiffXChanged: () => {
            root.qmlParent.dragDistance = dragDiffX;
        }

        onDragReleased: (diffX, diffY) => {
            if (Math.abs(diffX) > root.dragConfirmThreshold)
                root.destroyWithAnimation(diffX < 0);
            else 
                dragManager.resetDrag();
        }
    }

    StyledRectangularShadow {
        target: background
        visible: popup
    }
    Rectangle { // Background of the notification
        id: background
        anchors.left: parent.left
        width: parent.width
        color: popup ? Appearance.colors.colBackgroundSurfaceContainer : Appearance.colors.colLayer2
        radius: Appearance.rounding.small
        anchors.leftMargin: root.xOffset
        border.width: popup ? 1 : 0
        border.color: popup ? ColorUtils.transparentize(Appearance.m3colors.m3outlineVariant, 0.7) : "transparent"

        Behavior on anchors.leftMargin {
            enabled: !dragManager.dragging
            NumberAnimation {
                duration: Appearance.animation.elementMove.duration
                easing.type: Appearance.animation.elementMove.type
                easing.bezierCurve: Appearance.animationCurves.expressiveFastSpatial
            }
        }
        
        clip: true
        implicitHeight: root.popup ? 
            (popupCard.implicitHeight + 14 + 14 + (progressBar.visible ? 3 : 0)) :
            root.expanded ? row.implicitHeight + padding * 2 :
            Math.min(80, row.implicitHeight + padding * 2)

        Behavior on implicitHeight {
            id: implicitHeightAnim
            animation: Appearance.animation.elementMoveFast.numberAnimation.createObject(this)
        }

        Item {
            anchors.fill: parent

            RowLayout { // Left column for icon, right column for content (sidebar mode)
                id: row
                visible: !root.popup
                anchors.top: parent.top
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.margins: root.padding
                spacing: 10

                NotificationAppIcon { // Icons
                    Layout.alignment: Qt.AlignTop
                    Layout.fillWidth: false
                    image: root?.multipleNotifications ? "" : notificationGroup?.notifications[0]?.image ?? ""
                    appIcon: root.notificationGroup?.appIcon
                    summary: root.notificationGroup?.notifications[root.notificationCount - 1]?.summary
                    urgency: root.notifications.some(n => n.urgency === NotificationUrgency.Critical.toString()) ? 
                        NotificationUrgency.Critical : NotificationUrgency.Normal
                }

                ColumnLayout { // Content
                    Layout.fillWidth: true
                    spacing: expanded ? (root.multipleNotifications ? 
                        (notificationGroup?.notifications[root.notificationCount - 1].image != "") ? 35 : 
                        5 : 0) : 0
                    Behavior on spacing {
                        animation: Appearance.animation.elementMoveFast.numberAnimation.createObject(this)
                    }

                    Item { // App name (or summary when there's only 1 notif) and time
                        id: topRow
                        Layout.fillWidth: true
                        property real fontSize: Appearance.font.pixelSize.smaller
                        property bool showAppName: root.multipleNotifications
                        implicitHeight: Math.max(topTextRow.implicitHeight, expandButton.implicitHeight)

                        RowLayout {
                            id: topTextRow
                            anchors.left: parent.left
                            anchors.right: expandButton.left
                            anchors.verticalCenter: parent.verticalCenter
                            spacing: 5
                            StyledText {
                                id: appName
                                elide: Text.ElideRight
                                Layout.fillWidth: true
                                text: (topRow.showAppName ?
                                    notificationGroup?.appName :
                                    notificationGroup?.notifications[0]?.summary) || ""
                                font.pixelSize: topRow.showAppName ?
                                    topRow.fontSize :
                                    Appearance.font.pixelSize.small
                                color: topRow.showAppName ?
                                    Appearance.colors.colSubtext :
                                    Appearance.colors.colOnLayer2
                            }
                            StyledText {
                                id: timeText
                                Layout.rightMargin: 10
                                horizontalAlignment: Text.AlignLeft
                                text: NotificationUtils.getFriendlyNotifTimeString(notificationGroup?.time)
                                font.pixelSize: topRow.fontSize
                                color: Appearance.colors.colSubtext
                            }
                        }
                        NotificationGroupExpandButton {
                            id: expandButton
                            anchors.right: parent.right
                            anchors.verticalCenter: parent.verticalCenter
                            count: root.notificationCount
                            expanded: root.expanded
                            fontSize: topRow.fontSize
                            onClicked: { root.toggleExpanded() }
                            altAction: () => { root.toggleExpanded() }

                            StyledToolTip {
                                text: Translation.tr("Tip: right-clicking a group\nalso expands it")
                            }
                        }
                    }

                    StyledListView { // Notification body (expanded)
                        id: notificationsColumn
                        implicitHeight: contentHeight
                        Layout.fillWidth: true
                        spacing: expanded ? 5 : 3
                        interactive: false
                        Behavior on spacing {
                            animation: Appearance.animation.elementMoveFast.numberAnimation.createObject(this)
                        }
                        model: ScriptModel {
                            values: root.expanded ? root.notifications.slice().reverse() : 
                                root.notifications.slice().reverse().slice(0, 2)
                        }
                        delegate: NotificationItem {
                            required property int index
                            required property var modelData
                            notificationObject: modelData
                            expanded: root.expanded
                            onlyNotification: (root.notificationCount === 1)
                            opacity: (!root.expanded && index == 1 && root.notificationCount > 2) ? 0.5 : 1
                            visible: root.expanded || (index < 2)
                            anchors.left: parent?.left
                            anchors.right: parent?.right
                        }
                    }
                }
            }

            ColumnLayout { // Popup card layout
                id: popupCard
                visible: root.popup
                anchors.top: parent.top
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.margins: 14
                anchors.bottomMargin: 14
                spacing: 6

                property var firstNotif: notificationGroup?.notifications[notificationGroup.notifications.length - 1]
                property bool hasActions: firstNotif?.actions?.length > 0

                RowLayout { // Header: icon + app name + time + close
                    spacing: 10
                    Layout.fillWidth: true

                    NotificationAppIcon {
                        implicitSize: 28
                        image: popupCard.firstNotif?.image ?? ""
                        appIcon: notificationGroup?.appIcon
                        summary: popupCard.firstNotif?.summary
                        urgency: root.notifications.some(n => n.urgency === NotificationUrgency.Critical.toString()) ? 
                            NotificationUrgency.Critical : NotificationUrgency.Normal
                    }

                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 0

                        StyledText { // App name (uppercase/muted)
                            text: (notificationGroup?.appName || popupCard.firstNotif?.appName || "").toUpperCase()
                            font.pixelSize: Appearance.font.pixelSize.smallest
                            font.weight: Font.Medium
                            color: Appearance.colors.colOnSurfaceVariant
                            elide: Text.ElideRight
                            Layout.fillWidth: true
                        }

                        StyledText { // Timestamp
                            text: NotificationUtils.getFriendlyNotifTimeString(notificationGroup?.time)
                            font.pixelSize: Appearance.font.pixelSize.smallest
                            color: Appearance.colors.colSubtext
                        }
                    }

                    Item { // Close button (visible on hover)
                        implicitWidth: 22
                        implicitHeight: 22
                        visible: root.containsMouse
                        Layout.alignment: Qt.AlignTop

                        Rectangle {
                            anchors.fill: parent
                            radius: 5
                            color: closeMouse.containsMouse ? Appearance.colors.colLayer0Hover : "transparent"
                            Behavior on color { ColorAnimation { duration: 100 } }
                        }

                        MaterialSymbol {
                            anchors.centerIn: parent
                            iconSize: 14
                            text: "close"
                            color: Appearance.colors.colOnLayer0
                        }

                        MouseArea {
                            id: closeMouse
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: {
                                root.notifications.forEach(n => Notifications.discardNotification(n.notificationId))
                            }
                        }
                    }
                }

                StyledText { // Title (bold)
                    Layout.fillWidth: true
                    text: popupCard.firstNotif?.summary || ""
                    font.pixelSize: Appearance.font.pixelSize.normal
                    font.weight: Font.DemiBold
                    color: Appearance.colors.colOnSurface
                    maximumLineCount: 2
                    elide: Text.ElideRight
                    wrapMode: Text.Wrap
                }

                StyledText { // Body (2-3 line truncation)
                    Layout.fillWidth: true
                    text: popupCard.firstNotif?.body || ""
                    font.pixelSize: Appearance.font.pixelSize.small
                    color: Appearance.colors.colOnSurfaceVariant
                    maximumLineCount: 3
                    elide: Text.ElideRight
                    wrapMode: Text.Wrap
                    visible: text !== ""
                }

                Flow { // Action pills
                    Layout.fillWidth: true
                    Layout.topMargin: 2
                    spacing: 6
                    visible: popupCard.hasActions

                    Repeater {
                        model: popupCard.firstNotif?.actions || []
                        delegate: NotificationActionButton {
                            required property var modelData
                            implicitHeight: 28
                            leftPadding: 12
                            rightPadding: 12
                            buttonRadius: Appearance.rounding.full
                            buttonText: modelData.text
                            urgency: popupCard.firstNotif?.urgency
                            font.pixelSize: Appearance.font.pixelSize.smallest

                            onClicked: {
                                Notifications.attemptInvokeAction(popupCard.firstNotif.notificationId, modelData.identifier)
                            }
                        }
                    }

                    Item { Layout.fillWidth: true }
                }
            }

            Rectangle { // Progress bar (auto-dismiss timer)
                id: progressBar
                anchors.bottom: parent.bottom
                anchors.left: parent.left
                anchors.right: parent.right
                height: 3
                visible: root.popup && (popupCard.firstNotif?.timeout ?? 0) > 0
                color: Appearance.m3colors.m3primary
                opacity: 0.3
                radius: height / 2

                Rectangle {
                    id: progressFill
                    anchors.left: parent.left
                    anchors.top: parent.top
                    anchors.bottom: parent.bottom
                    anchors.leftMargin: 0
                    width: progressBar.width
                    color: Appearance.m3colors.m3primary
                    opacity: 0.7
                    radius: height / 2

                    NumberAnimation on width {
                        id: progressAnim
                        from: progressBar.width
                        to: 0
                        duration: Math.max(popupCard.firstNotif?.timeout ?? 5000, 1000)
                        easing.type: Easing.Linear
                        running: progressBar.visible
                    }
                }
            }
        }
    }
}
