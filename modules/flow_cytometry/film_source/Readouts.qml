import QtQuick
import "common.js" as C

// "Our cell" and its numbers so far; each row fades in in turn.
Rectangle {
    id: box
    property real t: 0
    property real shown: 1
    property var rows: []
    property int fresh: -1  // the row to highlight as just measured
    width: 360; height: 80 + rows.length * 52; radius: 14
    color: Pal.panel; border.color: Pal.border
    opacity: shown
    Text { x: 26; y: 20; text: "Our cell"; color: Pal.sub; font { family: Pal.font; pixelSize: 26 } }
    Column {
        x: 26; y: 64; spacing: 14
        Repeater {
            model: box.rows.length
            Row {
                required property int index
                spacing: 22
                Text { width: 120; text: box.rows[index][0]; color: Pal.text; font { family: Pal.font; pixelSize: 30; weight: Font.DemiBold } }
                Text { text: box.rows[index][1]; color: index === box.fresh ? Pal.green : Pal.accent; font { family: "Menlo"; pixelSize: 30 } }
            }
        }
    }
}
