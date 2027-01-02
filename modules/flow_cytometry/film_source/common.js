.pragma library
// Shared maths for the Academy concept videos. Every animation is a pure function of the
// time t (seconds), so the same scene plays in the app and renders frame by frame to MP4.

function clamp(x, a, b) { return Math.max(a, Math.min(b, x)); }
function smooth(x) { x = clamp(x, 0, 1); return x * x * (3 - 2 * x); }
// 0 -> 1 between time a and a + d (eased).
function ramp(t, a, d) { return smooth((t - a) / (d || 0.6)); }
// 1 inside [a, b], fading over f seconds at each end.
function window(t, a, b, f) {
    f = f || 0.45;
    return Math.min(smooth((t - a + f) / f), smooth((b + f - t) / f));
}
function lerp(a, b, k) { return a + (b - a) * k; }

// Deterministic random numbers (mulberry32), so every frame draws the same cells.
function rng(seed) {
    var a = seed >>> 0;
    return function () {
        a = (a + 0x6D2B79F5) >>> 0;
        var r = Math.imul(a ^ (a >>> 15), 1 | a);
        r = (r + Math.imul(r ^ (r >>> 7), 61 | r)) ^ r;
        return ((r ^ (r >>> 14)) >>> 0) / 4294967296;
    };
}
function gauss(r) {
    var u = Math.max(r(), 1e-9), v = r();
    return Math.sqrt(-2 * Math.log(u)) * Math.cos(2 * Math.PI * v);
}
function gaussCurve(x, mu, sd) { return Math.exp(-0.5 * Math.pow((x - mu) / sd, 2)); }
// An emission-like curve: a steep rise and a long red tail.
function spectrum(nm, peak, rise, tail) {
    var sd = nm < peak ? rise : tail;
    return Math.exp(-0.5 * Math.pow((nm - peak) / sd, 2));
}
// Visible wavelength (nm) to an approximate colour.
function nmColor(nm, alpha) {
    var r = 0, g = 0, b = 0;
    if (nm < 440) { r = (440 - nm) / 60; b = 1; }
    else if (nm < 490) { g = (nm - 440) / 50; b = 1; }
    else if (nm < 510) { g = 1; b = (510 - nm) / 20; }
    else if (nm < 580) { r = (nm - 510) / 70; g = 1; }
    else if (nm < 645) { r = 1; g = (645 - nm) / 65; }
    else { r = 1; }
    return Qt.rgba(r, g, b, alpha === undefined ? 1 : alpha);
}
function asinhScale(x, c) { return Math.log(x / c + Math.sqrt(x * x / (c * c) + 1)); }
function fmt(n) { return Math.round(n).toString().replace(/\B(?=(\d{3})+(?!\d))/g, ","); }
