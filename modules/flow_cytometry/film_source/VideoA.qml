import QtQuick
import "common.js" as C

// Karcytics Academy · Before the cytometer · Part 1: How a cytometer sees a cell.
// Placeholder draft. Every animation is a function of `t`, so it plays live or renders to MP4.
Rectangle {
    id: root
    width: 1920; height: 1080
    color: Pal.bg
    property real t: 0
    property var tl: ({ duration: 1, segments: [], chapters: [] })

    function seg(id) {
        for (var i = 0; i < tl.segments.length; i++)
            if (tl.segments[i].id === id) return tl.segments[i];
        return { start: 1e6, end: 1e6 };
    }
    function st(id) { return seg(id).start; }
    function en(id) { return seg(id).end; }
    // A point k (0..1) of the way through a line's narration.
    function at(id, k) { var s = seg(id); return s.start + k * (s.end - s.start); }
    function since(id) { return t - st(id); }

    // ── 1. Hook: a tube of cells, and one cell's journey to a dot ──────────────
    Scene {
        id: hook
        t: root.t; from: st("a01") - 0.6; to: en("a02") + 0.3
        heading: root.t < st("a02") ? "A tube holding a few million cells" : "Let's follow one cell, from the tube to a dot on a plot"
        readonly property var cells: {
            var r = C.rng(7), out = [];
            for (var i = 0; i < 90; i++)
                out.push({ x: 0.12 + r() * 0.76, y: 0.08 + r() * 0.84, s: 10 + r() * 8, p: r() * 6.28,
                           c: [Pal.green, Pal.accent, Pal.orange, Pal.purple][Math.floor(r() * 4)] });
            return out;
        }
        readonly property real ours: C.ramp(root.t, st("a02") + 0.2, 0.6)
        readonly property real path: C.ramp(root.t, at("a02", 0.45), 2.2)
        // the tube
        Rectangle { x: 560; y: 300; width: 280; height: 620; radius: 140; color: "transparent"; border.color: "#5b6b82"; border.width: 4 }
        Rectangle { x: 540; y: 290; width: 320; height: 26; radius: 8; color: "#3a475c" }
        Rectangle { x: 568; y: 470; width: 264; height: 442; radius: 132; color: Qt.rgba(0.23, 0.51, 0.96, 0.18) }
        Repeater {
            model: hook.cells.length
            Rectangle {
                required property int index
                readonly property var c: hook.cells[index]
                x: 580 + c.x * 240 + 6 * Math.sin(root.t * 0.8 + c.p) - width / 2
                y: 490 + c.y * 380 + 6 * Math.cos(root.t * 0.7 + c.p) - height / 2
                width: c.s; height: c.s; radius: c.s / 2
                color: Qt.rgba(c.c.r, c.c.g, c.c.b, 0.85)
            }
        }
        // our cell
        Rectangle {
            x: C.lerp(700, 1452, hook.path) - 15; y: C.lerp(700, 710, hook.path) - 15 - 200 * Math.sin(Math.PI * hook.path)
            width: 30; height: 30; radius: 15; color: Pal.green; border.color: "white"; border.width: 4
            opacity: hook.ours
        }
        Text { x: 640; y: 640; text: "our cell"; color: Pal.text; opacity: hook.ours * (1 - hook.path); font { family: Pal.font; pixelSize: 28; weight: Font.DemiBold } }
        // the plot it ends up on
        Item {
            opacity: C.ramp(root.t, at("a02", 0.3), 0.6)
            Rectangle { x: 1200; y: 380; width: 3; height: 480; color: Pal.border }
            Rectangle { x: 1200; y: 860; width: 520; height: 3; color: Pal.border }
            Text { x: 1380; y: 880; text: "a plot"; color: Pal.sub; font { family: Pal.font; pixelSize: 26 } }
            Text { x: 1380; y: 650; text: "one cell → one dot"; color: Pal.text; opacity: C.ramp(root.t, at("a02", 0.75), 0.5); font { family: Pal.font; pixelSize: 30 } }
        }
    }

    // ── 2. From the tube, through the probe, into the flow cell, past the laser ─
    Scene {
        id: flow
        t: root.t; from: st("a03") - 0.2; to: en("a05") + 0.3
        kicker: "FROM THE TUBE TO THE LASER"
        heading: root.t < st("a04") ? "From the tube, through the probe, into the flow cell"
                 : (root.t < st("a05") ? "Sheath fluid squeezes the cells into single file" : "Every particle that crosses the laser is an event")
        sub: root.t >= st("a04") && root.t < st("a05") ? "Hydrodynamic focusing" : ""
        readonly property real laserX: 1260
        readonly property real laserOn: C.ramp(root.t, st("a05") + 0.4, 0.8)
        readonly property real x0: 420
        readonly property var parts: {
            var r = C.rng(11), out = [];
            for (var i = 0; i < 22; i++) {
                var kind = i % 9 === 4 ? "debris" : (i % 13 === 8 ? "doublet" : "cell");
                out.push({ off: i * 90, y0: (r() - 0.5) * 220, kind: kind, c: [Pal.green, Pal.accent, Pal.orange, Pal.purple][i % 4] });
            }
            return out;
        }
        // Our cell: up the probe during a03, along the stream in a04, across the laser in a05.
        readonly property var ourPos: {
            var u = C.ramp(root.t, st("a03") + 0.6, 5.0);
            if (root.t < st("a04")) {
                if (u < 0.45) return { x: 190, y: C.lerp(860, 600, u / 0.45) };
                return { x: C.lerp(190, flow.x0 + 40, (u - 0.45) / 0.55), y: 600 };
            }
            if (root.t < st("a05")) return { x: C.lerp(flow.x0 + 40, 1000, C.ramp(root.t, st("a04"), en("a04") - st("a04"))), y: 600 };
            return { x: C.lerp(1000, 1840, C.ramp(root.t, st("a05") + 0.6, en("a05") - st("a05") + 0.5)), y: 600 };
        }
        // tube and probe
        Rectangle { x: 110; y: 690; width: 160; height: 230; radius: 70; color: "transparent"; border.color: "#5b6b82"; border.width: 3 }
        Rectangle { x: 114; y: 770; width: 152; height: 146; radius: 66; color: Qt.rgba(0.23, 0.51, 0.96, 0.18) }
        Rectangle { x: 186; y: 600; width: 8; height: 280; color: "#5b6b82" }
        Rectangle { x: 186; y: 596; width: flow.x0 - 186; height: 8; color: "#5b6b82" }
        Text { x: 160; y: 932; text: "tube"; color: Pal.sub; font { family: Pal.font; pixelSize: 24 } }
        Text { x: 210; y: 700; text: "probe"; color: Pal.sub; font { family: Pal.font; pixelSize: 24 } }
        Canvas {
            x: 0; y: 0; width: 1920; height: 1080
            renderStrategy: Canvas.Immediate
            onPaint: {
                var g = getContext("2d"), a = flow.x0;
                g.reset();
                g.fillStyle = "#12304a";
                g.beginPath();
                g.moveTo(a, 430); g.bezierCurveTo(a + 330, 430, a + 380, 560, a + 560, 560);
                g.lineTo(1840, 560); g.lineTo(1840, 640); g.lineTo(a + 560, 640);
                g.bezierCurveTo(a + 380, 640, a + 330, 770, a, 770); g.closePath(); g.fill();
                g.strokeStyle = "#2f5f8a"; g.lineWidth = 2; g.stroke();
                g.fillStyle = "#8b97a8"; g.font = "24px 'Helvetica Neue'";
                g.fillText("sheath fluid", a + 20, 416); g.fillText("flow cell", a + 620, 540);
            }
        }
        Repeater {
            model: flow.parts.length
            Item {
                required property int index
                readonly property var p: flow.parts[index]
                readonly property real px: flow.x0 + ((p.off + (root.t - flow.from) * 210) % 1980)
                readonly property real squeeze: 1 - C.smooth((px - flow.x0 - 100) / 480)
                readonly property bool lit: flow.laserOn > 0.5 && Math.abs(px - flow.laserX) < 26
                x: px; y: 600 + p.y0 * squeeze
                visible: px < 1840
                opacity: C.ramp(root.t, st("a04") - 0.5, 0.8)
                Rectangle {
                    visible: p.kind !== "debris"
                    x: -12; y: -12; width: 24; height: 24; radius: 12
                    color: p.c; border.color: lit ? "white" : Qt.lighter(p.c, 1.4); border.width: lit ? 4 : 1.5
                    scale: lit ? 1.35 : 1
                }
                Rectangle { visible: p.kind === "doublet"; x: 6; y: -10; width: 22; height: 22; radius: 11; color: p.c }
                Rectangle { visible: p.kind === "debris"; x: -6; y: -5; width: 12; height: 9; radius: 2; rotation: index * 37; color: "#6e7681" }
            }
        }
        Rectangle {
            readonly property bool lit: flow.laserOn > 0.5 && Math.abs(flow.ourPos.x - flow.laserX) < 26
            x: flow.ourPos.x - 16; y: flow.ourPos.y - 16; width: 32; height: 32; radius: 16
            color: Pal.green; border.color: "white"; border.width: lit ? 6 : 4; scale: lit ? 1.4 : 1
        }
        Text {
            x: flow.ourPos.x - 50; y: flow.ourPos.y - 64; text: "our cell"
            color: Pal.text; font { family: Pal.font; pixelSize: 26; weight: Font.DemiBold }
        }
        Rectangle {
            x: flow.laserX - 7; y: 300; width: 14; height: 500; radius: 7
            opacity: flow.laserOn
            gradient: Gradient {
                GradientStop { position: 0; color: Qt.rgba(0.23, 0.6, 1, 0) }
                GradientStop { position: 0.5; color: Qt.rgba(0.35, 0.75, 1, 0.95) }
                GradientStop { position: 1; color: Qt.rgba(0.23, 0.6, 1, 0) }
            }
        }
        Text { x: flow.laserX - 40; y: 262; opacity: flow.laserOn; text: "laser"; color: Pal.cyan; font { family: Pal.font; pixelSize: 26 } }
        Rectangle {
            x: 1460; y: 300; width: 340; height: 64; radius: 12
            color: Pal.panel; border.color: Pal.border; opacity: flow.laserOn
            Text {
                anchors.centerIn: parent
                text: "Events: " + C.fmt(Math.max(0, (root.t - st("a05") - 1) * 2.4))
                color: Pal.text; font { family: "Menlo"; pixelSize: 30 }
            }
        }
        Row {
            x: 1000; y: 860; spacing: 54
            opacity: C.ramp(root.t, at("a05", 0.6), 0.6)
            Repeater {
                model: [["one cell", "cell"], ["debris", "debris"], ["two cells stuck together", "doublet"]]
                Row {
                    required property var modelData
                    spacing: 14
                    Item {
                        width: 52; height: 30
                        Rectangle { visible: modelData[1] !== "debris"; x: 4; y: 2; width: 26; height: 26; radius: 13; color: Pal.green }
                        Rectangle { visible: modelData[1] === "doublet"; x: 22; y: 4; width: 24; height: 24; radius: 12; color: Pal.green }
                        Rectangle { visible: modelData[1] === "debris"; x: 10; y: 10; width: 14; height: 10; radius: 2; color: "#6e7681" }
                    }
                    Text { text: modelData[0]; color: Pal.text; font { family: Pal.font; pixelSize: 28 } }
                }
            }
        }
    }

    // ── 3. Where the light goes: one instrument diagram, built up ──────────────
    Scene {
        id: instA
        t: root.t; from: st("a06") - 0.2; to: en("a08") + 0.3
        kicker: "LIGHT AND DETECTORS"
        heading: root.t < st("a07") ? "The cell scatters light in every direction"
               : root.t < st("a08") ? "Light straight ahead → forward scatter (FSC)"
               : "Light to the side → a lens at right angles"
        sub: root.t < st("a07") ? "Seen from above: the stream runs into the screen" : ""
        Instrument {
            t: root.t
            glow: 1 - 0.7 * C.ramp(root.t, st("a07"), 1.0)
            fwd: C.ramp(root.t, at("a07", 0.1), 1.2)
            side: C.ramp(root.t, at("a08", 0.12), 1.2)
        }
    }

    // ── 3b. What a detector is ─────────────────────────────────────────────────
    Scene {
        id: detector
        t: root.t; from: st("a09") - 0.2; to: en("a09") + 0.3
        kicker: "LIGHT AND DETECTORS"
        heading: "What is a detector?"
        sub: "A sensor that turns light into an electrical signal"
        readonly property real more: C.ramp(root.t, at("a09", 0.6), 0.6)
        // light level over time: a dim spell, then a bright one
        function light(tt) { var u = tt - st("a09"); return 0.25 + 0.75 * C.clamp((u - 6.5) / 1.5, 0, 1) * (0.8 + 0.2 * Math.sin(u * 2.0)); }
        Canvas {
            x: 0; y: 0; width: 1920; height: 1080
            renderStrategy: Canvas.Immediate
            property real tt: root.t
            onTtChanged: requestPaint()
            onVisibleChanged: requestPaint()
            onPaint: {
                var g = getContext("2d"), L = detector.light(root.t);
                g.reset();
                // photons arriving
                var n = Math.round(4 + 14 * L);
                for (var i = 0; i < n; i++) {
                    var ph = ((root.t * 0.8 + i / n) % 1), yy = 600 + 90 * Math.sin(i * 2.3);
                    g.fillStyle = "#5ab4ff"; g.globalAlpha = 0.9;
                    g.beginPath(); g.arc(180 + ph * 420, yy, 8, 0, 6.283); g.fill();
                }
                g.globalAlpha = 1;
                // wire out
                g.strokeStyle = "#e3b341"; g.lineWidth = 5;
                g.beginPath(); g.moveTo(820, 600); g.lineTo(1000, 600); g.stroke();
                // signal trace: recent light level
                var x0 = 1020, x1 = 1760, base = 760, top = 420;
                g.strokeStyle = "#2a3344"; g.lineWidth = 2;
                g.beginPath(); g.moveTo(x0, base); g.lineTo(x1, base); g.moveTo(x0, base); g.lineTo(x0, top - 20); g.stroke();
                g.strokeStyle = "#e3b341"; g.lineWidth = 5; g.beginPath();
                for (var x = x0; x <= x1; x += 4) {
                    var back = (x1 - x) / (x1 - x0) * 4.0, v = detector.light(root.t - back);
                    var yv = base - (base - top) * v;
                    if (x === x0) g.moveTo(x, yv); else g.lineTo(x, yv);
                }
                g.stroke();
            }
        }
        Rectangle {
            x: 600; y: 520; width: 220; height: 160; radius: 16; color: Pal.panel; border.color: Pal.accent; border.width: 3
            Text { anchors.centerIn: parent; text: "detector"; color: Pal.text; font { family: Pal.font; pixelSize: 32; weight: Font.DemiBold } }
        }
        Text { x: 200; y: 450; text: "light in"; color: Pal.cyan; font { family: Pal.font; pixelSize: 30 } }
        Text { x: 1020; y: 370; text: "electrical signal out"; color: Pal.yellow; font { family: Pal.font; pixelSize: 30 } }
        Text { x: 1600; y: 780; text: "time"; color: Pal.sub; font { family: Pal.font; pixelSize: 24 } }
        Text { x: 600; y: 820; opacity: detector.more; text: "More light → bigger signal"; color: Pal.text; font { family: Pal.font; pixelSize: 40; weight: Font.DemiBold } }
    }

    // ── 4. The pulse: height, area, width ──────────────────────────────────────
    Scene {
        id: pulse
        t: root.t; from: st("a10") - 0.2; to: en("a10") + 0.3
        kicker: "LIGHT AND DETECTORS"
        heading: "As the cell passes, each detector records a pulse"
        sub: "It lasts a few microseconds. The cytometer measures its height, area and width."
        readonly property real draw: C.ramp(root.t, st("a10") + 0.3, 3.2)
        readonly property real hK: C.ramp(root.t, at("a10", 0.62), 0.5)
        readonly property real aK: C.ramp(root.t, at("a10", 0.72), 0.5)
        readonly property real wK: C.ramp(root.t, at("a10", 0.82), 0.5)
        readonly property real rK: C.ramp(root.t, at("a10", 0.66), 0.6)
        readonly property real dK: 0
        Canvas {
            x: 0; y: 0; width: 1920; height: 1080
            renderStrategy: Canvas.Immediate
            property real tt: root.t
            onTtChanged: requestPaint()
            onVisibleChanged: requestPaint()
            onPaint: {
                var g = getContext("2d"), x0 = 260, x1 = 1660, base = 860, top = 380;
                g.reset();
                g.strokeStyle = "#2a3344"; g.lineWidth = 2;
                g.beginPath(); g.moveTo(x0, base); g.lineTo(x1, base); g.moveTo(x0, base); g.lineTo(x0, top - 40); g.stroke();
                g.fillStyle = "#8b97a8"; g.font = "24px 'Helvetica Neue'";
                g.fillText("time", x1 - 60, base + 40); g.fillText("signal", x0 - 10, top - 56);
                function y(x, mu, sd, h) { return base - (base - top) * h * C.gaussCurve(x, mu, sd); }
                // area fill
                if (pulse.aK > 0) {
                    g.fillStyle = "rgba(59,130,246," + 0.35 * pulse.aK + ")";
                    g.beginPath(); g.moveTo(x0, base);
                    for (var xa = x0; xa <= x1; xa += 4) g.lineTo(xa, y(xa, 760, 90, 1));
                    g.lineTo(x1, base); g.closePath(); g.fill();
                }
                g.strokeStyle = "#3b82f6"; g.lineWidth = 5; g.beginPath();
                var xe = x0 + (x1 - x0) * pulse.draw;
                for (var xs = x0; xs <= xe; xs += 3) { if (xs === x0) g.moveTo(xs, y(xs, 760, 90, 1)); else g.lineTo(xs, y(xs, 760, 90, 1)); }
                g.stroke();
                if (pulse.dK > 0) {
                    g.setLineDash([12, 10]); g.strokeStyle = "rgba(240,136,62," + pulse.dK + ")"; g.lineWidth = 4; g.beginPath();
                    for (var xd = x0; xd <= x1; xd += 3) {
                        var v = base - (base - top) * 0.95 * Math.max(C.gaussCurve(xd, 1180, 90), C.gaussCurve(xd, 1300, 90));
                        if (xd === x0) g.moveTo(xd, v); else g.lineTo(xd, v);
                    }
                    g.stroke(); g.setLineDash([]);
                }
                if (pulse.hK > 0) {
                    g.strokeStyle = "rgba(230,237,243," + pulse.hK + ")"; g.lineWidth = 3;
                    g.beginPath(); g.moveTo(760, base); g.lineTo(760, top); g.stroke();
                }
                if (pulse.wK > 0) {
                    var half = base - (base - top) * 0.5, hw = 90 * 1.1774;
                    g.strokeStyle = "rgba(57,197,207," + pulse.wK + ")"; g.lineWidth = 4;
                    g.beginPath(); g.moveTo(760 - hw, half); g.lineTo(760 + hw, half); g.stroke();
                }
            }
        }
        Text { x: 780; y: 360; text: "height"; opacity: pulse.hK; color: Pal.text; font { family: Pal.font; pixelSize: 30; weight: Font.DemiBold } }
        Text { x: 700; y: 760; text: "area"; opacity: pulse.aK; color: Pal.accent; font { family: Pal.font; pixelSize: 30; weight: Font.DemiBold } }
        Text { x: 900; y: 590; text: "width"; opacity: pulse.wK; color: Pal.cyan; font { family: Pal.font; pixelSize: 30; weight: Font.DemiBold } }
    }

    // ── 4a. Two scatter numbers for our cell ───────────────────────────────────
    Scene {
        id: instB
        t: root.t; from: st("a11") - 0.2; to: en("a11") + 0.3
        kicker: "LIGHT AND DETECTORS"
        heading: "FSC ≈ size.  SSC ≈ internal complexity."
        readonly property real fK: C.ramp(root.t, at("a11", 0.04), 0.6)
        readonly property real sK: C.ramp(root.t, at("a11", 0.3), 0.6)
        readonly property real rK: C.ramp(root.t, at("a11", 0.78), 0.6)
        Instrument { t: root.t; glow: 0.3; fwd: 1; side: 1 }
        Text { x: 870; y: 750; opacity: instB.fK; text: "≈ size"; color: Pal.cyan; font { family: Pal.font; pixelSize: 34; weight: Font.DemiBold } }
        Text { x: 1105; y: 604; opacity: instB.sK; text: "≈ internal\n   complexity"; color: Pal.cyan; font { family: Pal.font; pixelSize: 28; weight: Font.DemiBold } }
        Readouts { x: 1440; y: 700; t: root.t; shown: instB.rK; rows: [["FSC-A", "61,500"], ["SSC-A", "18,200"]] }
    }

    // ── 4b. Our cell becomes a dot; thousands of cells make groups ─────────────
    Scene {
        id: dots
        t: root.t; from: st("a12") - 0.2; to: en("a13") + 0.3
        kicker: "LIGHT AND DETECTORS"
        heading: root.t < st("a13") ? "Two numbers → one dot" : "Thousands of cells: groups appear"
        readonly property real px0: 300
        readonly property real px1: 1260
        readonly property real pyB: 900
        readonly property real pyT: 330
        readonly property real guide: C.ramp(root.t, at("a12", 0.25), 1.4)
        readonly property real ours: C.ramp(root.t, at("a12", 0.7), 0.4)
        readonly property real many: C.ramp(root.t, st("a13") + 0.2, 5.0)
        readonly property var pops: {
            var r = C.rng(31), out = [];
            for (var i = 0; i < 3200; i++) {
                var u = r(), p;
                if (u < 0.55) p = [0.25, 0.08, 0.035, 0.022, 0];
                else if (u < 0.65) p = [0.45, 0.2, 0.05, 0.04, 1];
                else if (u < 0.85) p = [0.52, 0.5, 0.06, 0.08, 2];
                else p = [0.05, 0.035, 0.035, 0.025, 3];
                out.push({ x: p[0] + p[2] * C.gauss(r), y: p[1] + p[3] * C.gauss(r), k: p[4] });
            }
            return out;
        }
        Canvas {
            x: 0; y: 0; width: 1920; height: 1080
            renderStrategy: Canvas.Immediate
            property real tt: root.t
            onTtChanged: requestPaint()
            onVisibleChanged: requestPaint()
            onPaint: {
                var g = getContext("2d"), X0 = dots.px0, X1 = dots.px1, B = dots.pyB, T = dots.pyT;
                g.reset();
                g.strokeStyle = "#2a3344"; g.lineWidth = 3; g.beginPath(); g.moveTo(X0, T); g.lineTo(X0, B); g.lineTo(X1, B); g.stroke();
                g.fillStyle = "#8b97a8"; g.font = "26px 'Helvetica Neue'";
                g.fillText("forward scatter (FSC-A) →", X0 + 300, B + 50);
                g.save(); g.translate(X0 - 30, B - 120); g.rotate(-Math.PI / 2); g.fillText("side scatter (SSC-A) →", 0, 0); g.restore();
                var n = Math.floor(dots.pops.length * dots.many);
                g.fillStyle = "rgba(230,237,243,0.6)";
                for (var i = 0; i < n; i++) {
                    var p = dots.pops[i];
                    if (p.x < 0 || p.y < 0 || p.x > 1 || p.y > 1) continue;
                    g.fillRect(X0 + p.x * (X1 - X0), B - p.y * (B - T), 3, 3);
                }
                var ox = X0 + 0.246 * (X1 - X0), oy = B - 0.073 * (B - T);
                if (dots.guide > 0) {
                    g.setLineDash([10, 8]); g.strokeStyle = "rgba(59,130,246,0.9)"; g.lineWidth = 3;
                    g.beginPath(); g.moveTo(ox, B); g.lineTo(ox, B - (B - oy) * dots.guide); g.stroke();
                    g.beginPath(); g.moveTo(X0, oy); g.lineTo(X0 + (ox - X0) * dots.guide, oy); g.stroke(); g.setLineDash([]);
                }
            }
        }
        Rectangle {
            x: dots.px0 + 0.246 * (dots.px1 - dots.px0) - 14; y: dots.pyB - 0.073 * (dots.pyB - dots.pyT) - 14
            width: 28; height: 28; radius: 14; color: Pal.green; border.color: "white"; border.width: 4
            opacity: dots.ours; scale: 1 + 0.25 * (1 - dots.ours)
        }
        Text {
            x: dots.px0 + 0.246 * (dots.px1 - dots.px0) - 40; y: dots.pyB - 0.073 * (dots.pyB - dots.pyT) - 70
            text: "our cell"; opacity: dots.ours * (1 - dots.many); color: Pal.text; font { family: Pal.font; pixelSize: 26; weight: Font.DemiBold }
        }
        Readouts { x: 1420; y: 330; t: root.t; rows: [["FSC-A", "61,500"], ["SSC-A", "18,200"]] }
        Column {
            x: 1420; y: 560; spacing: 22
            Repeater {
                model: [["lymphocytes: small, smooth, low", 0.35], ["granular cells: high", 0.6], ["debris: in the corner", 0.82]]
                Text {
                    required property var modelData
                    text: "•  " + modelData[0]
                    opacity: C.ramp(root.t, at("a13", modelData[1]), 0.5)
                    color: Pal.text; font { family: Pal.font; pixelSize: 30 }
                }
            }
        }
    }

    // ── 5. Question: which gives more side scatter? ────────────────────────────
    Scene {
        id: q1
        t: root.t; from: st("a14") - 0.2; to: en("a15") + 0.4
        kicker: "QUESTION"
        heading: "Which gives more side scatter?"
        readonly property real ans: C.ramp(root.t, st("a15"), 0.6)
        Repeater {
            model: [{ x: 560, r: 130, g: 34, label: "large, granular" }, { x: 1300, r: 70, g: 0, label: "small, smooth" }]
            Item {
                required property var modelData
                required property int index
                x: modelData.x; y: 600
                Rectangle {
                    x: -modelData.r; y: -modelData.r; width: modelData.r * 2; height: width; radius: width / 2
                    color: "#1f6f4a"; border.width: index === 0 && q1.ans > 0 ? 6 : 3
                    border.color: index === 0 && q1.ans > 0 ? Pal.yellow : Pal.green
                    opacity: index === 1 ? 1 - 0.6 * q1.ans : 1
                    Rectangle { anchors.centerIn: parent; width: parent.width * 0.4; height: width; radius: width / 2; color: "#2c8a5c" }
                    Repeater {
                        model: modelData.g
                        Rectangle {
                            required property int index
                            readonly property real a: index * 2.39996
                            readonly property real rr: modelData.r * (0.3 + 0.58 * ((index * 0.618) % 1))
                            x: modelData.r + rr * Math.cos(a) - 6; y: modelData.r + rr * Math.sin(a) - 6
                            width: 12; height: 12; radius: 6; color: Pal.yellow
                        }
                    }
                }
                Text {
                    anchors.horizontalCenter: parent.horizontalCenter; y: modelData.r + 34
                    text: modelData.label; color: Pal.text; font { family: Pal.font; pixelSize: 32 }
                }
            }
        }
        Text {
            x: 400; y: 860; opacity: q1.ans
            text: "✓  The granular one: its granules scatter light to the side"
            color: Pal.yellow; font { family: Pal.font; pixelSize: 34; weight: Font.DemiBold }
        }
    }

    // ── 6. Fluorochromes: excitation and emission ──────────────────────────────
    Scene {
        id: fluor
        t: root.t; from: st("a16") - 0.2; to: en("a17") + 0.3
        kicker: "COLOUR: FLUORESCENCE"
        heading: root.t < st("a17") ? "Antibodies carry fluorescent dyes to markers" : "Excitation, then emission at a longer wavelength"
        readonly property real bind: C.ramp(root.t, at("a16", 0.45), 1.4)
        readonly property real spec: C.ramp(root.t, st("a17") + 0.2, 0.7)
        readonly property real emis: C.ramp(root.t, at("a17", 0.5), 0.9)
        Item {
            anchors.fill: parent
            opacity: 1 - fluor.spec
            // The cell surface and its markers.
            Rectangle { x: 200; y: 820; width: 1520; height: 220; radius: 40; color: "#173b2c"; border.color: Pal.green; border.width: 3 }
            Repeater {
                model: 4
                Item {
                    required property int index
                    readonly property real mx: 420 + index * 300
                    Rectangle { x: mx - 6; y: 740; width: 12; height: 84; radius: 6; color: Pal.purple }
                    Rectangle { x: mx - 20; y: 724; width: 40; height: 26; radius: 10; color: Pal.purple }
                    // The antibody: a Y that drops onto the marker, its dye at the tail.
                    Item {
                        x: mx; y: C.lerp(360, 596, C.smooth(fluor.bind * 1.4 - index * 0.1))
                        Rectangle { x: -5; y: 30; width: 10; height: 90; color: Pal.text; radius: 4 }
                        Rectangle { x: -5; y: 0; width: 10; height: 56; color: Pal.text; radius: 4; rotation: -32; transformOrigin: Item.Bottom }
                        Rectangle { x: -5; y: 0; width: 10; height: 56; color: Pal.text; radius: 4; rotation: 32; transformOrigin: Item.Bottom }
                        Rectangle {
                            x: -16; y: -30; width: 32; height: 32; radius: 16; color: Pal.green
                            border.color: "#b6f3c4"; border.width: 3
                            scale: 1 + 0.12 * Math.sin(root.t * 4 + index)
                        }
                    }
                }
            }
            Text { x: 1400; y: 560; text: "antibody\n+ fluorochrome"; color: Pal.text; opacity: fluor.bind; font { family: Pal.font; pixelSize: 28 } }
            Text { x: 1400; y: 740; text: "marker (e.g. CD45)"; color: Pal.purple; opacity: fluor.bind; font { family: Pal.font; pixelSize: 28 } }
        }
        Canvas {
            id: specCanvas
            x: 0; y: 0; width: 1920; height: 1080
            renderStrategy: Canvas.Immediate
            opacity: fluor.spec
            property real tt: root.t
            onTtChanged: requestPaint()
            onVisibleChanged: requestPaint()
            onPaint: {
                var g = getContext("2d"), x0 = 220, x1 = 1700, base = 860, top = 380;
                function X(nm) { return x0 + (nm - 400) / 350 * (x1 - x0); }
                g.reset();
                for (var nm = 400; nm < 750; nm += 2) { g.fillStyle = C.nmColor(nm, 0.9); g.fillRect(X(nm), base + 12, X(nm + 2) - X(nm) + 1, 16); }
                g.fillStyle = "#8b97a8"; g.font = "24px 'Helvetica Neue'";
                for (var tk = 400; tk <= 750; tk += 50) g.fillText(tk + " nm", X(tk) - 30, base + 64);
                g.lineWidth = 5; g.setLineDash([14, 10]); g.strokeStyle = "rgba(230,237,243,0.85)"; g.beginPath();
                for (var a = 400; a <= 750; a += 2) { var ya = base - (base - top) * C.spectrum(a, 490, 30, 22); if (a === 400) g.moveTo(X(a), ya); else g.lineTo(X(a), ya); }
                g.stroke(); g.setLineDash([]);
                if (fluor.emis > 0) {
                    g.strokeStyle = "rgba(63,185,80," + fluor.emis + ")"; g.beginPath();
                    for (var e = 400; e <= 750; e += 2) { var ye = base - (base - top) * C.spectrum(e, 520, 16, 38); if (e === 400) g.moveTo(X(e), ye); else g.lineTo(X(e), ye); }
                    g.stroke();
                }
                g.strokeStyle = "rgba(57,197,207,0.95)"; g.lineWidth = 6;
                g.beginPath(); g.moveTo(X(488), base); g.lineTo(X(488), top - 60); g.stroke();
                g.fillStyle = "#39c5cf"; g.fillText("laser", X(488) - 26, top - 72);
            }
        }
        Text { x: 330; y: 470; opacity: fluor.spec; text: "excitation"; color: Pal.text; font { family: Pal.font; pixelSize: 30 } }
        Text { x: 900; y: 470; opacity: fluor.emis; text: "emission  →  longer wavelength"; color: Pal.green; font { family: Pal.font; pixelSize: 30 } }
    }

    // ── 6b. The side path again: mirrors and filters sort colour bands ─────────
    Scene {
        id: instC
        t: root.t; from: st("a18") - 0.2; to: en("a19") + 0.3
        kicker: "COLOUR: FLUORESCENCE"
        heading: root.t < st("a19") ? "Mirrors and filters sort the side light by colour"
                                    : "A detector measures a colour band, not a marker"
        sub: root.t < st("a19") ? "Each colour band goes to its own detector" : ""
        readonly property real cK: C.ramp(root.t, at("a19", 0.5), 0.8)
        readonly property real rK: C.ramp(root.t, at("a19", 0.8), 0.6)
        Instrument {
            t: root.t; glow: 0.3; fwd: 0.35; side: 1
            fluor: C.ramp(root.t, at("a18", 0.3), 1.2)
            cd45: instC.cK
        }
        Text { x: 1390; y: 606; width: 380; opacity: instC.cK; wrapMode: Text.WordWrap; horizontalAlignment: Text.AlignHCenter
               text: "We put a dye that glows in this band on the CD45 antibody"; color: Pal.orange; font { family: Pal.font; pixelSize: 26; weight: Font.DemiBold } }
        Text { x: 120; y: 960; opacity: 1 - instC.cK; text: "Real instruments often have several lasers and many more detectors."; color: Pal.sub; font { family: Pal.font; pixelSize: 24 } }
        Readouts { x: 1440; y: 760; t: root.t; shown: instC.rK; fresh: 2; rows: [["FSC-A", "61,500"], ["SSC-A", "18,200"], ["CD45", "3,870"]] }
    }

    // ── 6c. Our cell's CD45 value: leukocytes stand out ────────────────────────
    Scene {
        id: cd45
        t: root.t; from: st("a20") - 0.2; to: en("a20") + 0.3
        kicker: "COLOUR: FLUORESCENCE"
        heading: root.t < at("a20", 0.45) ? "One more number: CD45 brightness" : "CD45 against side scatter: leukocytes stand out"
        readonly property real px0: 300
        readonly property real px1: 1260
        readonly property real pyB: 900
        readonly property real pyT: 330
        readonly property real num: C.ramp(root.t, at("a20", 0.12), 0.5)
        readonly property real ours: C.ramp(root.t, at("a20", 0.4), 0.5)
        readonly property real many: C.ramp(root.t, at("a20", 0.5), 3.5)
        readonly property real lab: C.ramp(root.t, at("a20", 0.78), 0.6)
        readonly property var pops: {
            var r = C.rng(41), out = [];
            for (var i = 0; i < 3000; i++) {
                var u = r(), p;
                if (u < 0.5) p = [0.66, 0.08, 0.04, 0.025];
                else if (u < 0.58) p = [0.7, 0.2, 0.04, 0.04];
                else if (u < 0.75) p = [0.6, 0.5, 0.04, 0.08];
                else p = [0.18, 0.06, 0.07, 0.05];
                out.push({ x: p[0] + p[2] * C.gauss(r), y: p[1] + p[3] * C.gauss(r), pos: u < 0.75 });
            }
            return out;
        }
        Canvas {
            x: 0; y: 0; width: 1920; height: 1080
            renderStrategy: Canvas.Immediate
            property real tt: root.t
            onTtChanged: requestPaint()
            onVisibleChanged: requestPaint()
            onPaint: {
                var g = getContext("2d"), X0 = cd45.px0, X1 = cd45.px1, B = cd45.pyB, T = cd45.pyT;
                g.reset();
                g.strokeStyle = "#2a3344"; g.lineWidth = 3; g.beginPath(); g.moveTo(X0, T); g.lineTo(X0, B); g.lineTo(X1, B); g.stroke();
                g.fillStyle = "#8b97a8"; g.font = "26px 'Helvetica Neue'";
                g.fillText("CD45 brightness (log-like) →", X0 + 280, B + 50);
                g.save(); g.translate(X0 - 30, B - 120); g.rotate(-Math.PI / 2); g.fillText("side scatter (SSC-A) →", 0, 0); g.restore();
                var n = Math.floor(cd45.pops.length * cd45.many);
                for (var i = 0; i < n; i++) {
                    var p = cd45.pops[i];
                    if (p.x < 0 || p.y < 0 || p.x > 1 || p.y > 1) continue;
                    g.fillStyle = cd45.lab > 0.5 && p.pos ? "rgba(59,130,246,0.75)" : "rgba(230,237,243,0.55)";
                    g.fillRect(X0 + p.x * (X1 - X0), B - p.y * (B - T), 3, 3);
                }
            }
        }
        Rectangle {
            x: cd45.px0 + 0.65 * (cd45.px1 - cd45.px0) - 14; y: cd45.pyB - 0.073 * (cd45.pyB - cd45.pyT) - 14
            width: 28; height: 28; radius: 14; color: Pal.green; border.color: "white"; border.width: 4
            opacity: cd45.ours
        }
        Text {
            x: cd45.px0 + 0.65 * (cd45.px1 - cd45.px0) - 40; y: cd45.pyB - 0.073 * (cd45.pyB - cd45.pyT) - 70
            text: "our cell"; opacity: cd45.ours * (1 - cd45.many); color: Pal.text; font { family: Pal.font; pixelSize: 26; weight: Font.DemiBold }
        }
        Text { x: cd45.px0 + 0.5 * (cd45.px1 - cd45.px0); y: cd45.pyT - 10; opacity: cd45.lab; text: "leukocytes (CD45+)"; color: Pal.accent; font { family: Pal.font; pixelSize: 30; weight: Font.DemiBold } }
        Text { x: cd45.px0 + 40; y: cd45.pyB - 0.35 * (cd45.pyB - cd45.pyT); opacity: cd45.lab; text: "CD45− events"; color: Pal.sub; font { family: Pal.font; pixelSize: 28 } }
        Readouts {
            x: 1420; y: 330; t: root.t; fresh: 2
            rows: [["FSC-A", "61,500"], ["SSC-A", "18,200"], ["CD45", cd45.num > 0.5 ? "3,870" : "…"]]
        }
    }

    // ── 7. Filters, detectors and spillover ────────────────────────────────────
    Scene {
        id: spill
        t: root.t; from: st("a21") - 0.2; to: en("a21") + 0.3
        kicker: "COLOUR: FLUORESCENCE"
        heading: "Broad spectra overlap: spillover"
        readonly property real dyeB: C.ramp(root.t, st("a21") + 0.2, 0.6)
        readonly property real over: C.ramp(root.t, at("a21", 0.5), 0.8)
        Canvas {
            x: 0; y: 0; width: 1920; height: 1080
            renderStrategy: Canvas.Immediate
            property real tt: root.t
            onTtChanged: requestPaint()
            onVisibleChanged: requestPaint()
            onPaint: {
                var g = getContext("2d"), x0 = 220, x1 = 1700, base = 860, top = 380;
                function X(nm) { return x0 + (nm - 450) / 300 * (x1 - x0); }
                function A(nm) { return C.spectrum(nm, 520, 14, 40); }
                function B(nm) { return C.spectrum(nm, 585, 16, 42); }
                g.reset();
                var wins = [[510, 545, "detector A"], [570, 610, "detector B"]];
                for (var w = 0; w < 2; w++) {
                    g.fillStyle = "rgba(139,151,168,0.13)"; g.fillRect(X(wins[w][0]), top - 40, X(wins[w][1]) - X(wins[w][0]), base - top + 40);
                    g.strokeStyle = "rgba(139,151,168,0.5)"; g.lineWidth = 2; g.strokeRect(X(wins[w][0]), top - 40, X(wins[w][1]) - X(wins[w][0]), base - top + 40);
                    g.fillStyle = "#e6edf3"; g.font = "26px 'Helvetica Neue'"; g.fillText(wins[w][2], X(wins[w][0]) + 6, top - 56);
                }
                if (spill.over > 0) {
                    g.fillStyle = "rgba(248,81,73," + 0.55 * spill.over + ")"; g.beginPath(); g.moveTo(X(570), base);
                    for (var o = 570; o <= 610; o += 1) g.lineTo(X(o), base - (base - top) * A(o));
                    g.lineTo(X(610), base); g.closePath(); g.fill();
                }
                g.lineWidth = 5;
                g.strokeStyle = "#3fb950"; g.beginPath();
                for (var a = 450; a <= 750; a += 2) { var ya = base - (base - top) * A(a); if (a === 450) g.moveTo(X(a), ya); else g.lineTo(X(a), ya); }
                g.stroke();
                if (spill.dyeB > 0) {
                    g.strokeStyle = "rgba(240,136,62," + spill.dyeB + ")"; g.beginPath();
                    for (var b = 450; b <= 750; b += 2) { var yb = base - (base - top) * B(b); if (b === 450) g.moveTo(X(b), yb); else g.lineTo(X(b), yb); }
                    g.stroke();
                }
                g.strokeStyle = "#2a3344"; g.lineWidth = 2; g.beginPath(); g.moveTo(x0, base); g.lineTo(x1, base); g.stroke();
                g.fillStyle = "#8b97a8"; g.font = "24px 'Helvetica Neue'"; g.fillText("wavelength", x1 - 130, base + 40);
            }
        }
        Text { x: 440; y: 470; text: "dye A"; color: Pal.green; font { family: Pal.font; pixelSize: 30; weight: Font.DemiBold } }
        Text { x: 1100; y: 450; text: "dye B"; color: Pal.orange; opacity: spill.dyeB; font { family: Pal.font; pixelSize: 30; weight: Font.DemiBold } }
        Text {
            x: 1260; y: 640; opacity: spill.over
            text: "dye A's tail\nreaches detector B"; color: Pal.red; font { family: Pal.font; pixelSize: 28; weight: Font.DemiBold }
        }
    }

    // ── 8. Question: what does detector B report? ──────────────────────────────
    Scene {
        id: q2
        t: root.t; from: st("a22") - 0.2; to: en("a23") + 0.4
        kicker: "QUESTION"
        heading: "A cell carries only dye A. What does detector B report?"
        readonly property real ans: C.ramp(root.t, st("a23") + 0.2, 0.8)
        Rectangle {
            x: 330; y: 470; width: 260; height: 260; radius: 130; color: "#1f6f4a"; border.color: Pal.green; border.width: 3
            Repeater {
                model: 6
                Rectangle {
                    required property int index
                    x: 130 + 100 * Math.cos(index * 1.047) - 16; y: 130 + 100 * Math.sin(index * 1.047) - 16
                    width: 32; height: 32; radius: 16; color: Pal.green; border.color: "#b6f3c4"; border.width: 3
                }
            }
        }
        Text { x: 350; y: 760; text: "dye A only"; color: Pal.text; font { family: Pal.font; pixelSize: 30 } }
        Repeater {
            model: [["detector A", 0.9, Pal.green], ["detector B", 0.22, Pal.orange]]
            Item {
                required property var modelData
                required property int index
                x: 900 + index * 360; y: 380
                Rectangle { x: 0; y: 0; width: 140; height: 400; radius: 12; color: Pal.panel; border.color: Pal.border }
                Rectangle {
                    x: 10; width: 120; radius: 8; color: modelData[2]
                    height: 380 * modelData[1] * (index === 0 ? 1 : q2.ans)
                    y: 390 - height
                }
                Text {
                    visible: index === 1; anchors.horizontalCenter: parent.horizontalCenter; y: 160
                    text: "?"; opacity: 1 - q2.ans; color: Pal.text; font { family: Pal.font; pixelSize: 90; weight: Font.Bold }
                }
                Text { anchors.horizontalCenter: parent.horizontalCenter; y: 420; text: modelData[0]; color: Pal.text; font { family: Pal.font; pixelSize: 28 } }
            }
        }
        Text {
            x: 900; y: 880; opacity: q2.ans
            text: "Some signal, from dye A's spillover.\nCourse 1 shows how compensation corrects it."
            color: Pal.yellow; font { family: Pal.font; pixelSize: 32; weight: Font.DemiBold }
        }
    }

    // ── 9. The data table ──────────────────────────────────────────────────────
    Scene {
        id: table
        t: root.t; from: st("a24") - 0.2; to: en("a24") + 0.3
        kicker: "NUMBERS, AXES, AND VALUES BELOW ZERO"
        heading: "One row of numbers per event"
        sub: "Thousands of rows make an FCS file"
        readonly property var cols: ["FSC-A", "SSC-A", "CD45", "CD3", "CD4", "CD8", "B220", "Viability"]
        readonly property var rows: {
            var r = C.rng(5), out = [];
            for (var i = 0; i < 60; i++) {
                var row = [];
                for (var c = 0; c < 8; c++) row.push(Math.round(Math.exp(4 + r() * 6) - 30 * r()));
                out.push(row);
            }
            return out;
        }
        Rectangle {
            x: 160; y: 300; width: 1600; height: 640; radius: 14; color: Pal.panel; border.color: Pal.border; clip: true
            Row {
                x: 30; y: 22; spacing: 0
                Repeater {
                    model: table.cols
                    Text { required property var modelData; width: 192; text: modelData; color: Pal.accent; font { family: Pal.font; pixelSize: 28; weight: Font.DemiBold } }
                }
            }
            Item {
                x: 30; y: 80; width: 1540; height: 540; clip: true
                Column {
                    y: -C.clamp(root.t - st("a24") - 1, 0, 100) * 46
                    Repeater {
                        model: table.rows.length
                        Row {
                            required property int index
                            opacity: C.ramp(root.t, st("a24") + index * 0.12, 0.3)
                            Repeater {
                                model: 8
                                Text {
                                    required property int index
                                    width: 192; height: 46
                                    text: C.fmt(table.rows[parent.index !== undefined ? parent.index : 0][index])
                                    color: Pal.text; font { family: "Menlo"; pixelSize: 26 }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    // ── 10 + 11. Axes: the display is not the data; values below zero ─────────
    Scene {
        id: axes
        t: root.t; from: st("a25") - 0.2; to: en("a27") + 0.3
        kicker: "NUMBERS, AXES, AND VALUES BELOW ZERO"
        heading: root.t < st("a26") ? "Fluorescence spans many decades" : (root.t < st("a27") ? "The display is not the data" : "Values below zero are normal")
        sub: root.t < st("a26") ? "So plots use a log-like axis: each step is ten times the last" : (root.t < st("a27") ? "Change the axis and the picture changes. The numbers don't." : "Cells with no dye scatter around zero: noise around nothing, not an error")
        readonly property var samples: {
            var r = C.rng(3), out = [];
            for (var i = 0; i < 4000; i++) out.push(i < 2200 ? 60 * C.gauss(r) : Math.exp(7.6 + 0.55 * C.gauss(r)));
            return out;
        }
        // 0 = linear, 1 = log-like (arcsinh) display.
        readonly property real mode: root.t < st("a25") + 3 ? 0 : (root.t < st("a26") ? C.ramp(root.t, st("a25") + 3, 1.6)
                                    : (root.t < st("a27") ? 0.5 + 0.5 * Math.cos((root.t - st("a26")) * 1.15) : 1))
        readonly property real zoomZero: C.ramp(root.t, st("a27") + 0.2, 1.2)
        function disp(v) {
            var lin = (v + 1000) / 41000;
            var lg = (C.asinhScale(v, 150) + 3) / (C.asinhScale(40000, 150) + 3);
            var zr = (C.asinhScale(v, 150) + 3) / (C.asinhScale(3000, 150) + 3);
            return C.lerp(C.lerp(lin, lg, axes.mode), zr, axes.zoomZero);
        }
        Canvas {
            x: 0; y: 0; width: 1920; height: 1080
            renderStrategy: Canvas.Immediate
            property real tt: root.t
            onTtChanged: requestPaint()
            onVisibleChanged: requestPaint()
            onPaint: {
                var g = getContext("2d"), x0 = 220, x1 = 1460, base = 880, top = 380, bins = 140, h = [];
                g.reset();
                for (var b = 0; b < bins; b++) h.push(0);
                for (var i = 0; i < axes.samples.length; i++) {
                    var k = Math.floor(axes.disp(axes.samples[i]) * bins);
                    if (k >= 0 && k < bins) h[k]++;
                }
                var m = 1; for (var j = 0; j < bins; j++) m = Math.max(m, h[j]);
                var zeroX = x0 + axes.disp(0) * (x1 - x0);
                for (var q = 0; q < bins; q++) {
                    var bx = x0 + q / bins * (x1 - x0), bh = (base - top) * h[q] / m;
                    g.fillStyle = (axes.zoomZero > 0.5 && bx < zeroX) ? "rgba(240,136,62,0.85)" : "rgba(59,130,246,0.85)";
                    g.fillRect(bx, base - bh, (x1 - x0) / bins - 1, bh);
                }
                g.strokeStyle = "#2a3344"; g.lineWidth = 2; g.beginPath(); g.moveTo(x0, base); g.lineTo(x1, base); g.stroke();
                g.fillStyle = "#8b97a8"; g.font = "22px 'Helvetica Neue'";
                var ticks = [0, -1000, 1000, 10000, 40000, -100, 100], placed = [];
                for (var tk = 0; tk < ticks.length; tk++) {
                    var tx = x0 + axes.disp(ticks[tk]) * (x1 - x0);
                    if (tx < x0 - 5 || tx > x1 + 5) continue;
                    var crowded = false;
                    for (var pi = 0; pi < placed.length; pi++) if (Math.abs(placed[pi] - tx) < 70) crowded = true;
                    if (crowded) continue;
                    placed.push(tx);
                    g.fillRect(tx, base, 2, 12);
                    var lbl = ticks[tk] === 0 ? "0" : (Math.abs(ticks[tk]) >= 1000 ? (ticks[tk] / 1000) + "k" : "" + ticks[tk]);
                    g.fillText(lbl, tx - 14, base + 40);
                }
                if (axes.zoomZero > 0) {
                    g.strokeStyle = "rgba(230,237,243," + axes.zoomZero + ")"; g.lineWidth = 3; g.setLineDash([10, 8]);
                    g.beginPath(); g.moveTo(zeroX, top - 20); g.lineTo(zeroX, base); g.stroke(); g.setLineDash([]);
                }
            }
        }
        Text {
            x: 230; y: 930
            text: axes.zoomZero > 0.5 ? "arcsinh axis, zoomed around zero" : (axes.mode < 0.5 ? "linear axis" : "log-like (arcsinh) axis")
            color: Pal.sub; font { family: Pal.font; pixelSize: 26 }
        }
        Rectangle {
            x: 1530; y: 420; width: 300; height: 220; radius: 14; color: Pal.panel; border.color: Pal.border
            opacity: C.ramp(root.t, st("a26"), 0.6) * (1 - axes.zoomZero)
            Column {
                anchors.fill: parent; anchors.margins: 26; spacing: 12
                Text { text: "The numbers"; color: Pal.sub; font { family: Pal.font; pixelSize: 24 } }
                Text { text: "Events  4,000"; color: Pal.text; font { family: "Menlo"; pixelSize: 26 } }
                Text { text: "Median  1,190"; color: Pal.text; font { family: "Menlo"; pixelSize: 26 } }
                Text { text: "unchanged"; color: Pal.green; font { family: Pal.font; pixelSize: 26; weight: Font.DemiBold } }
            }
        }
        Column {
            x: 1530; y: 420; spacing: 18; opacity: axes.zoomZero
            Repeater {
                model: ["background subtracted", "spillover subtracted", "→ no-dye cells sit around 0"]
                Text { required property var modelData; text: modelData; color: Pal.text; font { family: Pal.font; pixelSize: 28 } }
            }
        }
    }

    // ── 12. Summary: the journey ───────────────────────────────────────────────
    Scene {
        id: outro
        t: root.t; from: st("a28") - 0.2; to: root.tl.duration + 1
        kicker: "SUMMARY"
        heading: "The journey of one cell"
        readonly property var steps: [["a tube", 0.08], ["a stream", 0.2], ["a pulse of light", 0.33], ["a number", 0.48], ["a dot on a plot", 0.62]]
        Row {
            x: 120; y: 460; spacing: 18
            Repeater {
                model: outro.steps.length
                Row {
                    required property int index
                    spacing: 18
                    opacity: C.ramp(root.t, at("a28", outro.steps[index][1]), 0.5)
                    Rectangle {
                        width: 270; height: 110; radius: 16; color: Pal.panel; border.color: index === 4 ? Pal.green : Pal.border; border.width: 2
                        Text { anchors.centerIn: parent; text: outro.steps[index][0]; color: Pal.text; font { family: Pal.font; pixelSize: 32; weight: Font.DemiBold } }
                    }
                    Text { visible: index < 4; anchors.verticalCenter: parent.verticalCenter; text: "→"; color: Pal.sub; font { family: Pal.font; pixelSize: 44 } }
                }
            }
        }
        Text {
            x: 120; y: 760; opacity: C.ramp(root.t, at("a28", 0.8), 0.6)
            text: "Next: Part 2 · From numbers to biology  →"
            color: Pal.accent; font { family: Pal.font; pixelSize: 36; weight: Font.DemiBold }
        }
    }

    ChapterCards { t: root.t; chapters: root.tl.chapters }
    Chrome { t: root.t; duration: root.tl.duration; part: "Part 1 · How a cytometer sees a cell" }
}
