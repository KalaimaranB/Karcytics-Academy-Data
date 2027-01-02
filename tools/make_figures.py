"""Draw each course's figure from its published FCS files, as SVG.

    python tools/make_figures.py --data FOLDER

FOLDER holds the files under their release names (Reporter_pNeg_1.fcs and so on) or their original
names, in any subfolder. Needs flowio and numpy. The pictures are quick looks at the raw files: the
only clean-up is the one each caption gives.
"""

from __future__ import annotations

import argparse
import json
from pathlib import Path

import flowio
import numpy as np

ROOT = Path(__file__).resolve().parents[1]
COURSES = ROOT / "modules/flow_cytometry/courses"
W, H = 640, 360
L, R, T, B = 46, 18, 20, 46
# Readable on white and on near-black alike.
CYAN, INDIGO, AMBER, GREY, GREEN = "#0ea5c0", "#6f78ee", "#e08a12", "#8a93a9", "#1fa577"
LADDER = [GREY, CYAN, INDIGO, AMBER]


class Files:
    def __init__(self, folder: Path) -> None:
        self.paths = {p.name: p for p in folder.rglob("*.fcs")}

    def read(self, name: str) -> dict[str, np.ndarray]:
        data = flowio.FlowData(str(self.paths[name]))
        events = np.reshape(data.events, (-1, data.channel_count))
        names = [data.channels[k]["PnN"] for k in sorted(data.channels, key=int)]
        return {n: events[:, i].astype(float) for i, n in enumerate(names)}


def text(x: float, y: float, words: str, anchor: str = "start", colour: str = GREY, size: int = 14, bold: bool = False) -> str:
    weight = ' font-weight="600"' if bold else ""
    return f'<text x="{x:.0f}" y="{y:.0f}" text-anchor="{anchor}" fill="{colour}" font-size="{size}"{weight}>{words}</text>'


def svg(body: list[str], title: str, x_label: str, y_label: str = "Cells") -> str:
    axis = f'<path d="M{L} {T}V{H - B}H{W - R}" fill="none" stroke="{GREY}" stroke-opacity=".5"/>'
    labels = text((L + W - R) / 2, H - 8, x_label, "middle")
    labels += f'<g transform="translate(16 {(T + H - B) / 2:.0f}) rotate(-90)">{text(0, 0, y_label, "middle")}</g>'
    return (
        f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {W} {H}" role="img" font-family="Inter, system-ui, sans-serif">'
        f"<title>{title}</title>{axis}{''.join(body)}{labels}</svg>\n"
    )


def area(xs: np.ndarray, ys: np.ndarray, colour: str, base: float = H - B) -> str:
    points = " ".join(f"{x:.1f},{y:.1f}" for x, y in zip(xs, ys, strict=True))
    return (
        f'<polygon points="{xs[0]:.1f},{base:.1f} {points} {xs[-1]:.1f},{base:.1f}" fill="{colour}" fill-opacity=".2"/>'
        f'<polyline points="{points}" fill="none" stroke="{colour}" stroke-width="2.2" stroke-linejoin="round"/>'
    )


def histogram(values: np.ndarray, low: float, high: float, bins: int = 130) -> np.ndarray:
    counts = np.histogram(values, bins=bins, range=(low, high))[0].astype(float)
    kernel = np.exp(-0.5 * (np.arange(-4, 5) / 1.6) ** 2)
    smooth = np.convolve(counts, kernel / kernel.sum(), "same")
    return smooth / smooth.max()


def log10(values: np.ndarray) -> np.ndarray:
    return np.log10(np.clip(values, 1, None))


def decades(low: float, high: float) -> list[str]:
    out = []
    for d in range(int(np.ceil(low)), int(high) + 1):
        x = L + (d - low) / (high - low) * (W - L - R)
        out.append(
            f'<path d="M{x:.0f} {H - B}v5" stroke="{GREY}"/>'
            + text(x, H - B + 20, f'10<tspan dy="-5" font-size="10">{d}</tspan>', "middle", size=13)
        )
    return out


