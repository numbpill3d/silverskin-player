// Round glossy skin button. glyph: "prev" | "play" | "pause" | "next"
import QtQuick
Item {
    id: k
    property string glyph: "play"
    property bool big: false
    signal clicked()
    width: big ? 34 : 26; height: width
    Rectangle {   // drop shadow
        anchors.centerIn: parent; anchors.verticalCenterOffset: 1.5
        width: parent.width; height: width; radius: width / 2; color: "#000000"; opacity: 0.18
    }
    Rectangle {
        id: body
        anchors.fill: parent; radius: width / 2
        border.color: "#141414"; border.width: 1
        gradient: Gradient {
            GradientStop { position: 0.0; color: ma.pressed ? "#c4c6c8" : "#ffffff" }
            GradientStop { position: 0.55; color: ma.pressed ? "#d4d4d2" : (ma.containsMouse ? "#eef0ff" : "#e8e8e6") }
            GradientStop { position: 1.0; color: ma.pressed ? "#e6e6e4" : "#a8a8a6" }
        }
    }
    Rectangle {   // gloss
        x: parent.width * 0.22; y: parent.height * 0.1
        width: parent.width * 0.56; height: parent.height * 0.32; radius: height / 2
        color: "#ffffff"; opacity: ma.pressed ? 0.2 : 0.7
    }
    Canvas {
        id: g
        anchors.fill: parent
        property string glyph: k.glyph
        onGlyphChanged: requestPaint()
        onPaint: {
            var c = getContext("2d"); c.reset(); c.fillStyle = "#141414"
            var w = width, h = height, cx = w / 2, cy = h / 2, s = w * 0.17
            function tri(x, dir) { c.beginPath(); c.moveTo(x, cy - s); c.lineTo(x + dir * s * 1.5, cy); c.lineTo(x, cy + s); c.closePath(); c.fill() }
            if (glyph === "play") tri(cx - s * 0.6, 1)
            else if (glyph === "pause") { c.fillRect(cx - s * 0.95, cy - s, s * 0.6, s * 2); c.fillRect(cx + s * 0.35, cy - s, s * 0.6, s * 2) }
            else if (glyph === "next") { tri(cx - s * 1.4, 1); tri(cx + 0.1 - s * 0.1, 1); c.fillRect(cx + s * 1.3, cy - s, s * 0.35, s * 2) }
            else if (glyph === "prev") { tri(cx + s * 1.4, -1); tri(cx + s * 0.1, -1); c.fillRect(cx - s * 1.65, cy - s, s * 0.35, s * 2) }
        }
    }
    MouseArea { id: ma; anchors.fill: parent; hoverEnabled: true; onClicked: k.clicked(); cursorShape: Qt.PointingHandCursor }
}
