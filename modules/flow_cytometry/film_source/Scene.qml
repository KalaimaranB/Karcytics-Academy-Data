import QtQuick
import "common.js" as C

// One scene: shown between `from` and `to` (seconds), with a heading and an optional line under it.
Item {
    id: scene
    property real t: 0
    property real from: 0
    property real to: 0
    property string heading: ""
    property string sub: ""
    property string kicker: ""
    anchors.fill: parent
    opacity: C.window(t, from, to, 0.45)
    visible: opacity > 0.002
    Text {
        x: 120; y: 86
        text: scene.kicker
        color: Pal.accent
        font { family: Pal.font; pixelSize: 24; weight: Font.DemiBold; letterSpacing: 2 }
    }
    Text {
        x: 120; y: 122; width: 1680
        text: scene.heading
        color: Pal.text
        wrapMode: Text.WordWrap
        font { family: Pal.font; pixelSize: 56; weight: Font.Bold }
    }
    Text {
        x: 122; y: 196; width: 1600
        text: scene.sub
        color: Pal.sub
        wrapMode: Text.WordWrap
        font { family: Pal.font; pixelSize: 30 }
    }
}
