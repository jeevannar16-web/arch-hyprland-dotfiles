import qs.services
import qs.modules.common
import qs.modules.common.functions
import QtQuick
import QtQuick.Layouts
import Qt5Compat.GraphicalEffects
import Quickshell
import Quickshell.Services.Notifications

/**
 * A group of notifications from the same app.
 */
MouseArea {
    id: root
    property var notificationGroup
    property var notifications: notificationGroup?.notifications ?? []
    property int notificationCount: notifications.length
    property bool multipleNotifications: notificationCount > 1
    property bool expanded: false
    property bool popup: false
    property bool dragging: false
    property real dragStartX: 0
    property real dragStartY: 0
    property real padding: 10
    implicitHeight: background.implicitHeight

    property real dragConfirmThreshold: 70
    property real dismissOvershoot: 20
    property var qmlParent: root?.parent?.parent
    property var parentDragIndex: qmlParent?.dragIndex
    property var parentDragDistance: qmlParent?.dragDistance
    property var dragIndexDiff: Math.abs(parentDragIndex - index)
    property real rubberBand: 40
    function rubberBanded(raw) {
        var abs = Math.abs(raw)
        if (abs <= root.rubberBand) return raw
        return (raw < 0 ? -1 : 1) * (root.rubberBand + (abs - root.rubberBand) * 0.35)
    }
    property real xOffset: dragIndexDiff == 0 ? rubberBanded(parentDragDistance) : 
        Math.abs(parentDragDistance) > dragConfirmThreshold ? 0 :
        dragIndexDiff == 1 ? (rubberBanded(parentDragDistance) * 0.3) :
        dragIndexDiff == 2 ? (rubberBanded(parentDragDistance) * 0.1) : 0

    property real velocityX: 0
    property real lastDragX: 0
    property real lastDragTime: 0
    property real flingThreshold: 700

    property var firstNotif: notificationGroup?.notifications[notificationGroup.notifications.length - 1]
    property bool hasActions: firstNotif?.actions?.length > 0

    property string displayAppName: {
        var raw = notificationGroup?.appName || firstNotif?.appName || ""
        var generic = ["notify-send", "dunst", "dunstify", "mako", "swaync", "fnott", "deadd", "notification-daemon", "quickshell"]
        if (generic.indexOf(raw.toLowerCase()) !== -1 || raw === "")
            return firstNotif?.summary || raw
        return raw
    }

    function appAccentColor() {
        var name = root.displayAppName || ""
        var hash = 0
        for (var i = 0; i < name.length; i++) {
            hash = ((hash << 5) - hash) + name.charCodeAt(i)
            hash |= 0
        }
        var palette = [
            Appearance.m3colors.m3primary,
            Appearance.m3colors.m3secondary,
            Appearance.m3colors.m3tertiary,
            Appearance.m3colors.m3success,
            ColorUtils.mix(Appearance.m3colors.m3primary, Appearance.m3colors.m3tertiary, 0.5),
        ]
        return palette[Math.abs(hash) % palette.length]
    }

    function isCriticalUrgency(u) {
        return u === NotificationUrgency.Critical || u === "Critical" || u === "critical" || u === 2 || u === "2"
    }

    function urgencyAccent() {
        if (!firstNotif) return Appearance.m3colors.m3primary
        var u = firstNotif.urgency
        if (root.isCriticalUrgency(u))
            return Appearance.m3colors.m3error
        return root.appAccentColor()
    }

    function monogramColor(name) {
        if (!name) return Appearance.m3colors.m3primaryContainer
        var hash = 0
        for (var i = 0; i < name.length; i++) {
            hash = ((hash << 5) - hash) + name.charCodeAt(i)
            hash |= 0
        }
        var palette = [
            Appearance.m3colors.m3primaryContainer,
            Appearance.m3colors.m3secondaryContainer,
            Appearance.m3colors.m3tertiaryContainer,
            Appearance.m3colors.m3errorContainer,
            Appearance.m3colors.m3surfaceContainerHighest,
        ]
        return palette[Math.abs(hash) % palette.length]
    }

    function destroyWithAnimation(left = false) {
        root.qmlParent.resetDrag()
        background.anchors.leftMargin = background.anchors.leftMargin
        destroyAnimation.left = left
        destroyAnimation.running = true
    }

    hoverEnabled: true
    onContainsMouseChanged: {
        if (!root.popup) return
        if (root.containsMouse) {
            root.notifications.forEach(notif => Notifications.cancelTimeout(notif.notificationId))
            if (progressAnim) progressAnim.pause()
        } else {
            root.notifications.forEach(notif => Notifications.resumeTimeout(notif.notificationId))
            if (progressAnim) progressAnim.resume()
        }
    }

    SequentialAnimation {
        id: destroyAnimation
        property bool left: true
        running: false

        NumberAnimation {
            target: background.anchors
            property: "leftMargin"
            to: (root.width + root.dismissOvershoot) * (destroyAnimation.left ? -1 : 1)
            duration: Appearance.animation.elementMove.duration
            easing.type: Easing.OutCubic
        }
        onFinished: {
            root.notifications.forEach(notif => Qt.callLater(() => Notifications.discardNotification(notif.notificationId)))
        }
    }

    property bool retracting: false
    function toggleExpanded() {
        if (root.expanded) {
            // Collapse: stagger cards out in reverse order, then collapse
            popupCard.beginRetract()
        } else {
            implicitHeightAnim.enabled = false
            root.expanded = true
        }
    }

    // Drag/swipe/right-click handling lives on the root MouseArea: it is the last
    // item in the hit-test chain, so it only receives presses no child consumed.
    acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
    onPressed: (mouse) => {
        if (mouse.button === Qt.RightButton) {
            root.toggleExpanded()
            return
        }
        if (mouse.button === Qt.MiddleButton) {
            root.destroyWithAnimation()
            return
        }
        root.dragStartX = mouse.x
        root.dragStartY = mouse.y
        root.qmlParent.dragIndex = root.index ?? root.parent.children.indexOf(root)
    }
    onPositionChanged: (mouse) => {
        if (!(mouse.buttons & Qt.LeftButton)) return
        var dx = mouse.x - root.dragStartX
        root.qmlParent.dragDistance = dx
        var now = Date.now()
        var dt = Math.max(now - root.lastDragTime, 1)
        var instant = (dx - root.lastDragX) / dt * 1000
        root.velocityX = root.velocityX * 0.55 + instant * 0.45
        root.lastDragX = dx
        root.lastDragTime = now
        root.dragging = true
    }
    onReleased: (mouse) => {
        if (mouse.button !== Qt.LeftButton) return
        root.dragging = false
        if (Math.abs(root.qmlParent.dragDistance) > root.dragConfirmThreshold || Math.abs(root.velocityX) > root.flingThreshold) {
            var direction = root.qmlParent.dragDistance < 0 || root.velocityX < 0 ? -1 : 1
            root.destroyWithAnimation(direction < 0)
        } else {
            root.qmlParent.resetDrag()
        }
        root.velocityX = 0
        root.lastDragX = 0
    }
    onCanceled: {
        root.dragging = false
        root.qmlParent.resetDrag()
        root.velocityX = 0
        root.lastDragX = 0
    }

    // Fanned shadows for stacked cards
    Item {
        anchors.fill: parent
        visible: root.popup && root.multipleNotifications

        Rectangle {
            x: 4; y: 5
            width: parent.width
            height: background.height
            radius: 16
            color: ColorUtils.transparentize(Appearance.m3colors.m3surfaceContainerHigh, Appearance.backgroundTransparency * 0.3)
            border.width: 1
            border.color: ColorUtils.transparentize(Appearance.m3colors.m3outlineVariant, 0.5)
            opacity: 0.5
        }
        Rectangle {
            x: 2; y: 3
            width: parent.width
            height: background.height
            radius: 16
            color: ColorUtils.transparentize(Appearance.m3colors.m3surfaceContainerHigh, Appearance.backgroundTransparency * 0.3)
            border.width: 1
            border.color: ColorUtils.transparentize(Appearance.m3colors.m3outlineVariant, 0.5)
            opacity: 0.65
        }
    }

    StyledRectangularShadow {
        target: background
        visible: popup
    }

    DropShadow {
        id: popupShadow
        anchors.fill: background
        source: background
        visible: popup
        radius: root.containsMouse ? 34 : 28
        samples: 64
        horizontalOffset: 0
        verticalOffset: root.containsMouse ? 9 : 6
        color: ColorUtils.transparentize(Appearance.m3colors.m3shadow, 0.35)
        transparentBorder: true
        cached: true

        Behavior on radius { NumberAnimation { duration: 200; easing.type: Easing.OutCubic } }
        Behavior on verticalOffset { NumberAnimation { duration: 200; easing.type: Easing.OutCubic } }
    }

    Rectangle {
        id: background
        anchors.left: parent.left
        width: parent.width
        color: popup ? ColorUtils.transparentize(Appearance.m3colors.m3surfaceContainerHigh, Appearance.backgroundTransparency * 0.3) : Appearance.colors.colLayer2
        radius: root.popup ? 16 : Appearance.rounding.small
        anchors.leftMargin: root.xOffset
        border.width: popup ? 1.5 : 0
        border.color: popup ? ColorUtils.transparentize(Appearance.m3colors.m3outlineVariant, 0.5) : "transparent"

        Behavior on anchors.leftMargin {
            enabled: !root.dragging
            NumberAnimation {
                duration: Appearance.animation.elementMove.duration
                easing.type: Easing.OutCubic
            }
        }

        clip: true
        implicitHeight: root.popup ? 
            (popupCard.implicitHeight + 18 + 18 + (multipleNotifications ? 24 : 0) + (progressBar.visible ? 3 : 0)) :
            root.expanded ? row.implicitHeight + padding * 2 :
            Math.min(80, row.implicitHeight + padding * 2)

        Behavior on implicitHeight {
            id: implicitHeightAnim
            animation: Appearance.animation.elementMoveFast.numberAnimation.createObject(this)
        }

        Item {
            anchors.fill: parent

            // ─── Sidebar mode ────────────────────────────────────────────────
            RowLayout {
                id: row
                visible: !root.popup
                anchors.top: parent.top
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.margins: root.padding
                spacing: 10

                NotificationAppIcon {
                    Layout.alignment: Qt.AlignTop
                    Layout.fillWidth: false
                    image: root?.multipleNotifications ? "" : notificationGroup?.notifications[0]?.image ?? ""
                    appIcon: root.notificationGroup?.appIcon
                    summary: root.notificationGroup?.notifications[root.notificationCount - 1]?.summary
                    urgency: root.notifications.some(n => root.isCriticalUrgency(n.urgency)) ? 
                        NotificationUrgency.Critical : NotificationUrgency.Normal
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: expanded ? (root.multipleNotifications ? 
                        (notificationGroup?.notifications[root.notificationCount - 1].image != "") ? 35 : 5 : 0) : 0
                    Behavior on spacing { animation: Appearance.animation.elementMoveFast.numberAnimation.createObject(this) }

                    Item {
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
                                text: (topRow.showAppName ? notificationGroup?.appName : notificationGroup?.notifications[0]?.summary) || ""
                                font.pixelSize: topRow.showAppName ? topRow.fontSize : Appearance.font.pixelSize.small
                                color: topRow.showAppName ? Appearance.colors.colSubtext : Appearance.colors.colOnLayer2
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
                            onClicked: root.toggleExpanded()
                            altAction: () => root.toggleExpanded()
                            StyledToolTip { text: Translation.tr("Tip: right-clicking a group\nalso expands it") }
                        }
                    }

                    StyledListView {
                        id: notificationsColumn
                        implicitHeight: contentHeight
                        Layout.fillWidth: true
                        spacing: expanded ? 5 : 3
                        interactive: false
                        Behavior on spacing { animation: Appearance.animation.elementMoveFast.numberAnimation.createObject(this) }
                        model: ScriptModel {
                            values: root.expanded ? root.notifications.slice().reverse() : root.notifications.slice().reverse().slice(0, 2)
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

            // ─── Popup card mode ─────────────────────────────────────────────
                ColumnLayout {
                id: popupCard
                visible: root.popup
                anchors.top: parent.top
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.margins: 18
                anchors.bottomMargin: 18
                spacing: 10

                property bool popupHasActions: root.hasActions
                property int retractPending: 0
                property int retractDone: 0

                function beginRetract() {
                    retractPending = root.notificationCount
                    retractDone = 0
                    root.retracting = true
                }

                function onRetractDone() {
                    retractDone++
                    if (retractDone >= retractPending) {
                        root.retracting = false
                        implicitHeightAnim.enabled = true
                        root.expanded = false
                    }
                }

                // Header row
                RowLayout {
                    spacing: 12
                    Layout.fillWidth: true

                    Item {
                        implicitWidth: 36
                        implicitHeight: 36
                        Layout.alignment: Qt.AlignTop

                        NotificationAppIcon {
                            id: headerIcon
                            anchors.fill: parent
                            image: root.firstNotif?.image ?? ""
                            appIcon: notificationGroup?.appIcon
                            summary: root.firstNotif?.summary
                            urgency: root.notifications.some(n => root.isCriticalUrgency(n.urgency)) ? 
                                NotificationUrgency.Critical : NotificationUrgency.Normal
                        }

                        Rectangle {
                            anchors.bottom: parent.bottom
                            anchors.right: parent.right
                            width: 8
                            height: 8
                            radius: 4
                            color: root.urgencyAccent()
                            border.width: 1
                            border.color: Appearance.m3colors.m3surfaceContainerHigh
                        }
                    }

                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 0

                        Item {
                            Layout.fillWidth: true
                            Layout.preferredHeight: appNameText.implicitHeight

                            StyledText {
                                id: appNameText
                                anchors.left: parent.left
                                anchors.right: popupTimeText.left
                                anchors.rightMargin: 6
                                text: root.displayAppName.toUpperCase()
                                font.pixelSize: Appearance.font.pixelSize.smallest
                                font.weight: Font.Medium
                                font.letterSpacing: 1.2
                                color: Appearance.m3colors.m3outline
                                elide: Text.ElideRight
                            }

                            StyledText {
                                id: popupTimeText
                                anchors.right: muteBtn.left
                                anchors.rightMargin: 6
                                anchors.verticalCenter: parent.verticalCenter
                                text: NotificationUtils.getFriendlyNotifTimeString(notificationGroup?.time)
                                font.pixelSize: 9
                                color: Appearance.m3colors.m3outline
                                opacity: 0.45
                            }

                            StyledText {
                                anchors.right: popupTimeText.left
                                anchors.rightMargin: 6
                                anchors.verticalCenter: parent.verticalCenter
                                visible: root.multipleNotifications
                                text: "+" + (root.notificationCount - 1)
                                font.pixelSize: 9
                                font.weight: Font.Medium
                                color: root.urgencyAccent()
                                opacity: 0.8
                            }

                            MaterialSymbol {
                                id: muteBtn
                                anchors.right: parent.right
                                anchors.verticalCenter: parent.verticalCenter
                                iconSize: 10
                                text: Notifications.silent ? "notifications_off" : "notifications"
                                color: Appearance.m3colors.m3primary
                                visible: root.containsMouse
                                MouseArea {
                                    anchors.fill: parent
                                    hoverEnabled: true
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked: Notifications.silent = !Notifications.silent
                                }
                            }
                        }
                    }

                    Item {
                        implicitWidth: 24
                        implicitHeight: 24
                        visible: root.containsMouse
                        Layout.alignment: Qt.AlignTop

                        Rectangle {
                            anchors.fill: parent
                            radius: 6
                            color: closeMouse.containsMouse ? Appearance.colors.colOnSurface : "transparent"
                            opacity: 0.08
                            Behavior on opacity { NumberAnimation { duration: 100 } }
                        }

                        MaterialSymbol {
                            anchors.centerIn: parent
                            iconSize: 14
                            text: "close"
                            color: Appearance.colors.colOnSurface
                            opacity: 0.7
                        }

                        MouseArea {
                            id: closeMouse
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: root.notifications.forEach(n => Notifications.discardNotification(n.notificationId))
                        }
                    }
                }

                // Group count bar (mini-header with divider)
                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: root.multipleNotifications ? 32 : 0
                    visible: root.multipleNotifications
                    radius: 6
                    color: ColorUtils.transparentize(root.urgencyAccent(), 0.9)

                    Rectangle {
                        anchors.top: parent.top
                        anchors.left: parent.left
                        anchors.right: parent.right
                        height: 1
                        color: root.urgencyAccent()
                        opacity: 0.15
                    }

                    RowLayout {
                        anchors.fill: parent
                        anchors.leftMargin: 8
                        anchors.rightMargin: 8
                        spacing: 6

                        MaterialSymbol {
                            iconSize: 12
                            text: "layers"
                            color: root.urgencyAccent()
                            opacity: 0.6
                        }

                        StyledText {
                            Layout.fillWidth: true
                            text: root.notificationCount + " " + Translation.tr("notifications") + " · " + root.displayAppName
                            font.pixelSize: 9
                            font.weight: Font.Medium
                            font.letterSpacing: 0.5
                            color: root.urgencyAccent()
                            opacity: 0.7
                            elide: Text.ElideRight
                        }

                        StyledText {
                            text: root.expanded ? "Less" : "Expand"
                            font.pixelSize: 9
                            font.weight: Font.Medium
                            color: root.urgencyAccent()
                            opacity: 0.85

                            MouseArea {
                                anchors.fill: parent
                                anchors.margins: -4
                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor
                                onClicked: root.toggleExpanded()
                            }
                        }
                    }
                }

                // Expanded notifications
                Repeater {
                    model: root.expanded ? root.notifications.slice().reverse() : []

                    delegate: Item {
                        required property var modelData
                        required property int index
                        implicitHeight: delegateBody.implicitHeight + 8
                        width: parent.width
                        opacity: root.retracting ? 0 : 1
                        transform: Scale {
                            id: delegateScale
                            origin.y: 0
                            xScale: 1
                            yScale: root.retracting ? 0.92 : 1
                        }

                        // Staggered unfurl on expand
                        Component.onCompleted: {
                            if (root.expanded && !root.retracting) {
                                delegateBody.opacity = 0
                                unfurlAnim.delay = index * 40
                                unfurlAnim.start()
                            }
                        }

                        SequentialAnimation {
                            id: unfurlAnim
                            property int delay: 0
                            running: false
                            PauseAnimation { duration: unfurlAnim.delay }
                            ParallelAnimation {
                                NumberAnimation {
                                    target: delegateBody
                                    property: "opacity"
                                    from: 0
                                    to: 1
                                    duration: 160
                                    easing.type: Easing.OutCubic
                                }
                                NumberAnimation {
                                    target: delegateScale
                                    property: "yScale"
                                    from: 0.9
                                    to: 1
                                    duration: 200
                                    easing.type: Easing.OutBack
                                    easing.overshoot: 1.1
                                }
                            }
                        }

                        // Staggered retract on collapse
                        Connections {
                            target: root
                            function onRetractingChanged() {
                                if (root.retracting) {
                                    retractAnim.delay = index * 40
                                    retractAnim.start()
                                }
                            }
                        }

                        SequentialAnimation {
                            id: retractAnim
                            property int delay: 0
                            running: false
                            PauseAnimation { duration: retractAnim.delay }
                            ParallelAnimation {
                                NumberAnimation {
                                    target: delegateBody
                                    property: "opacity"
                                    to: 0
                                    duration: 150
                                    easing.type: Easing.InCubic
                                }
                                NumberAnimation {
                                    target: delegateScale
                                    property: "yScale"
                                    to: 0.9
                                    duration: 180
                                    easing.type: Easing.InCubic
                                }
                            }
                            ScriptAction { script: popupCard.onRetractDone() }
                        }

                        Rectangle {
                            id: delegateBody
                            anchors.fill: parent
                            anchors.leftMargin: 8
                            radius: 6
                            color: Appearance.colors.colLayer2
                            visible: root.expanded

                            ColumnLayout {
                                anchors.fill: parent
                                anchors.margins: 8
                                spacing: 4

                                StyledText {
                                    Layout.fillWidth: true
                                    text: modelData.summary || ""
                                    font.pixelSize: Appearance.font.pixelSize.small
                                    font.weight: Font.DemiBold
                                    color: Appearance.colors.colOnSurface
                                    maximumLineCount: 1
                                    elide: Text.ElideRight
                                }
                                StyledText {
                                    Layout.fillWidth: true
                                    text: modelData.body || ""
                                    font.pixelSize: Appearance.font.pixelSize.small
                                    color: Appearance.colors.colOnSurfaceVariant
                                    maximumLineCount: 2
                                    elide: Text.ElideRight
                                    wrapMode: Text.Wrap
                                    visible: text !== ""
                                }
                            }
                        }
                    }
                }

                // Title
                StyledText {
                    Layout.fillWidth: true
                    text: root.firstNotif?.summary || ""
                    font.pixelSize: Appearance.font.pixelSize.small
                    font.weight: Font.Bold
                    color: Appearance.colors.colOnSurface
                    maximumLineCount: 2
                    elide: Text.ElideRight
                    wrapMode: Text.Wrap
                }

                // Body
                StyledText {
                    Layout.fillWidth: true
                    text: root.firstNotif?.body || ""
                    font.pixelSize: Appearance.font.pixelSize.smallie
                    color: Appearance.colors.colOnSurfaceVariant
                    opacity: 0.8
                    maximumLineCount: 3
                    elide: Text.ElideRight
                    wrapMode: Text.Wrap
                    visible: text !== ""
                }

                // Action pills
                Flow {
                    Layout.fillWidth: true
                    Layout.topMargin: 4
                    spacing: 8
                    visible: popupCard.popupHasActions

                    Repeater {
                        model: root.firstNotif?.actions || []
                        delegate: NotificationActionButton {
                            required property var modelData
                            implicitHeight: 28
                            leftPadding: 12
                            rightPadding: 12
                            buttonRadius: Appearance.rounding.full
                            buttonText: modelData.text
                            urgency: root.firstNotif?.urgency
                            font.pixelSize: Appearance.font.pixelSize.smallest
                            onClicked: Notifications.attemptInvokeAction(root.firstNotif.notificationId, modelData.identifier)
                        }
                    }

                    Item { Layout.fillWidth: true }
                }
            }

            // Urgency left-edge accent bar
            Rectangle {
                anchors.top: parent.top
                anchors.left: parent.left
                anchors.bottom: parent.bottom
                width: 4
                visible: root.popup
                color: root.urgencyAccent()
                radius: 2

                Rectangle {
                    anchors.fill: parent
                    anchors.rightMargin: 2
                    color: parent.color
                    opacity: 0.3
                    radius: 2
                }
            }

            // Critical urgency: soft pulsing halo around the accent bar
            Rectangle {
                anchors.top: parent.top
                anchors.left: parent.left
                anchors.bottom: parent.bottom
                width: 10
                visible: root.popup && root.isCriticalUrgency(root.firstNotif?.urgency)
                color: Appearance.m3colors.m3error
                radius: 5
                opacity: 0.12

                SequentialAnimation on opacity {
                    loops: Animation.Infinite
                    NumberAnimation { to: 0.3; duration: 1000; easing.type: Easing.InOutSine }
                    NumberAnimation { to: 0.12; duration: 1000; easing.type: Easing.InOutSine }
                }
            }

            // Progress bar
            Rectangle {
                id: progressBar
                anchors.bottom: parent.bottom
                anchors.left: parent.left
                anchors.right: parent.right
                height: 3
                visible: root.popup && (root.firstNotif?.timeout ?? 0) > 0
                color: root.urgencyAccent()
                opacity: 0.3
                radius: height / 2

                Rectangle {
                    id: progressFill
                    anchors.left: parent.left
                    anchors.top: parent.top
                    anchors.bottom: parent.bottom
                    width: progressBar.width
                    color: root.urgencyAccent()
                    opacity: 0.7
                    radius: height / 2

                    NumberAnimation on width {
                        id: progressAnim
                        from: progressBar.width
                        to: 0
                        duration: Math.max(root.firstNotif?.timeout ?? 5000, 1000)
                        easing.type: Easing.OutCubic
                        running: progressBar.visible
                    }
                }
            }
        }

        // Inner top highlight — raised glass edge
        Rectangle {
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            height: 1
            visible: root.popup
            color: ColorUtils.transparentize("white", 0.9)
            opacity: 0.5
        }

        // Arrival highlight sweep (glint)
        Rectangle {
            id: highlightSweep
            anchors.top: parent.top
            anchors.bottom: parent.bottom
            width: parent.width * 0.55
            x: -width
            visible: root.popup
            gradient: Gradient {
                orientation: Gradient.Horizontal
                GradientStop { position: 0.0; color: "transparent" }
                GradientStop { position: 0.5; color: ColorUtils.transparentize("white", 0.82) }
                GradientStop { position: 1.0; color: "transparent" }
            }
            opacity: 0

            Component.onCompleted: {
                if (root.popup) sweepAnim.start()
            }

            SequentialAnimation {
                id: sweepAnim
                running: false
                PauseAnimation { duration: 250 }
                ParallelAnimation {
                    NumberAnimation {
                        target: highlightSweep
                        property: "opacity"
                        to: 0.55
                        duration: 120
                        easing.type: Easing.OutCubic
                    }
                    NumberAnimation {
                        target: highlightSweep
                        property: "x"
                        to: highlightSweep.parent.width
                        duration: 650
                        easing.type: Easing.InCubic
                    }
                }
                NumberAnimation {
                    target: highlightSweep
                    property: "opacity"
                    to: 0
                    duration: 200
                    easing.type: Easing.InCubic
                }
            }
        }

        // Hover scale transform
        transform: Scale {
            origin.x: background.width / 2
            origin.y: background.height / 2
            xScale: (root.popup && root.containsMouse) ? 1.015 : 1.0
            yScale: (root.popup && root.containsMouse) ? 1.015 : 1.0
            Behavior on xScale { NumberAnimation { duration: 150; easing.type: Easing.OutCubic } }
            Behavior on yScale { NumberAnimation { duration: 150; easing.type: Easing.OutCubic } }
        }

        // Subtle gradient overlay
        Rectangle {
            anchors.fill: parent
            radius: parent.radius
            visible: root.popup
            gradient: Gradient {
                orientation: Gradient.Vertical
                GradientStop { position: 0.0; color: ColorUtils.transparentize("white", 0.98) }
                GradientStop { position: 0.5; color: "transparent" }
                GradientStop { position: 1.0; color: ColorUtils.transparentize("black", 0.98) }
            }
            opacity: 0.5
        }
    }
}
