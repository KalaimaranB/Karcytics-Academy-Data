import QtQuick
import "common.js" as C

// Karcytics Academy · Before the cytometer · Part 2: From numbers to biology.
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
    function at(id, k) { var s = seg(id); return s.start + k * (s.end - s.start); }

    // Shared data: two populations for the dot plot (CD3 vs CD19-like axes, arbitrary units 0..1).
    readonly property var dots: {
        var r = C.rng(21), out = [];
        for (var i = 0; i < 900; i++) {
            var k = i % 3;
            var cx = k === 0 ? 0.25 : (k === 1 ? 0.72 : 0.3), cy = k === 0 ? 0.3 : (k === 1 ? 0.35 : 0.75);
            out.push({ x: cx + 0.07 * C.gauss(r), y: cy + 0.07 * C.gauss(r), k: k });
        }
        return out;
    }

    // ── 1. Recap ───────────────────────────────────────────────────────────────
    Scene {
        id: recap
        t: root.t; from: st("b01") - 0.6; to: en("b01") + 0.2
        heading: "Each cell became a row of numbers"
        sub: "Now let's read them"
        Column {
            x: 160; y: 340; spacing: 10
            Repeater {
                model: 8
                Row {
                    required property int index
                    spacing: 0
                    opacity: C.ramp(root.t, st("b01") + index * 0.18, 0.3)
                    Repeater {
                        model: 8
                        Text {
                            required property int index
                            width: 200
                            text: C.fmt(Math.abs(Math.sin((parent.index + 1) * 12.9898 + (index + 1) * 78.233) * 43758) % 20000)
                            color: index === 0 ? Pal.accent : Pal.text; font { family: "Menlo"; pixelSize: 30 }
                        }
                    }
                }
            }
        }
    }

    // ── 2. Histogram and dot plot ──────────────────────────────────────────────
    Scene {
        id: plots
        t: root.t; from: st("b02") - 0.2; to: en("b02") + 0.3
        kicker: "PLOTS AND GATES"
        heading: "A histogram shows one measurement. A dot plot shows two."
        readonly property real dp: C.ramp(root.t, at("b02", 0.45), 0.7)
        Canvas {
            x: 0; y: 0; width: 1920; height: 1080
            renderStrategy: Canvas.Immediate
            property real tt: root.t
            onTtChanged: requestPaint()
            onVisibleChanged: requestPaint()
            onPaint: {
                var g = getContext("2d");
                g.reset();
                // histogram (left)
                var x0 = 160, x1 = 860, base = 880, top = 380, bins = 60, h = [];
                for (var b = 0; b < bins; b++) h.push(0);
                for (var i = 0; i < root.dots.length; i++) { var k = Math.floor(root.dots[i].x * bins); if (k >= 0 && k < bins) h[k]++; }
                var m = 1; for (var j = 0; j < bins; j++) m = Math.max(m, h[j]);
                var grow = C.ramp(root.t, plots.from + 0.4, 1.0);
                g.fillStyle = "rgba(59,130,246,0.9)";
                for (var q = 0; q < bins; q++) { var bh = (base - top) * h[q] / m * grow; g.fillRect(x0 + q / bins * (x1 - x0), base - bh, (x1 - x0) / bins - 2, bh); }
                g.strokeStyle = "#2a3344"; g.lineWidth = 2; g.beginPath(); g.moveTo(x0, base); g.lineTo(x1, base); g.moveTo(x0, base); g.lineTo(x0, top); g.stroke();
                g.fillStyle = "#8b97a8"; g.font = "24px 'Helvetica Neue'";
                g.fillText("brightness of marker 1", x0 + 220, base + 44); g.fillText("number of cells", x0, top - 16);
                // dot plot (right)
                if (plots.dp > 0) {
                    var X0 = 1060, X1 = 1760, B = 880, T = 380;
                    for (var d = 0; d < root.dots.length; d++) {
                        var p = root.dots[d];
                        g.fillStyle = "rgba(230,237,243," + 0.75 * plots.dp + ")";
                        g.fillRect(X0 + p.x * (X1 - X0), B - p.y * (B - T), 4, 4);
                    }
                    g.strokeStyle = "rgba(42,51,68," + plots.dp + ")"; g.beginPath(); g.moveTo(X0, B); g.lineTo(X1, B); g.moveTo(X0, B); g.lineTo(X0, T); g.stroke();
                    g.fillStyle = "rgba(139,151,168," + plots.dp + ")";
                    g.fillText("marker 1", X0 + 300, B + 44); g.fillText("marker 2", X0, T - 16);
                }
            }
        }
        Text { x: 160; y: 300; text: "Histogram"; color: Pal.text; font { family: Pal.font; pixelSize: 32; weight: Font.DemiBold } }
        Text { x: 1060; y: 300; text: "Dot plot · one dot per cell"; color: Pal.text; opacity: plots.dp; font { family: Pal.font; pixelSize: 32; weight: Font.DemiBold } }
    }

    // ── 3. Gates form a chain ──────────────────────────────────────────────────
    Scene {
        id: gates
        t: root.t; from: st("b03") - 0.2; to: en("b03") + 0.3
        kicker: "PLOTS AND GATES"
        heading: "A gate selects cells. Gates form a chain."
        sub: "Each gate's parent is the gate before it"
        readonly property var chain: ["All events", "Cells", "Live", "Leukocytes", "T cells", "…"]
        readonly property real gk: C.ramp(root.t, at("b03", 0.05), 1.2)
        Canvas {
            x: 0; y: 0; width: 1920; height: 1080
            renderStrategy: Canvas.Immediate
            property real tt: root.t
            onTtChanged: requestPaint()
            onVisibleChanged: requestPaint()
            onPaint: {
                var g = getContext("2d"), X0 = 160, X1 = 760, B = 860, T = 340;
                g.reset();
                for (var d = 0; d < root.dots.length; d++) {
                    var p = root.dots[d], inG = p.k === 0;
                    g.fillStyle = inG && gates.gk > 0.5 ? "rgba(63,185,80,0.95)" : "rgba(230,237,243,0.55)";
                    g.fillRect(X0 + p.x * (X1 - X0), B - p.y * (B - T), 4, 4);
                }
                // the gate polygon, drawn progressively
                var pts = [[0.08, 0.12], [0.44, 0.1], [0.46, 0.5], [0.12, 0.52]];
                g.strokeStyle = "#3fb950"; g.lineWidth = 4; g.beginPath();
                var n = Math.floor(gates.gk * 4.999);
                for (var i = 0; i <= n; i++) {
                    var a = pts[i % 4];
                    if (i === 0) g.moveTo(X0 + a[0] * (X1 - X0), B - a[1] * (B - T)); else g.lineTo(X0 + a[0] * (X1 - X0), B - a[1] * (B - T));
                }
                g.stroke();
            }
        }
        Text { x: 260; y: 590; text: "gate"; color: Pal.green; opacity: gates.gk; font { family: Pal.font; pixelSize: 28; weight: Font.DemiBold } }
        Column {
            x: 980; y: 330; spacing: 14
            Repeater {
                model: gates.chain.length
                Row {
                    required property int index
                    spacing: 16
                    opacity: C.ramp(root.t, at("b03", 0.18 + index * 0.11), 0.4)
                    Rectangle {
                        width: 420; height: 70; radius: 12; color: Pal.panel; border.color: index === 4 ? Pal.green : Pal.border
                        x: index * 36
                        Text { anchors.centerIn: parent; text: gates.chain[index]; color: Pal.text; font { family: Pal.font; pixelSize: 30 } }
                    }
                    Text {
                        anchors.verticalCenter: parent.verticalCenter
                        visible: index > 0 && index < 5
                        text: "parent: " + gates.chain[Math.max(0, index - 1)]
                        color: Pal.sub; font { family: Pal.font; pixelSize: 24 }
                    }
                }
            }
        }
    }

    // ── 4. Percent of parent vs percent of total ───────────────────────────────
    Scene {
        id: parent_
        t: root.t; from: st("b04") - 0.2; to: en("b05") + 0.3
        kicker: "THE NUMBERS WE REPORT"
        heading: root.t < st("b05") ? "“40% CD4+” … of what?" : "% of parent vs % of total"
        readonly property real bars: C.ramp(root.t, st("b05") + 0.4, 0.8)
        readonly property real tcell: C.ramp(root.t, at("b05", 0.3), 0.7)
        readonly property real cd4: C.ramp(root.t, at("b05", 0.55), 0.7)
        Text {
            anchors.horizontalCenter: parent.horizontalCenter; y: 430
            opacity: 1 - parent_.bars
            text: "40% CD4+"; color: Pal.text; font { family: Pal.font; pixelSize: 140; weight: Font.Bold }
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter; y: 640
            opacity: C.ramp(root.t, at("b04", 0.6), 0.5) * (1 - parent_.bars)
            text: "of what?"; color: Pal.orange; font { family: Pal.font; pixelSize: 70; weight: Font.DemiBold }
        }
        Item {
            anchors.fill: parent; opacity: parent_.bars
            Text { x: 160; y: 360; text: "All events"; color: Pal.text; font { family: Pal.font; pixelSize: 30 } }
            Rectangle { x: 160; y: 410; width: 1600; height: 70; radius: 10; color: Pal.panel2; border.color: Pal.border }
            Rectangle { x: 160; y: 410; width: 1600 * 0.25 * parent_.tcell; height: 70; radius: 10; color: Qt.rgba(0.23, 0.51, 0.96, 0.6) }
            Text { x: 160; y: 500; opacity: parent_.tcell; text: "T cells: 25% of all events"; color: Pal.accent; font { family: Pal.font; pixelSize: 28 } }
            Text { x: 160; y: 600; opacity: parent_.cd4; text: "T cells (the parent)"; color: Pal.text; font { family: Pal.font; pixelSize: 30 } }
            Rectangle { x: 160; y: 650; width: 1600; height: 70; radius: 10; color: Qt.rgba(0.23, 0.51, 0.96, 0.25); border.color: Pal.accent; opacity: parent_.cd4 }
            Rectangle { x: 160; y: 650; width: 1600 * 0.4 * parent_.cd4; height: 70; radius: 10; color: Pal.green }
            Text {
                x: 160; y: 750; opacity: parent_.cd4
                text: "CD4+:  40% of T cells  =  10% of all events"
                color: Pal.green; font { family: Pal.font; pixelSize: 36; weight: Font.DemiBold }
            }
            Text {
                x: 160; y: 830; opacity: C.ramp(root.t, at("b05", 0.85), 0.5)
                text: "Both are true. Always say which parent."
                color: Pal.yellow; font { family: Pal.font; pixelSize: 32 }
            }
        }
    }

    // ── 5. Median vs mean ──────────────────────────────────────────────────────
    Scene {
        id: skew
        t: root.t; from: st("b06") - 0.2; to: en("b06") + 0.3
        kicker: "THE NUMBERS WE REPORT"
        heading: "Skewed data: the median is the honest centre"
        readonly property real tail: C.ramp(root.t, at("b06", 0.4), 2.0)
        readonly property var base_: {
            var r = C.rng(9), out = [];
            for (var i = 0; i < 3000; i++) out.push(Math.exp(6 + 0.35 * C.gauss(r)));
            return out;
        }
        readonly property var bright: {
            var r = C.rng(10), out = [];
            for (var i = 0; i < 260; i++) out.push(1400 + 2400 * r());
            return out;
        }
        function stats() {
            var n = Math.round(skew.bright.length * skew.tail), all = skew.base_.concat(skew.bright.slice(0, n));
            var sum = 0; for (var i = 0; i < all.length; i++) sum += all[i];
            var s = all.slice().sort(function (a, b) { return a - b; });
            return { mean: sum / all.length, median: s[Math.floor(s.length / 2)], all: all };
        }
        Canvas {
            x: 0; y: 0; width: 1920; height: 1080
            renderStrategy: Canvas.Immediate
            property real tt: root.t
            onTtChanged: requestPaint()
            onVisibleChanged: requestPaint()
            onPaint: {
                var g = getContext("2d"), x0 = 160, x1 = 1500, base = 860, top = 380, bins = 120, h = [], vmax = 4000;
                g.reset();
                var s = skew.stats();
                for (var b = 0; b < bins; b++) h.push(0);
                for (var i = 0; i < s.all.length; i++) { var k = Math.floor(s.all[i] / vmax * bins); if (k >= 0 && k < bins) h[k]++; }
                var m = 1; for (var j = 0; j < bins; j++) m = Math.max(m, h[j]);
                g.fillStyle = "rgba(59,130,246,0.85)";
                for (var q = 0; q < bins; q++) { var bh = Math.max(h[q] > 0 ? 3 : 0, (base - top) * h[q] / m); g.fillRect(x0 + q / bins * (x1 - x0), base - bh, (x1 - x0) / bins - 1, bh); }
                g.strokeStyle = "#2a3344"; g.lineWidth = 2; g.beginPath(); g.moveTo(x0, base); g.lineTo(x1, base); g.stroke();
                var mx = x0 + s.median / vmax * (x1 - x0), ax = x0 + s.mean / vmax * (x1 - x0);
                g.lineWidth = 4; g.strokeStyle = "#3fb950"; g.beginPath(); g.moveTo(mx, top - 30); g.lineTo(mx, base); g.stroke();
                g.strokeStyle = "#f0883e"; g.beginPath(); g.moveTo(ax, top - 30); g.lineTo(ax, base); g.stroke();
                g.font = "28px 'Helvetica Neue'";
                g.fillStyle = "#3fb950"; g.fillText("median " + C.fmt(s.median), mx - 200, top - 44);
                g.fillStyle = "#f0883e"; g.fillText("mean " + C.fmt(s.mean), ax + 12, top - 44);
                g.fillStyle = "#8b97a8"; g.font = "24px 'Helvetica Neue'"; g.fillText("brightness (linear axis)", x1 - 260, base + 44);
            }
        }
        Text {
            x: 1080; y: 560; opacity: skew.tail
            text: "a few very bright cells\npull the mean up"; color: Pal.orange; font { family: Pal.font; pixelSize: 30 }
        }
    }

    // ── 6. CV ──────────────────────────────────────────────────────────────────
    Scene {
        id: cv
        t: root.t; from: st("b07") - 0.2; to: en("b07") + 0.3
        kicker: "THE NUMBERS WE REPORT"
        heading: "CV measures spread"
        sub: "CV = standard deviation ÷ mean"
        readonly property real wide: C.ramp(root.t, at("b07", 0.55), 0.7)
        Canvas {
            x: 0; y: 0; width: 1920; height: 1080
            renderStrategy: Canvas.Immediate
            property real tt: root.t
            onTtChanged: requestPaint()
            onVisibleChanged: requestPaint()
            onPaint: {
                var g = getContext("2d");
                g.reset();
                function curve(y0, sd, col, a) {
                    g.strokeStyle = col; g.globalAlpha = a; g.lineWidth = 5; g.fillStyle = col;
                    g.beginPath(); g.moveTo(260, y0);
                    for (var x = 260; x <= 1400; x += 4) g.lineTo(x, y0 - 200 * C.gaussCurve(x, 830, sd));
                    g.lineTo(1400, y0); g.closePath(); g.globalAlpha = a * 0.25; g.fill(); g.globalAlpha = a; g.stroke(); g.globalAlpha = 1;
                    g.strokeStyle = "#2a3344"; g.lineWidth = 2; g.beginPath(); g.moveTo(260, y0); g.lineTo(1400, y0); g.stroke();
                }
                curve(600, 55, "#3fb950", 1);
                curve(900, 240, "#f0883e", cv.wide);
            }
        }
        Text { x: 1460; y: 470; text: "CV 8%\ntight"; color: Pal.green; font { family: Pal.font; pixelSize: 40; weight: Font.DemiBold } }
        Text { x: 1460; y: 770; text: "CV 35%\nthe cells vary a lot"; opacity: cv.wide; color: Pal.orange; font { family: Pal.font; pixelSize: 40; weight: Font.DemiBold } }
    }

    // ── 7. Question: 20% B cells ───────────────────────────────────────────────
    Scene {
        id: q3
        t: root.t; from: st("b08") - 0.2; to: en("b09") + 0.4
        kicker: "QUESTION"
        heading: "Your report says “20% B cells”. What must you add?"
        readonly property real ans: C.ramp(root.t, st("b09") + 0.2, 0.7)
        Text {
            x: 160; y: 420; text: "20% B cells"
            color: Pal.text; font { family: Pal.font; pixelSize: 110; weight: Font.Bold }
        }
        Text {
            x: 820; y: 455; opacity: q3.ans; text: "of live leukocytes"
            color: Pal.green; font { family: Pal.font; pixelSize: 64; weight: Font.DemiBold }
        }
        Row {
            x: 160; y: 680; spacing: 18; opacity: C.ramp(root.t, at("b09", 0.55), 0.6)
            Repeater {
                model: ["Cells", "Live", "Leukocytes", "B cells"]
                Row {
                    required property var modelData
                    required property int index
                    spacing: 18
                    Rectangle {
                        width: 280; height: 70; radius: 12; color: Pal.panel; border.color: index === 3 ? Pal.green : Pal.border
                        Text { anchors.centerIn: parent; text: modelData; color: Pal.text; font { family: Pal.font; pixelSize: 30 } }
                    }
                    Text { visible: index < 3; anchors.verticalCenter: parent.verticalCenter; text: "→"; color: Pal.sub; font { family: Pal.font; pixelSize: 40 } }
                }
            }
        }
    }

    // ── 8. The cell types ──────────────────────────────────────────────────────
    Scene {
        id: tree
        t: root.t; from: st("b10") - 0.2; to: en("b12") + 0.3
        kicker: "THE BIOLOGY OF THE SAMPLE"
        heading: "Immune cells, by their markers"
        readonly property real lv1: C.ramp(root.t, st("b11") + 0.2, 0.6)
        readonly property real lv2: C.ramp(root.t, st("b12") + 0.6, 0.6)
        component Node: Rectangle {
            property string title
            property string marker
            property color tint
            width: 400; height: 130; radius: 18; color: Pal.panel; border.color: tint; border.width: 3
            Column {
                anchors.centerIn: parent; spacing: 6
                Text { anchors.horizontalCenter: parent.horizontalCenter; text: title; color: Pal.text; font { family: Pal.font; pixelSize: 34; weight: Font.DemiBold } }
                Text { anchors.horizontalCenter: parent.horizontalCenter; text: marker; color: tint; font { family: Pal.font; pixelSize: 28 } }
            }
        }
        Canvas {
            x: 0; y: 0; width: 1920; height: 1080
            renderStrategy: Canvas.Immediate
            property real tt: root.t
            onTtChanged: requestPaint()
            onVisibleChanged: requestPaint()
            onPaint: {
                var g = getContext("2d");
                g.reset(); g.lineWidth = 3;
                g.strokeStyle = "rgba(139,151,168," + tree.lv1 + ")";
                g.beginPath(); g.moveTo(960, 450); g.lineTo(560, 560); g.moveTo(960, 450); g.lineTo(1360, 560); g.stroke();
                g.strokeStyle = "rgba(139,151,168," + tree.lv2 + ")";
                g.beginPath(); g.moveTo(560, 690); g.lineTo(330, 800); g.moveTo(560, 690); g.lineTo(790, 800); g.stroke();
            }
        }
        Node { x: 760; y: 320; title: "Leukocytes"; marker: "CD45+"; tint: Pal.accent; opacity: C.ramp(root.t, at("b10", 0.5), 0.6) }
        Node { x: 360; y: 560; title: "T cells"; marker: "CD3+"; tint: Pal.purple; opacity: tree.lv1 }
        Node { x: 1160; y: 560; title: "B cells"; marker: "B220+ (mouse)"; tint: Pal.green; opacity: tree.lv1 }
        Node { x: 130; y: 800; title: "Helper T"; marker: "CD4+"; tint: Pal.cyan; opacity: tree.lv2 }
        Node { x: 590; y: 800; title: "Cytotoxic T"; marker: "CD8+"; tint: Pal.orange; opacity: C.ramp(root.t, at("b12", 0.7), 0.6) }
    }

    // ── 9. Where they come from ────────────────────────────────────────────────
    Scene {
        id: organs
        t: root.t; from: st("b13") - 0.2; to: en("b14") + 0.3
        kicker: "THE BIOLOGY OF THE SAMPLE"
        heading: root.t < st("b14") ? "T cells develop in the thymus" : "B cells develop in the bone marrow; the spleen holds mature cells"
        readonly property var places: [{ name: "Bone marrow", x: 360 }, { name: "Thymus", x: 960 }, { name: "Spleen", x: 1560 }]
        readonly property real dp: C.ramp(root.t, at("b13", 0.4), 0.8)
        readonly property real split: C.ramp(root.t, at("b13", 0.75), 1.2)
        readonly property real bflow: C.ramp(root.t, st("b14") + 0.3, 2.5)
        Repeater {
            model: organs.places.length
            Item {
                required property int index
                readonly property var pl: organs.places[index]
                x: pl.x; y: 620
                Rectangle {
                    x: -220; y: -170; width: 440; height: 340; radius: 160
                    color: Pal.panel; border.color: Pal.border; border.width: 2
                }
                Text { anchors.horizontalCenter: parent.horizontalCenter; y: 190; text: pl.name; color: Pal.text; font { family: Pal.font; pixelSize: 36; weight: Font.DemiBold } }
            }
        }
        // A double-positive cell in the thymus, then single-positive cells moving on to the spleen.
        Rectangle {
            x: 960 - 45; y: 620 - 45; width: 90; height: 90; radius: 45; color: "transparent"
            opacity: organs.dp * (1 - organs.split)
            border.width: 12; border.color: Pal.cyan
            Rectangle { anchors.centerIn: parent; width: 54; height: 54; radius: 27; color: "transparent"; border.width: 10; border.color: Pal.orange }
        }
        Text { x: 960 - 150; y: 470; opacity: organs.dp * (1 - organs.split); text: "CD4+ CD8+"; color: Pal.text; font { family: Pal.font; pixelSize: 30 } }
        Repeater {
            model: 6
            Rectangle {
                required property int index
                readonly property real go: C.clamp(organs.split * 1.3 - index * 0.06, 0, 1)
                x: C.lerp(960, 1480 + (index % 3) * 70, go) - 26; y: C.lerp(620, 520 + Math.floor(index / 3) * 80, go) - 26
                width: 52; height: 52; radius: 26; opacity: organs.split
                color: index % 2 === 0 ? Pal.cyan : Pal.orange
            }
        }
        Repeater {
            model: 6
            Rectangle {
                required property int index
                readonly property real go: C.clamp(organs.bflow * 1.3 - index * 0.06, 0, 1)
                // B cells arc over the thymus from the marrow to the spleen.
                x: C.lerp(360, 1480 + (index % 3) * 70, go) - 24
                y: C.lerp(620, 680 + Math.floor(index / 3) * 70, go) - 24 - 260 * Math.sin(Math.PI * go)
                width: 48; height: 48; radius: 24; color: Pal.green; opacity: C.ramp(root.t, st("b14"), 0.4)
            }
        }
        Row {
            x: 160; y: 900; spacing: 40; opacity: C.ramp(root.t, st("b14"), 0.5)
            Repeater {
                model: [["CD4 T", Pal.cyan], ["CD8 T", Pal.orange], ["B cell", Pal.green]]
                Row {
                    required property var modelData
                    spacing: 10
                    Rectangle { width: 26; height: 26; radius: 13; color: modelData[1] }
                    Text { text: modelData[0]; color: Pal.text; font { family: Pal.font; pixelSize: 26 } }
                }
            }
        }
    }

    // ── 10. Viability dye ──────────────────────────────────────────────────────
    Scene {
        id: viab
        t: root.t; from: st("b15") - 0.2; to: en("b15") + 0.3
        kicker: "THE BIOLOGY OF THE SAMPLE"
        heading: "A viability dye marks dead cells"
        sub: "Their membranes leak, so the dye gets in. Live cells keep it out."
        Repeater {
            model: [{ x: 600, dead: false, label: "live: dye stays out" }, { x: 1300, dead: true, label: "dead: dye gets in" }]
            Item {
                id: vc
                required property var modelData
                x: modelData.x; y: 620
                Canvas {
                    x: -200; y: -200; width: 400; height: 400
                    renderStrategy: Canvas.Immediate
                    property real tt: root.t
                    onTtChanged: requestPaint()
                    onVisibleChanged: requestPaint()
                    onPaint: {
                        var g = getContext("2d");
                        g.reset(); g.lineWidth = 8; g.strokeStyle = vc.modelData.dead ? "#8b97a8" : "#3fb950";
                        if (vc.modelData.dead) g.setLineDash([26, 18]);
                        g.beginPath(); g.arc(200, 200, 130, 0, Math.PI * 2); g.stroke(); g.setLineDash([]);
                        var r = C.rng(vc.modelData.dead ? 2 : 1);
                        for (var i = 0; i < 26; i++) {
                            var a = r() * 6.283, ph = r() * 6.283, inside = vc.modelData.dead && i < 16;
                            var rad = inside ? 20 + 90 * r() : 150 + 30 * Math.abs(Math.sin(root.t * 1.5 + ph));
                            g.fillStyle = inside ? "rgba(248,81,73,0.95)" : "rgba(248,81,73,0.6)";
                            g.beginPath(); g.arc(200 + rad * Math.cos(a + root.t * 0.2), 200 + rad * Math.sin(a + root.t * 0.2), 9, 0, 6.283); g.fill();
                        }
                    }
                }
                Text { anchors.horizontalCenter: parent.horizontalCenter; y: 220; text: modelData.label; color: Pal.text; font { family: Pal.font; pixelSize: 32 } }
            }
        }
    }

    // ── 11. The mystery ────────────────────────────────────────────────────────
    Scene {
        id: mystery
        t: root.t; from: st("b16") - 0.2; to: root.tl.duration + 1
        kicker: "THE MYSTERY"
        heading: "Three unlabelled samples: thymus, bone marrow, spleen"
        sub: "Which one would be full of CD4+ CD8+ cells?"
        Repeater {
            model: ["Sample A", "Sample B", "Sample C"]
            Item {
                required property var modelData
                required property int index
                x: 560 + index * 400; y: 380
                opacity: C.ramp(root.t, at("b16", 0.35) + index * 0.3, 0.5)
                Rectangle { x: -50; y: 0; width: 100; height: 300; radius: 18; color: Pal.panel2; border.color: Pal.border; border.width: 3 }
                Rectangle { x: -42; y: 150; width: 84; height: 142; radius: 14; color: Qt.rgba(0.23, 0.51, 0.96, 0.35) }
                Text { anchors.horizontalCenter: parent.horizontalCenter; y: 60; text: "?"; color: Pal.text; font { family: Pal.font; pixelSize: 80; weight: Font.Bold } }
                Text { anchors.horizontalCenter: parent.horizontalCenter; y: 320; text: modelData; color: Pal.text; font { family: Pal.font; pixelSize: 30 } }
            }
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter; y: 830
            opacity: C.ramp(root.t, st("b17"), 0.6)
            text: "Hold on to your answer. Find out in Course 1  →"
            color: Pal.accent; font { family: Pal.font; pixelSize: 40; weight: Font.DemiBold }
        }
    }

    ChapterCards { t: root.t; chapters: root.tl.chapters }
    Chrome { t: root.t; duration: root.tl.duration; part: "Part 2 · From numbers to biology" }
}
