// Panel form: a black pill with a play/pause knob and the scrolling title
import QtQuick
import QtQuick.Layouts
Item {
    id: c
    property string track: ""
    property string artist: ""
    property bool playing: false
    property bool hasPlayer: false
    property bool vertical: false
    signal toggleRequested()
    signal playPauseRequested()
    Layout.preferredWidth: vertical ? parent.width : 190
    Layout.minimumWidth: vertical ? 0 : 120
    Layout.preferredHeight: vertical ? width : -1
    Rectangle {
        id: pill
        anchors.fill: parent; anchors.margins: Math.max(3, Math.round(parent.height * 0.14))
        radius: height / 2; color: "#141414"; border.color: "#000000"
        Rectangle { x: 1; y: 1; width: parent.width - 2; height: parent.height / 2 - 1; radius: height; color: "#ffffff"; opacity: 0.07 }
        Rectangle {   // play/pause disc
            id: disc
            x: 3; anchors.verticalCenter: parent.verticalCenter
            width: parent.height - 6; height: width; radius: width / 2
            gradient: Gradient { GradientStop { position: 0; color: "#ffffff" } GradientStop { position: 1; color: "#b8b8b6" } }
            Text {
                anchors.centerIn: parent; anchors.horizontalCenterOffset: c.playing ? 0 : 1
                text: c.playing ? "❙❙" : "▶"; color: "#141414"
                font.pixelSize: parent.height * 0.42; font.bold: true
            }
            MouseArea { anchors.fill: parent; onClicked: c.playPauseRequested() }
        }
        Marquee {
            visible: !c.vertical
            anchors.left: disc.right; anchors.leftMargin: 7; anchors.right: parent.right; anchors.rightMargin: 10
            anchors.verticalCenter: parent.verticalCenter
            text: c.hasPlayer ? (c.track + (c.artist ? "  •  " + c.artist : "")) : "Nothing is playing"
            color: c.hasPlayer ? "#ffffff" : "#8c8e90"
            font.family: "DejaVu Sans"; font.pixelSize: Math.max(9, Math.min(12, pill.height * 0.42)); font.bold: true
            running: c.playing
        }
        MouseArea { anchors.fill: parent; anchors.leftMargin: disc.width + 4; onClicked: c.toggleRequested() }
    }
}
