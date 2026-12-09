// The full player: a tiny white skin window with a black display. Pure visuals, driven by properties.
import QtQuick

Item {
    id: v
    property string track: ""
    property string artist: ""
    property string playerName: ""
    property bool playing: false
    property bool hasPlayer: false
    property bool canSeek: false
    property real positionUs: 0
    property real lengthUs: 0
    signal previousRequested()
    signal playPauseRequested()
    signal nextRequested()
    signal seekRequested(real fraction)

    readonly property string sans: "DejaVu Sans"
    readonly property string mono: "DejaVu Sans Mono"
    function clock(us) {
        var s = Math.max(0, Math.floor(us / 1e6)), m = Math.floor(s / 60)
        return m + ":" + ("0" + (s % 60)).slice(-2)
    }
    readonly property real fraction: lengthUs > 0 ? Math.min(1, Math.max(0, positionUs / lengthUs)) : 0

    // the skin window
    Rectangle {
        id: win
        anchors.fill: parent; anchors.margins: 2
        radius: 6; border.color: "#5c5e60"; border.width: 1
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#ffffff" }
            GradientStop { position: 1.0; color: "#e6e6e4" }
        }
        // brushed silver title strip
        Rectangle {
            id: strip
            x: 1; y: 1; width: parent.width - 2; height: 18; radius: 5
            gradient: Gradient {
                GradientStop { position: 0.0; color: "#f8f8f6" }
                GradientStop { position: 0.5; color: "#d6d6d4" }
                GradientStop { position: 1.0; color: "#b8b8b6" }
            }
            Rectangle { x: 0; y: parent.height - 5; width: parent.width; height: 5; color: "#b8b8b6" }
            Rectangle { x: 0; y: parent.height - 1; width: parent.width; height: 1; color: "#5c5e60" }
            Rectangle {   // black title stub
                x: 7; anchors.verticalCenter: parent.verticalCenter
                width: label.implicitWidth + 14; height: 11; radius: 5.5; color: "#141414"
                Text { id: label; anchors.centerIn: parent; text: "PLAYER"; color: "#ffffff"; font.family: v.sans; font.pixelSize: 8; font.bold: true; font.letterSpacing: 1.2 }
            }
            Row {
                anchors.right: parent.right; anchors.rightMargin: 7; anchors.verticalCenter: parent.verticalCenter; spacing: 4
                Repeater { model: 2; Rectangle { width: 9; height: 9; radius: 4.5; color: "#ffffff"; border.color: "#5c5e60" } }
            }
        }
        // black display
        Rectangle {
            id: display
            x: 9; y: strip.height + 8; width: parent.width - 18; height: 62; radius: 3
            border.color: "#000000"
            gradient: Gradient {
                GradientStop { position: 0.0; color: "#3a3a3c" }
                GradientStop { position: 0.16; color: "#161618" }
                GradientStop { position: 1.0; color: "#050505" }
            }
            Text {   // elapsed time, the big readout
                id: time
                x: 9; y: 6
                text: v.hasPlayer ? v.clock(v.positionUs) : "-:--"
                color: "#ffffff"; font.family: v.mono; font.pixelSize: 22; font.bold: true
            }
            Text {
                anchors.left: time.right; anchors.leftMargin: 5; anchors.baseline: time.baseline
                text: v.lengthUs > 0 ? "/ " + v.clock(v.lengthUs) : ""
                color: "#8c8e90"; font.family: v.mono; font.pixelSize: 10
            }
            Text {   // play state
                anchors.right: parent.right; anchors.rightMargin: 9; y: 8
                text: !v.hasPlayer ? "IDLE" : (v.playing ? "▶ PLAY" : "❙❙ PAUSE")
                color: v.playing ? "#a4b0ff" : "#8c8e90"; font.family: v.sans; font.pixelSize: 8; font.bold: true; font.letterSpacing: 1
            }
            Row {   // level bars (decorative: they bounce while something plays)
                id: bars
                anchors.right: parent.right; anchors.rightMargin: 9; y: 22; height: 14; spacing: 2
                Repeater {
                    model: 9
                    Rectangle {
                        required property int index
                        width: 3; anchors.bottom: parent.bottom; color: "#ffffff"; opacity: 0.85
                        property real level: 0.15
                        height: Math.max(1, level * bars.height)
                        Behavior on height { NumberAnimation { duration: 140 } }
                        Timer {
                            interval: 150 + (index * 37) % 90; repeat: true; running: v.playing && v.visible
                            onTriggered: parent.level = 0.15 + Math.random() * 0.85
                            onRunningChanged: if (!running) parent.level = 0.15
                        }
                    }
                }
            }
            Marquee {
                x: 9; y: 36; width: parent.width - 18
                text: v.hasPlayer ? (v.track || v.playerName) : "Nothing is playing"
                color: "#ffffff"; font.family: v.sans; font.pixelSize: 11; font.bold: true
                running: v.playing
            }
            Text {
                x: 9; y: 50; width: parent.width - 18; elide: Text.ElideRight
                text: v.artist; color: "#b4b6b8"; font.family: v.sans; font.pixelSize: 9
            }
        }
        // seek bar: hairline groove, black lit part, round white knob
        Item {
            id: seek
            x: 12; y: display.y + display.height + 9; width: parent.width - 24; height: 12
            opacity: v.canSeek ? 1 : 0.5
            Rectangle { anchors.verticalCenter: parent.verticalCenter; width: parent.width; height: 3; radius: 1.5; color: "#b4b6b8"; border.color: "#9a9c9e" }
            Rectangle { anchors.verticalCenter: parent.verticalCenter; width: v.fraction * parent.width; height: 3; radius: 1.5; color: "#141414" }
            Rectangle {
                x: v.fraction * (parent.width - width); anchors.verticalCenter: parent.verticalCenter
                width: 12; height: 12; radius: 6; border.color: "#5c5e60"
                gradient: Gradient { GradientStop { position: 0; color: "#ffffff" } GradientStop { position: 1; color: "#d4d4d2" } }
            }
            MouseArea { anchors.fill: parent; enabled: v.canSeek; onClicked: mouse => v.seekRequested(mouse.x / width) }
        }
        // transport
        Row {
            anchors.horizontalCenter: parent.horizontalCenter
            y: seek.y + seek.height + 6; spacing: 10
            SkinKnob { glyph: "prev"; anchors.verticalCenter: parent.verticalCenter; onClicked: v.previousRequested() }
            SkinKnob { glyph: v.playing ? "pause" : "play"; big: true; onClicked: v.playPauseRequested() }
            SkinKnob { glyph: "next"; anchors.verticalCenter: parent.verticalCenter; onClicked: v.nextRequested() }
        }
    }
}