def main_cloud(data: dict[str, np.ndarray], a: str, b: str, keep: float = 0.8) -> np.ndarray:
    """The densest events on a log scatter plot: the cells, without the scattered debris."""
    x, y = log10(data[a]), log10(data[b])
    grid, xe, ye = np.histogram2d(x, y, bins=60)
    density = grid[np.clip(np.digitize(x, xe) - 1, 0, 59), np.clip(np.digitize(y, ye) - 1, 0, 59)]
    return density >= np.quantile(density, 1 - keep)


def a6(files: Files) -> str:
    body, shares = [], []
    for name, label, colour in (
        ("Specimen_001_AI_0_001.fcs", "no Dox", GREY),
        ("Specimen_001_AI_48_003.fcs", "48 h of Dox", INDIGO),
    ):
        d = files.read(name)
        cells = d["FSC-A"] > 0.35 * np.median(d["FSC-A"])
        ratio = d["PI-A"] / np.clip(d["PI-H"], 1, None)
        single = cells & (ratio < np.median(ratio[cells]) * 1.12)
        pi = d["PI-A"][single]
        h = histogram(pi, 0, np.quantile(pi, 0.995) * 1.25)
        peak = np.argmax(h[20:]) + 20
        top = np.quantile(pi, 0.995) * 1.25 * (peak + 0.5) / len(h)
        h = histogram(pi / top, 0, 2.6)  # G1 at 1, so the two tubes line up
        xs = np.linspace(L, W - R, len(h))
        body.append(area(xs, H - B - h * (H - T - B - 26), colour))
        shares.append((label, colour))
    at = lambda v: L + v / 2.6 * (W - L - R)
    body += [
        text(at(1.0), T + 8, "G0/G1", "middle"),
        text(at(1.45), T + 222, "S", "middle"),
        text(at(1.85), T + 222, "G2/M", "middle"),
    ]
    body += [text(W - R, T + 14 + 22 * i, label, "end", colour, 15, True) for i, (label, colour) in enumerate(shares)]
    return svg(
        body,
        "DNA content of shIRE1 cells with no Dox and after 48 hours of Dox. After Dox, a larger share of cells sits in the G0/G1 peak.",
        "DNA content (PI-A, G1 set to 1)",
    )


def c1(files: Files) -> str:
    low, high, body = 1.0, 6.5, []
    for i, (name, colour) in enumerate(zip(("pNeg", "pWeak", "pMed", "pStrong"), LADDER, strict=True)):
        d = files.read(f"Reporter_{name}_1.fcs")
        gfp = log10(d["BL1-H"][main_cloud(d, "FSC-A", "SSC-A")])
        h = histogram(gfp, low, high)
        xs = np.linspace(L, W - R, len(h))
        base = T + 76 + i * 70
        body.append(area(xs, base - h * 62, colour, base))
        left = name == "pStrong"
        body.append(text(L + 10 if left else W - R - 4, base - 12, name, "start" if left else "end", colour, 15, True))
    return svg(
        [*decades(low, high), *body],
        "GFP of four E. coli strains: one with no GFP, then a weak, a medium and a strong promoter, each brighter than the last.",
        "GFP (BL1-H)",
        "Strain",
    )


