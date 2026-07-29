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
    implicitWidth: hasPlayer ? (isPlaying ? trackRow.implicitWidth + 8 : 32) : 0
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

    // Progress bar line at bottom
    Rectangle {
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        height: 2
        visible: root.isPlaying
        color: Appearance.colors.colPrimary

        Rectangle {
            anchors.left: parent.left
            anchors.top: parent.top
            anchors.bottom: parent.bottom
            width: parent.width * (activePlayer?.position / activePlayer?.length || 0)
            color: Qt.rgba(Appearance.colors.colOnPrimary.r, Appearance.colors.colOnPrimary.g, Appearance.colors.colOnPrimary.b, 0.6)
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
        x: 2
        spacing: 2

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
                width: 110
                horizontalAlignment: Text.AlignLeft
                elide: Text.ElideRight
                color: Appearance.colors.colOnLayer1
                font.pixelSize: 11
                font.weight: Font.DemiBold
                text: cleanedTitle
            }

            StyledText {
                visible: activePlayer?.trackArtist
                width: 80
                horizontalAlignment: Text.AlignLeft
                elide: Text.ElideRight
                color: Qt.rgba(Appearance.colors.colOnLayer1.r, Appearance.colors.colOnLayer1.g, Appearance.colors.colOnLayer1.b, 0.5)
                font.pixelSize: 9
                text: activePlayer?.trackArtist ?? ""
            }
        }

        // Control buttons
        Row {
            anchors.verticalCenter: parent.verticalCenter
            visible: root.isPlaying
            spacing: 1

            // Previous
            MaterialSymbol {
                iconSize: 16
                text: "skip_previous"
                color: Appearance.colors.colOnLayer1
                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: activePlayer.previous()
                }
            }

            // Play/Pause
            MaterialSymbol {
                iconSize: 16
                text: root.isPlaying ? "pause" : "play_arrow"
                color: Appearance.colors.colPrimary
                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: activePlayer.togglePlaying()
                }
            }

            // Next
            MaterialSymbol {
                iconSize: 16
                text: "skip_next"
                color: Appearance.colors.colOnLayer1
                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: activePlayer.next()
                }
            }
        }

        // Timer
        Row {
            anchors.verticalCenter: parent.verticalCenter
            visible: root.isPlaying
            spacing: 0

            StyledText {
                font.pixelSize: 9
                color: Appearance.colors.colOnLayer1
                text: {
                    if (!activePlayer) return "0:00";
                    var pos = Math.floor(activePlayer.position || 0);
                    var min = Math.floor(pos / 60);
                    var sec = Math.floor(pos % 60);
                    return min + ":" + (sec < 10 ? "0" : "") + sec;
                }
            }

            StyledText {
                font.pixelSize: 9
                color: Qt.rgba(Appearance.colors.colOnLayer1.r, Appearance.colors.colOnLayer1.g, Appearance.colors.colOnLayer1.b, 0.5)
                text: {
                    if (!activePlayer) return " / 0:00";
                    var len = Math.floor(activePlayer.length || 0);
                    var min = Math.floor(len / 60);
                    var sec = Math.floor(len % 60);
                    return " / " + min + ":" + (sec < 10 ? "0" : "") + sec;
                }
            }
        }
    }
}