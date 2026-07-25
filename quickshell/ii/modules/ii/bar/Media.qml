import qs.modules.common
import qs.modules.common.widgets
import qs.services
import qs
import qs.modules.common.functions

import QtQuick
import QtQuick.Layouts
import Quickshell.Services.Mpris
import Quickshell.Hyprland

Item {
    id: root
    property bool borderless: Config.options.bar.borderless
    readonly property MprisPlayer activePlayer: MprisController.activePlayer
    readonly property string cleanedTitle: StringUtils.cleanMusicTitle(activePlayer?.trackTitle) || Translation.tr("No media")
    readonly property bool isPlaying: activePlayer?.isPlaying ?? false
    readonly property bool hasPlayer: activePlayer !== null && activePlayer !== undefined

    Layout.fillHeight: true
    implicitWidth: hasPlayer ? (isPlaying ? trackRow.implicitWidth + 16 : 32) : 0
    implicitHeight: Appearance.sizes.barHeight

    visible: hasPlayer
    clip: true

    Behavior on implicitWidth {
        NumberAnimation { duration: 300; easing.type: Easing.OutCubic }
    }

    Timer {
        running: activePlayer?.playbackState == MprisPlaybackState.Playing
        interval: Config.options.resources.updateInterval
        repeat: true
        onTriggered: activePlayer.positionChanged()
    }

    // Pulse animation for background
    SequentialAnimation {
        id: pulseAnim
        running: root.isPlaying
        loops: Animation.Infinite
        NumberAnimation {
            target: bgGlow
            property: "opacity"
            from: 0.15; to: 0.4
            duration: 1200
            easing.type: Easing.InOutSine
        }
        NumberAnimation {
            target: bgGlow
            property: "opacity"
            from: 0.4; to: 0.15
            duration: 1200
            easing.type: Easing.InOutSine
        }
    }

    // Glow behind icon
    Rectangle {
        id: bgGlow
        width: 32
        height: 32
        radius: 16
        anchors.verticalCenter: parent.verticalCenter
        x: 2
        opacity: 0
        visible: root.isPlaying

        gradient: Gradient {
            orientation: Gradient.Vertical
            GradientStop { position: 0.0; color: Qt.rgba(Appearance.colors.colPrimary.r, Appearance.colors.colPrimary.g, Appearance.colors.colPrimary.b, 0.8) }
            GradientStop { position: 1.0; color: Qt.rgba(Appearance.colors.colPrimary.r, Appearance.colors.colPrimary.g, Appearance.colors.colPrimary.b, 0.0) }
        }
    }

    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.MiddleButton | Qt.BackButton | Qt.ForwardButton | Qt.RightButton | Qt.LeftButton
        onPressed: (event) => {
            if (event.button === Qt.MiddleButton) {
                activePlayer.togglePlaying();
            } else if (event.button === Qt.BackButton) {
                activePlayer.previous();
            } else if (event.button === Qt.ForwardButton || event.button === Qt.RightButton) {
                activePlayer.next();
            } else if (event.button === Qt.LeftButton) {
                GlobalStates.mediaControlsOpen = !GlobalStates.mediaControlsOpen
            }
        }
    }

    Row {
        id: trackRow
        anchors.verticalCenter: parent.verticalCenter
        x: 4
        spacing: 6

        // Icon with progress
        Item {
            width: 26
            height: 26
            anchors.verticalCenter: parent.verticalCenter

            ClippedFilledCircularProgress {
                anchors.centerIn: parent
                lineWidth: 2
                value: activePlayer?.position / activePlayer?.length
                implicitSize: 26
                colPrimary: root.isPlaying ? Appearance.colors.colPrimary : Appearance.colors.colOnSecondaryContainer
                enableAnimation: false

                Behavior on colPrimary {
                    animation: Appearance.animation.elementMoveFast.colorAnimation.createObject(this)
                }
            }

            MaterialSymbol {
                anchors.centerIn: parent
                fill: 1
                text: root.isPlaying ? "pause" : "music_note"
                iconSize: 14
                color: root.isPlaying ? Appearance.colors.colPrimary : Appearance.m3colors.m3onSecondaryContainer

                Behavior on color {
                    animation: Appearance.animation.elementMoveFast.colorAnimation.createObject(this)
                }
            }
        }

        // Track info
        Column {
            anchors.verticalCenter: parent.verticalCenter
            visible: root.isPlaying
            spacing: -2

            StyledText {
                width: 150
                horizontalAlignment: Text.AlignLeft
                elide: Text.ElideRight
                color: Appearance.colors.colOnLayer1
                font.pixelSize: 11
                font.weight: Font.DemiBold
                text: cleanedTitle
            }

            StyledText {
                visible: activePlayer?.trackArtist
                width: 150
                horizontalAlignment: Text.AlignLeft
                elide: Text.ElideRight
                color: Qt.rgba(Appearance.colors.colOnLayer1.r, Appearance.colors.colOnLayer1.g, Appearance.colors.colOnLayer1.b, 0.5)
                font.pixelSize: 9
                text: activePlayer?.trackArtist ?? ""
            }
        }
    }
}
