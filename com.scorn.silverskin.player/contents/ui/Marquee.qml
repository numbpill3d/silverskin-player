// Single line that scrolls when it is wider than its box, like a skin player's title display
import QtQuick
Item {
    id: m
    property alias text: t1.text
    property alias font: t1.font
    property color color: "#ffffff"
    property bool running: true
    clip: true
    implicitHeight: t1.implicitHeight
    readonly property bool overflow: t1.implicitWidth > width
    Row {
        id: row
        spacing: 40
        Text { id: t1; color: m.color; textFormat: Text.PlainText }
        Text { visible: m.overflow; text: t1.text; font: t1.font; color: m.color; textFormat: Text.PlainText }
        NumberAnimation on x {
            running: m.overflow && m.running && m.visible
            from: 0; to: -(t1.implicitWidth + row.spacing)
            duration: Math.max(4000, (t1.implicitWidth + row.spacing) * 28)
            loops: Animation.Infinite
        }
    }
    onOverflowChanged: if (!overflow) row.x = 0
    onTextChanged: row.x = 0
}
