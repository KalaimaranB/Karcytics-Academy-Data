import QtQuick
import "common.js" as C

// The frame around every scene: series name, part, a draft tag and a progress bar.
Item {
    id: chrome
    property real t: 0
    property real duration: 1
    property string series: "Karcytics Academy · Before the cytometer"
    property string part: ""
    property bool draft: true
    anchors.fill: parent
    Text {
        x: 120; y: 1010
        text: chrome.series + (chrome.part ? "  ·  " + chrome.part : "")
        color: Pal.sub
        font { family: Pal.font; pixelSize: 22 }
    }
    Rectangle {
        visible: chrome.draft
        x: 1920 - 120 - width; y: 1004; width: draftText.width + 28; height: 36; radius: 18
        color: "transparent"; border.color: Pal.border
        Text {
            id: draftText
            anchors.centerIn: parent
            text: "Draft · for review"
            color: Pal.sub
            font { family: Pal.font; pixelSize: 18 }
        }
    }
    Rectangle { x: 0; y: 1076; height: 4; width: 1920; color: Pal.panel }
    Rectangle { x: 0; y: 1076; height: 4; width: 1920 * C.clamp(chrome.t / chrome.duration, 0, 1); color: Pal.accent }
}
