import QtQuick
import "common.js" as C

// The cytometer's light paths, seen from above (the stream runs into the screen).
// Forward: past a blocker bar, through a lens, to the FSC detector.
// Side: a lens at right angles, then mirrors and filters split the light by colour, one detector per band.
Item {
    id: inst
    anchors.fill: parent
    property real t: 0
    property real glow: 1      // light leaving the cell in every direction
    property real fwd: 0       // forward path shown
    property real side: 0      // side path shown
    property real fluor: 0     // fluorescence light and detectors shown
    property real cd45: 0      // highlight the band that carries CD45's dye
    readonly property real px: 520
    readonly property real py: 660
    readonly property real sideY: 360
    readonly property var dets: [
        { x: 1180, name: "SSC", col: "#5ab4ff", fl: false },
        { x: 1380, name: "green", col: "#3fb950", fl: true },
        { x: 1580, name: "orange", col: "#f0883e", fl: true },
        { x: 1780, name: "red", col: "#f85149", fl: true }]
    readonly property real phase: (t % 2.2) / 2.2

    Canvas {
        anchors.fill: parent
        renderStrategy: Canvas.Immediate
        property real tt: inst.t
        onTtChanged: requestPaint()
        onVisibleChanged: requestPaint()
        onPaint: {
            var g = getContext("2d"), P = [inst.px, inst.py], sy = inst.sideY;
            g.reset();
            // laser
            g.strokeStyle = "rgba(90,180,255,0.95)"; g.lineWidth = 10;
            g.beginPath(); g.moveTo(80, P[1]); g.lineTo(P[0], P[1]); g.stroke();
            g.lineWidth = 6; g.globalAlpha = inst.fwd;
            g.beginPath(); g.moveTo(P[0], P[1]); g.lineTo(700, P[1]); g.stroke(); g.globalAlpha = 1;
            // light in every direction
            if (inst.glow > 0) {
                for (var a = 0; a < 24; a++) {
                    var ang = a / 24 * 6.283, r0 = 40, r1 = 40 + 110 * ((inst.phase * 1.6) % 1);
                    g.strokeStyle = "rgba(90,180,255," + 0.6 * inst.glow * (1 - (inst.phase * 1.6) % 1) + ")"; g.lineWidth = 3;
                    g.beginPath(); g.moveTo(P[0] + r0 * Math.cos(ang), P[1] + r0 * Math.sin(ang)); g.lineTo(P[0] + r1 * Math.cos(ang), P[1] + r1 * Math.sin(ang)); g.stroke();
                }
            }
            // forward path: scattered rays around the blocker bar, through the lens
            if (inst.fwd > 0) {
                g.globalAlpha = inst.fwd; g.strokeStyle = "rgba(90,180,255,0.7)"; g.lineWidth = 3;
                for (var k = -2; k <= 2; k++) if (k !== 0) {
                    g.beginPath(); g.moveTo(P[0] + 30, P[1]); g.lineTo(780, P[1] + k * 34); g.lineTo(870, P[1] + k * 12); g.stroke();
                }
                g.fillStyle = "#9aa7b8"; g.fillRect(700, P[1] - 24, 12, 48);
                g.strokeStyle = "#9aa7b8"; g.lineWidth = 3; g.beginPath(); g.ellipse(768, P[1] - 80, 24, 160); g.stroke();
                g.globalAlpha = 1;
            }
            // side path: lens, fold mirror, then a mirror and filter per colour band
            if (inst.side > 0) {
                g.globalAlpha = inst.side;
                g.strokeStyle = "#9aa7b8"; g.lineWidth = 3; g.beginPath(); g.ellipse(P[0] - 80, 500, 160, 24); g.stroke();
                g.strokeStyle = "rgba(180,200,230,0.55)"; g.lineWidth = 8;
                g.beginPath(); g.moveTo(P[0], P[1] - 30); g.lineTo(P[0], sy); g.lineTo(1820, sy); g.stroke();
                g.strokeStyle = "#9aa7b8"; g.lineWidth = 6; g.beginPath(); g.moveTo(P[0] - 30, sy + 30); g.lineTo(P[0] + 30, sy - 30); g.stroke();
                for (var d = 0; d < inst.dets.length; d++) {
                    var det = inst.dets[d], on = det.fl ? inst.fluor : 1;
                    g.globalAlpha = inst.side * (0.3 + 0.7 * on);
                    g.strokeStyle = "#9aa7b8"; g.lineWidth = 6; g.beginPath(); g.moveTo(det.x - 30, sy - 30); g.lineTo(det.x + 30, sy + 30); g.stroke();
                    g.strokeStyle = det.col; g.lineWidth = 5; g.beginPath(); g.moveTo(det.x, sy); g.lineTo(det.x, 470); g.stroke();
                    g.fillStyle = det.col; g.fillRect(det.x - 40, 452, 80, 12);
                }
                g.globalAlpha = 1;
            }
            // light travelling: scatter (laser colour) and, with fluorescence, the dyes' colours
            function along(u, path) {
                var tot = 0, i, seg = [];
                for (i = 1; i < path.length; i++) { var l = Math.hypot(path[i][0] - path[i - 1][0], path[i][1] - path[i - 1][1]); seg.push(l); tot += l; }
                var want = u * tot;
                for (i = 0; i < seg.length; i++) {
                    if (want <= seg[i]) { var f = want / seg[i]; return [C.lerp(path[i][0], path[i + 1][0], f), C.lerp(path[i][1], path[i + 1][1], f)]; }
                    want -= seg[i];
                }
                return path[path.length - 1];
            }
            for (var n = 0; n < 3; n++) {
                var u = (inst.phase + n / 3) % 1;
                if (inst.fwd > 0) {
                    var q = along(u, [[P[0] + 30, P[1]], [780, P[1] - 34], [870, P[1] - 12]]);
                    g.fillStyle = "#5ab4ff"; g.globalAlpha = inst.fwd; g.beginPath(); g.arc(q[0], q[1], 8, 0, 6.283); g.fill();
                }
                if (inst.side > 0) {
                    for (var e = 0; e < inst.dets.length; e++) {
                        var de = inst.dets[e];
                        if (de.fl && inst.fluor <= 0) continue;
                        var s = along(u, [[P[0], P[1] - 30], [P[0], sy], [de.x, sy], [de.x, 470]]);
                        g.fillStyle = de.col; g.globalAlpha = inst.side * (de.fl ? inst.fluor : 1);
                        g.beginPath(); g.arc(s[0] + (e - 1.5) * 3, s[1] + (e - 1.5) * 3, 7, 0, 6.283); g.fill();
                    }
                }
                g.globalAlpha = 1;
            }
        }
    }
    // the flow cell, seen from above, with our cell in it
    Rectangle { x: inst.px - 46; y: inst.py - 46; width: 92; height: 92; radius: 10; color: "#12304a"; border.color: "#2f5f8a"; border.width: 2 }
    Rectangle { x: inst.px - 18; y: inst.py - 18; width: 36; height: 36; radius: 18; color: Pal.green; border.color: "white"; border.width: 4 }
    Text { x: inst.px - 90; y: inst.py + 58; text: "flow cell, seen from above"; color: Pal.sub; font { family: Pal.font; pixelSize: 22 } }
    Text { x: 90; y: inst.py - 50; text: "laser"; color: Pal.cyan; font { family: Pal.font; pixelSize: 26 } }
    // forward detector
    Item {
        opacity: inst.fwd
        Rectangle { x: 870; y: inst.py - 70; width: 150; height: 140; radius: 14; color: Pal.panel; border.color: "#5ab4ff"; border.width: 3
            Text { anchors.centerIn: parent; text: "FSC\ndetector"; horizontalAlignment: Text.AlignHCenter; color: Pal.text; font { family: Pal.font; pixelSize: 26; weight: Font.DemiBold } } }
        Text { x: 610; y: inst.py - 64; text: "blocker bar"; color: Pal.sub; font { family: Pal.font; pixelSize: 22 } }
        Text { x: 746; y: inst.py + 96; text: "lens"; color: Pal.sub; font { family: Pal.font; pixelSize: 22 } }
    }
    // side detectors
    Item {
        opacity: inst.side
        Text { x: inst.px + 100; y: 486; text: "lens, at right angles"; color: Pal.sub; font { family: Pal.font; pixelSize: 22 } }
        Text { x: 720; y: inst.sideY - 56; text: inst.fluor > 0.5 ? "mirrors and filters sort the light by colour" : "side light"; color: Pal.sub; font { family: Pal.font; pixelSize: 24 } }
        Repeater {
            model: inst.dets.length
            Rectangle {
                required property int index
                readonly property var d: inst.dets[index]
                readonly property real on: d.fl ? inst.fluor : 1
                readonly property bool hot: index === 2 && inst.cd45 > 0
                x: d.x - 75; y: 470; width: 150; height: 120; radius: 14
                color: hot ? Qt.rgba(0.94, 0.53, 0.24, 0.25 * inst.cd45) : Pal.panel
                border.color: d.col; border.width: hot ? 3 + 4 * inst.cd45 : 3
                opacity: 0.3 + 0.7 * on
                Text { anchors.centerIn: parent; text: d.name + "\ndetector"; horizontalAlignment: Text.AlignHCenter; color: Pal.text; font { family: Pal.font; pixelSize: 24; weight: Font.DemiBold } }
            }
        }
        Text {
            x: 1310; y: 606; opacity: 1 - inst.fluor
            text: "more detectors, for colour (later)"; color: Pal.sub; font { family: Pal.font; pixelSize: 24 }
        }
    }
}
