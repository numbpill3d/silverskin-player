/*
 * Silverskin Player: controls whichever MPRIS player is active.
 * Uses org.kde.plasma.private.mpris, the same model Plasma's own media controller uses.
 */
import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.core as PlasmaCore
import org.kde.plasma.private.mpris as Mpris

PlasmoidItem {
    id: root

    Mpris.Mpris2Model { id: mpris }
    readonly property var player: mpris.currentPlayer
    readonly property bool hasPlayer: !!player
    readonly property bool playing: hasPlayer && player.playbackStatus === Mpris.PlaybackStatus.Playing
    readonly property string track: hasPlayer ? (player.track || player.identity || "") : ""
    readonly property string artist: hasPlayer ? (player.artist || "") : ""
    readonly property real lengthUs: hasPlayer ? player.length : 0
    readonly property real positionUs: hasPlayer ? player.position : 0

    // MPRIS only reports position on change; poll it once a second while playing
    Timer { interval: 1000; repeat: true; running: root.playing; triggeredOnStart: true; onTriggered: root.player.updatePosition() }

    function playPause() { if (hasPlayer) player.PlayPause() }
    function next() { if (hasPlayer && player.canGoNext) player.Next() }
    function previous() { if (hasPlayer && player.canGoPrevious) player.Previous() }
    function seekTo(fraction) {
        if (!hasPlayer || !player.canSeek || lengthUs <= 0) return
        player.Seek(Math.round(fraction * lengthUs - positionUs))
        player.updatePosition()
    }

    switchWidth: 300
    switchHeight: 150
    preferredRepresentation: Plasmoid.formFactor === PlasmaCore.Types.Planar ? fullRepresentation : compactRepresentation
    toolTipMainText: track || "Silverskin Player"
    toolTipSubText: hasPlayer ? (artist || player.identity) : "Nothing is playing"
    Plasmoid.icon: "multimedia-player"
    Plasmoid.status: hasPlayer ? PlasmaCore.Types.ActiveStatus : PlasmaCore.Types.PassiveStatus

    compactRepresentation: PlayerCompact {
        track: root.track; artist: root.artist; playing: root.playing; hasPlayer: root.hasPlayer
        vertical: Plasmoid.formFactor === PlasmaCore.Types.Vertical
        onToggleRequested: root.expanded = !root.expanded
        onPlayPauseRequested: root.playPause()
    }
    fullRepresentation: PlayerView {
        implicitWidth: 340; implicitHeight: 168
        Layout.minimumWidth: 300; Layout.minimumHeight: 150
        track: root.track; artist: root.artist; playing: root.playing; hasPlayer: root.hasPlayer
        positionUs: root.positionUs; lengthUs: root.lengthUs
        canSeek: root.hasPlayer && root.player.canSeek
        playerName: root.hasPlayer ? root.player.identity : ""
        onPreviousRequested: root.previous()
        onPlayPauseRequested: root.playPause()
        onNextRequested: root.next()
        onSeekRequested: fraction => root.seekTo(fraction)
    }
}
