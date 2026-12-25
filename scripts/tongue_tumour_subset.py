"""Make the tongue-tumour dataset's files from the full Petti files (Zenodo 23265727, CC BY 4.0).

The record is one 7.2 GB zip. The Academy uses a copy cut down by events:

- the 25 bead references keep every event;
- the cells are taken evenly through each file, in time order (the counts are in KEEP);
- every text keyword the instrument wrote is carried over, except the structural ones the FCS
  writer sets itself, and $COMMENT says what was kept.

    pip install flowio==1.3.0 numpy
    python tongue_tumour_subset.py FULL_FILES_FOLDER OUTPUT_FOLDER

Run with flowio 1.3.0 it writes files whose SHA-256 matches ../manifest.json.
"""

import os
import sys

import flowio
import numpy as np

KEEP = {  # events kept per cell file; a file not listed here (the beads) keeps every event
    "FVS440UV (Cells).fcs": 60_000,
    "Unstained (Cells).fcs": 60_000,
    "Tumour 2 Full stain.fcs": 150_000,
    "Tumour 2 Unstained.fcs": 100_000,
    "Tumour 4 Full stain.fcs": 150_000,
    "Tumour 7 Full stain.fcs": 150_000,
    "Tumour FMO B220 BV510.fcs": 100_000,
    "Tumour FMO CD11b PerCP-Cy5.5.fcs": 100_000,
    "Tumour FMO CD3 BV786.fcs": 100_000,
    "Tumour FMO CD4 BUV805.fcs": 100_000,
    "Tumour FMO CD45 PerCP.fcs": 100_000,
    "Tumour FMO CD8 BV480.fcs": 100_000,
    "Tumour FMO SiglecF BV750.fcs": 100_000,
}
STRUCTURAL = {
    "beginanalysis", "endanalysis", "beginstext", "endstext", "begindata", "enddata",
    "byteord", "datatype", "mode", "nextdata", "par", "tot",
}


def copy(src: str, dst: str, name: str) -> tuple[int, int]:
    f = flowio.FlowData(os.path.join(src, name))
    n, p = f.event_count, f.channel_count
    events = np.reshape(f.events, (n, p)).astype(np.float32)
    want = KEEP.get(name)
    if want and want < n:
        events = events[np.linspace(0, n - 1, want).round().astype(int)]
    pnn = [f.channels[str(i + 1)]["PnN"] for i in range(p)]
    pns = [f.channels[str(i + 1)].get("PnS", "") for i in range(p)]
    meta = {k: v for k, v in f.text.items() if k not in STRUCTURAL and not k.startswith(("p", "$p"))}
    for i in range(p):  # per-parameter keywords besides N, S, B and E (range, gain, voltage...)
        for suffix in ("r", "g", "v", "d", "type", "display"):
            key = f"p{i + 1}{suffix}"
            if key in f.text:
                meta[key] = f.text[key]
    meta["comment"] = (
        f"Event-subsampled copy ({len(events)} of {n} events, evenly through the file) of "
        f"'{name}' from Petti et al., Zenodo 10.5281/zenodo.23265727, CC BY 4.0."
    )
    with open(os.path.join(dst, name), "wb") as out:
        flowio.create_fcs(out, events.flatten(), pnn, opt_channel_names=pns, metadata_dict=meta)
    return len(events), n


def main() -> None:
    src, dst = sys.argv[1], sys.argv[2]
    os.makedirs(dst, exist_ok=True)
    for name in sorted(os.listdir(src)):
        if name.endswith(".fcs") and ("(Beads)" in name or name in KEEP):
            kept, total = copy(src, dst, name)
            print(f"{kept:>7} / {total:<7} {name}")


if __name__ == "__main__":
    main()