def c2(files: Files) -> str:
    d = files.read("Reporter_pMed_1.fcs")
    keep = main_cloud(d, "FSC-A", "SSC-A")
    x, y = log10(d["SSC-A"][keep]), log10(d["BL1-H"][keep])
    good = y > np.quantile(y, 0.02)
    x, y = x[good], y[good]
    (x0, x1), (y0, y1) = np.quantile(x, [0.004, 0.996]), np.quantile(y, [0.02, 0.998])
    pick = np.random.default_rng(1).choice(len(x), min(2200, len(x)), replace=False)
    px = L + 12 + (x - x0) / (x1 - x0) * (W - L - R - 24)
    py = H - B - 12 - (y - y0) / (y1 - y0) * (H - T - B - 24)
    inside = (x[pick] > x0) & (x[pick] < x1) & (y[pick] > y0) & (y[pick] < y1)
    dots = "".join(f"M{a:.0f} {b:.0f}h0" for a, b in zip(px[pick][inside], py[pick][inside], strict=True))
    slope, start = np.polyfit(x, y, 1)
    ends = np.array([x0, x1])
    ly = H - B - 12 - (slope * ends + start - y0) / (y1 - y0) * (H - T - B - 24)
    body = [
        f'<path d="{dots}" stroke="{INDIGO}" stroke-width="3.2" stroke-linecap="round" stroke-opacity=".4"/>',
        f'<path d="M{L + 12} {ly[0]:.0f}L{W - R - 12} {ly[1]:.0f}" stroke="{AMBER}" stroke-width="3"/>',
        text(W - R - 6, T + 14, f"slope {slope:.2f}", "end", AMBER, 16, True),
    ]
    return svg(
        body,
        f"GFP against side scatter for pMed cells, both on log axes. The cloud rises with a slope of about {slope:.2f}, but it is wide.",
        "Side scatter (SSC-A, log)",
        "GFP (BL1-H, log)",
    )


def c3(files: Files) -> str:
    body, low, high = [], 1.0, 5.0
    tubes = [
        ("pZH501_noGFP", "no GFP", GREY),
        ("pJS102_0uM", "0 µM", CYAN),
        ("pJS102_10uM", "10 µM", CYAN),
        ("pJS102_50uM", "50 µM", INDIGO),
        ("pJS102_250uM", "250 µM", INDIGO),
        ("pJS102_1250uM", "1250 µM", AMBER),
    ]
    values = []
    for name, _, _ in tubes:
        d = files.read(f"Induction_Day1_{name}.fcs")
        values.append(log10(d["FL1-AREA"][main_cloud(d, "FSC-AREA", "SSC-AREA")]))
    low = np.floor(min(np.quantile(v, 0.02) for v in values) * 2) / 2
    high = np.ceil(max(np.quantile(v, 0.99) for v in values) * 2) / 2
    for i, ((_, label, colour), v) in enumerate(zip(tubes, values, strict=True)):
        h = histogram(v, low, high)
        xs = np.linspace(L, W - R, len(h))
        base = T + 54 + i * 48
        body.append(area(xs, base - h * 50, colour, base))
        side_left = np.median(v) > (low + high) / 2
        body.append(text(L + 10 if side_left else W - R - 4, base - 8, label, "start" if side_left else "end", colour, 15, True))
    return svg(
        [*decades(low, high), *body],
        "GFP at six settings, from no GFP to 1250 µM IPTG. One peak slides to the right as the dose goes up.",
        "GFP (FL1-AREA)",
        "IPTG dose",
    )


DETECTORS = [f"{laser}{i}-A" for laser, n in (("UV", 16), ("V", 16), ("B", 14), ("YG", 10), ("R", 8)) for i in range(1, n + 1)]


def spectrum(files: Files, name: str) -> np.ndarray:
    """The brightest beads minus the dim ones, per detector, with the peak at 1."""
    d = files.read(name)
    m = np.stack([d[c] for c in DETECTORS], 1)
    peak = np.argmax(np.quantile(m, 0.9, axis=0) - np.quantile(m, 0.1, axis=0))
    order = np.argsort(m[:, peak])
    n = len(order)
    s = np.median(m[order[int(n * 0.85) :]], 0) - np.median(m[order[: int(n * 0.15)]], 0)
    return np.clip(s / s.max(), 0, None)


