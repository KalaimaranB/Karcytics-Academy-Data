# How the films are made

Each film is a [QML](https://doc.qt.io/qt-6/qmlapplications.html) scene where every drawing depends
only on the time `t`, in seconds. AruFlow plays the scene live; `tools/render_film.py` steps through
it frame by frame and makes the MP4.

| Film | Scene | Narration | Timings |
| --- | --- | --- | --- |
| How a cytometer sees a cell | `VideoA.qml` | `VideoA.m4a` | `VideoA.timeline.json` |
| From numbers to biology | `VideoB.qml` | `VideoB.m4a` | `VideoB.timeline.json` |

The other `.qml` files and `common.js` are the parts both films share: colours and the font are in
`Pal.qml`, the instrument in `Instrument.qml`, and the frame around every scene in `Chrome.qml`.

## Render one

You need [ffmpeg](https://ffmpeg.org) and PySide6 (`pip install PySide6-Essentials`). From the top of this
repository:

```bash
python tools/render_film.py from-numbers-to-biology            # the whole film
python tools/render_film.py from-numbers-to-biology --part 60 70   # ten seconds of it, to check a change
python tools/render_film.py from-numbers-to-biology --stills 12 75.5   # single pictures
```

The results go in `out/`. The font is Helvetica Neue, which comes with macOS. Elsewhere, change `font`
in `Pal.qml` to one you have, and check that the labels still fit.

## Change one

- **A label, colour or drawing:** edit the `.qml` file and render again.
- **Captions:** edit `captions.vtt` in the film's folder under [`videos/`](../videos).
- **The narration, or another language:** record a new `.m4a`, then set each line's `start` and `end` in the
  `.timeline.json` to match. The drawings follow those times.

The films and everything in this folder are CC BY 4.0. `tools/render_film.py` is MIT. See
[LICENSE.md](../../../LICENSE.md).
