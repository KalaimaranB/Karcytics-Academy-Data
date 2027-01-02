import QtQuick
import "common.js" as C

// A full-screen card at the start of each chapter.
Item {
    id: cards
    property real t: 0
    property var chapters: []
    property real hold: 2.4
    anchors.fill: parent
    Repeater {
        model: cards.chapters.length
        Rectangle {
            required property int index
            readonly property var ch: cards.chapters[index]
            readonly property real k: C.window(cards.t, ch.start + 0.15, ch.start + cards.hold - 0.35, 0.35)
            anchors.fill: parent
            color: Pal.bg
            opacity: k
            visible: k > 0.002
            Column {
                anchors.centerIn: parent
                spacing: 18
                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: "CHAPTER " + ch.number
                    color: Pal.accent
                    font { family: Pal.font; pixelSize: 30; weight: Font.DemiBold; letterSpacing: 6 }
                }
                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: ch.title
                    color: Pal.text
                    font { family: Pal.font; pixelSize: 84; weight: Font.Bold }
                    scale: 0.96 + 0.04 * C.smooth((cards.t - ch.start) / 1.2)
                }
                Rectangle {
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: 220 * C.smooth((cards.t - ch.start - 0.3) / 0.8); height: 4; radius: 2
                    color: Pal.accent
                }
            }
        }
    }
}