def laser_axis() -> list[str]:
    out, at = [], 0
    step = (W - L - R) / len(DETECTORS)
    for laser, n in (("UV", 16), ("Violet", 16), ("Blue", 14), ("Yellow-green", 10), ("Red", 8)):
        x = L + at * step
        if at:
            out.append(f'<path d="M{x:.0f} {T}V{H - B}" stroke="{GREY}" stroke-opacity=".35" stroke-dasharray="3 4"/>')
        out.append(text(x + n * step / 2, H - B + 19, laser, "middle", size=12 if len(laser) > 9 else 13))
        at += n
    return out


def lines(curves: list[tuple[str, np.ndarray, str]]) -> list[str]:
    step = (W - L - R) / len(DETECTORS)
    xs = L + (np.arange(len(DETECTORS)) + 0.5) * step
    return [area(xs, H - B - c * (H - T - B - 34), colour) for _, c, colour in curves]


def b1(files: Files) -> str:
    dyes = [("BUV395", CYAN), ("BV421", INDIGO), ("BB515", GREEN), ("PE", AMBER), ("APC", "#d9527a")]
    curves = [(n, spectrum(files, f"{n} (Beads).fcs"), c) for n, c in dyes]
    step = (W - L - R) / len(DETECTORS)
    tags = [text(L + (np.argmax(c) + 0.5) * step, T + 8, n, "middle", colour, 14, True) for n, c, colour in curves]
    return svg(
        [*laser_axis(), *lines(curves), *tags],
        "The spectra of five dyes across 64 detectors. Each dye peaks in a different place and spreads over many detectors.",
        "Detector, grouped by laser",
        "Signal",
    )


def b3(files: Files) -> str:
    d = files.read("Tumour 2 Unstained.fcs")
    m = np.stack([d[c] for c in DETECTORS], 1)
    glow = np.clip(np.median(m, 0), 0, None)  # as AruFlow reads it: the median of every cell
    glow /= glow.max()
    curves = [("BV510", spectrum(files, "BV510 (Beads).fcs"), INDIGO), ("glow", glow, AMBER)]
    tags = [
        text(W - R, T + 14, "the tumour's own glow", "end", AMBER, 15, True),
        text(W - R, T + 36, "BV510, the closest dye", "end", INDIGO, 15, True),
    ]
    return svg(
        [*laser_axis(), *lines(curves), *tags],
        "The unstained tumour's glow beside the spectrum of the dye BV510. Both peak in the same violet detector.",
        "Detector, grouped by laser",
        "Signal",
    )


def find_the_floor(files: Files) -> dict:
    """Counts for the website's drag-the-line demo: a strain with no GFP, and one with a little."""
    low, high, bins, strains = 1.0, 4.0, 150, []
    for name in ("pNeg", "pWeak"):
        d = files.read(f"Reporter_{name}_1.fcs")
        gfp = log10(d["BL1-H"][main_cloud(d, "FSC-A", "SSC-A")])
        strains.append({"name": name, "counts": np.histogram(np.clip(gfp, low, high), bins=bins, range=(low, high))[0].tolist()})
    return {"dataset": "flopr-promoters", "channel": "BL1-H", "log10_low": low, "log10_high": high, "strains": strains}


FIGURES = {
    "a6-functional-assays": a6,
    "c1-reading-a-reporter": c1,
    "c2-derived-parameters": c2,
    "c3-induction-series": c3,
    "b1-more-detectors-than-dyes": b1,
    "b3-honest-negatives": b3,
}


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--data", type=Path, required=True, action="append")
    args = parser.parse_args()
    files = Files(args.data[0])
    for more in args.data[1:]:
        files.paths |= Files(more).paths
    for folder, draw in FIGURES.items():
        out = COURSES / folder / "images/figure.svg"
        out.parent.mkdir(parents=True, exist_ok=True)
        out.write_text(draw(files))
        print(out.relative_to(ROOT), f"{out.stat().st_size // 1024} KB")
    demo = COURSES.parent / "demos/find-the-floor.json"
    demo.parent.mkdir(exist_ok=True)
    demo.write_text(json.dumps(find_the_floor(files)) + "\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
