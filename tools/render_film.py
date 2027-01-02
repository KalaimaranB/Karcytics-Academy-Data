"""Render a film in modules/flow_cytometry/film_source/ to an MP4 with narration and captions.

    python tools/render_film.py FILM                   the whole film
    python tools/render_film.py FILM --part 60 70      seconds 60 to 70, without captions
    python tools/render_film.py FILM --stills 12 75.5  single pictures

FILM is how-a-cytometer-sees-a-cell or from-numbers-to-biology. Needs PySide6 and ffmpeg.
"""

from __future__ import annotations

import argparse
import json
import os
import subprocess
import sys
from pathlib import Path

os.environ.setdefault("QT_QPA_PLATFORM", "offscreen")

from PySide6.QtCore import QUrl
from PySide6.QtGui import QGuiApplication, QImage
from PySide6.QtQuick import QQuickView, QQuickWindow, QSGRendererInterface

MODULE = Path(__file__).resolve().parents[1] / "modules/flow_cytometry"
SOURCE = MODULE / "film_source"
SCENES = {"how-a-cytometer-sees-a-cell": "VideoA", "from-numbers-to-biology": "VideoB"}
W, H, FPS = 1920, 1080, 30


def main() -> None:
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("film", choices=SCENES)
    p.add_argument("--part", nargs=2, type=float, metavar=("FROM", "TO"), help="seconds")
    p.add_argument("--stills", nargs="+", type=float, metavar="T", help="seconds")
    p.add_argument("--out", type=Path, default=Path("out"), help="folder for the results (default: out)")
    a = p.parse_args()

    scene = SOURCE / SCENES[a.film]
    timeline = json.loads(scene.with_suffix(".timeline.json").read_text())
    a.out.mkdir(parents=True, exist_ok=True)

    QQuickWindow.setGraphicsApi(QSGRendererInterface.GraphicsApi.Software)
    app = QGuiApplication(sys.argv[:1])
    view = QQuickView()
    view.setInitialProperties({"tl": timeline})
    view.setSource(QUrl.fromLocalFile(str(scene.with_suffix(".qml"))))
    if view.status() != QQuickView.Status.Ready:
        sys.exit("\n".join(e.toString() for e in view.errors()))
    view.resize(W, H)
    view.show()

    def frame(t: float) -> QImage:
        view.rootObject().setProperty("t", t)
        app.processEvents()
        return view.grabWindow()

    if a.stills:
        for t in a.stills:
            frame(t)  # a drawing that has just appeared is painted one frame later
            target = a.out / f"{a.film}-{t:g}s.png"
            frame(t).save(str(target))
            print(target)
        return

    start, end = a.part or (0.0, timeline["duration"])
    end = min(end, timeline["duration"])
    if not 0 <= start < end:
        sys.exit(f"--part needs two times between 0 and {timeline['duration']}, the earlier one first")
    first, last = round(start * FPS), int(end * FPS)
    target = a.out / (f"{a.film}-{start:g}-{end:g}s.mp4" if a.part else f"{a.film}.mp4")
    # Captions go in afterwards: adding them while frames stream in stalls ffmpeg.
    plain = target.with_suffix(".plain.mp4")
    ffmpeg = ["ffmpeg", "-y", "-loglevel", "error"]
    encoder = subprocess.Popen(
        [*ffmpeg, "-f", "rawvideo", "-pix_fmt", "rgba", "-s", f"{W}x{H}", "-r", str(FPS), "-i", "-"]
        + ["-ss", str(start), "-t", str(end - start), "-i", str(scene.with_suffix(".m4a")), "-map", "0:v", "-map", "1:a"]
        + [
            "-c:a",
            "aac",
            "-b:a",
            "160k",
            "-c:v",
            "libx264",
            "-preset",
            "medium",
            "-crf",
            "18",
            "-pix_fmt",
            "yuv420p",
            str(plain),
        ],
        stdin=subprocess.PIPE,
    )
    assert encoder.stdin is not None
    if first:
        frame(first / FPS)
    for i in range(first, last):
        image = frame(i / FPS).convertToFormat(QImage.Format.Format_RGBA8888)
        encoder.stdin.write(bytes(image.constBits())[: W * H * 4])
        if (i - first) % (FPS * 10) == 0:
            print(f"{i / FPS:.0f} of {end:.0f} s", flush=True)
    encoder.stdin.close()
    if encoder.wait() != 0:
        sys.exit("ffmpeg couldn't encode the film")
    captions = [] if a.part else ["-i", str(MODULE / "videos" / a.film / "captions.vtt"), "-map", "0", "-map", "1"]
    extra = [] if a.part else ["-c:s", "mov_text", "-metadata:s:s:0", "language=eng"]
    subprocess.run(
        [*ffmpeg, "-i", str(plain), *captions, "-c", "copy", *extra, "-movflags", "+faststart", str(target)], check=True
    )
    plain.unlink()
    print(target)


if __name__ == "__main__":
    main()
