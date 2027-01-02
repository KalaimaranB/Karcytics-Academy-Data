# Karcytics Education

Open teaching material for learning flow cytometry: courses, short films and real data. It's what
the [Karcytics](https://karcytics.ca) Academy teaches from, and you don't need Karcytics to use it.

| | |
| --- | --- |
| **Read a course** | [`read/flow_cytometry/`](read/flow_cytometry): every open lesson as a plain page |
| **Edit or adapt one** | [`modules/flow_cytometry/courses/`](modules/flow_cytometry/courses): one `course.yaml` each |
| **Get the data** | [Datasets](#datasets) below: FCS files for any flow cytometry software |
| **Watch the films** | [`modules/flow_cytometry/videos/`](modules/flow_cytometry/videos): captions and transcripts. The MP4s are in the [`films` release](https://github.com/Karcytics/Karcytics-Education/releases/tag/films) |
| **Change a film** | [`modules/flow_cytometry/film_source/`](modules/flow_cytometry/film_source): the scenes, narration and how to render them |

## Courses

| Course | About | Data |
| --- | --- | --- |
| [A6 · Functional Assays: Dividing or Dying?](read/flow_cytometry/a6-functional-assays.md) | DNA content and division dyes | [IRE1 knock-down](datasets/ire1-cell-cycle.md) |
| [C1 · Reading a Reporter](read/flow_cytometry/c1-reading-a-reporter.md) | Bacteria, GFP and the noise floor | [Promoter strengths](datasets/flopr-promoters.md) |
| [C2 · Derived Parameters for Circuits](read/flow_cytometry/c2-derived-parameters.md) | Is the spread just cell size? | [Promoter strengths](datasets/flopr-promoters.md) |
| [C3 · Induction Series](read/flow_cytometry/c3-induction-series.md) | Dose response: dimmer or switch? | [IPTG induction](datasets/iptg-induction.md) |
| [B1 · More Detectors Than Dyes](read/flow_cytometry/b1-more-detectors-than-dyes.md) | Spectral unmixing | [Tongue tumour](datasets/tongue-tumour.md) |
| [B3 · Honest Negatives](read/flow_cytometry/b3-honest-negatives.md) | Autofluorescence and FMO controls | [Tongue tumour](datasets/tongue-tumour.md) |

The first seven courses (F1 to F3 and A1 to A4) are getting new data and will join these when it's
ready.

## Changing something

Found a mistake, or have a better explanation? Open an issue or a pull request. Edit
`course.yaml`, not the pages in `read/`: those are made from it with `python tools/build.py`, which
also checks the course.

This repository is the one place for what the Academy teaches. Each module has a folder in `modules/`:
`module.yaml` (its name and words), `roadmap.yaml` with `icons/`, `courses/` and `videos/`. AruFlow, the
Karcytics Hub and our websites all use `roadmap.json`, which the build makes from those files. The steps
inside a lesson are still edited in AruFlow and imported here, so we carry accepted changes to them
across by hand.

## Verified courses

The courses are written with AI. Someone listed in [`people.yaml`](people.yaml) as a verifier then works
through a course and marks it verified:

```bash
python tools/verify.py                      # every course's status
python tools/verify.py C1 --by kalaimaran   # asks you to confirm what you checked
python tools/verify.py C1 --remove
```

The mark is in the module's `verified.yaml`, with a fingerprint of the lesson, its images and its data.
It stays until a verifier removes it, or until any of those change. Then the course reads as unverified
everywhere until it's checked again. Run `python tools/build.py` afterwards, and commit.

## Datasets

> **Mystery Organs is withdrawn for now.** Its files are offline until the course and the lab
> that made them confirm a licence in writing. The links to it below won't work until then.

<!-- generated:start -->
| Dataset | Academy courses | Files | Size | Licence | Source | Download |
| --- | --- | --- | --- | --- | --- | --- |
| [Mystery Organs: mouse thymus, spleen and bone marrow](datasets/mystery-organs.md) | F1, F2, F3, A1, A2, A3, A4 | 10 | 111.8 MB | To be confirmed | [UBC MICB 323](https://github.com/KalaimaranB/Karcytics-flow-cytometry-Releases/releases/tag/tutorial-assets) | [zip](https://github.com/Karcytics/Karcytics-Education/releases/download/data/Organs_all.zip) |
| [IRE1 knock-down: cell cycle (PI) and proliferation (CFSE) in myeloma cells](datasets/ire1-cell-cycle.md) | A6 | 14 | 33.7 MB | CC BY 4.0 | [Zenodo 14928071](https://doi.org/10.5281/zenodo.14928071) | [zip](https://github.com/Karcytics/Karcytics-Education/releases/download/data/CellCycle_all.zip) |
| [Promoter strengths: E. coli GFP reporters (iGEM InterLab devices)](datasets/flopr-promoters.md) | C1, C2 | 12 | 4.5 MB | CC BY 4.0 | [Zenodo 3977408](https://doi.org/10.5281/zenodo.3977408) | [zip](https://github.com/Karcytics/Karcytics-Education/releases/download/data/Reporter_all.zip) |
| [IPTG induction series: an E. coli GFP dose response on three days](datasets/iptg-induction.md) | C3 | 33 | 85.2 MB | MIT | [Zenodo 2671633](https://doi.org/10.5281/zenodo.2671633) | [zip](https://github.com/Karcytics/Karcytics-Education/releases/download/data/Induction_all.zip) |
| [Tongue tumour: a 26-dye spectral panel with references, FMOs and three tumours](datasets/tongue-tumour.md) | B1, B3 | 38 | 425.2 MB | CC BY 4.0 | [Zenodo 23265727](https://doi.org/10.5281/zenodo.23265727) | [zip](https://github.com/Karcytics/Karcytics-Education/releases/download/data/Spectral_all.zip) |
<!-- generated:end -->

Each dataset's page has its panel, its controls, the question it answers, and a download link
and SHA-256 checksum for every file.

## Downloading

- **One dataset, as a zip**: the "zip" link in the table above. It unpacks into a folder with the
  name the Academy expects (for example `Karcytics Academy Spectral Files`).
- **Single files**: from the file table on each dataset's page. Release downloads can't hold
  spaces or brackets, so `BV711 (Beads).fcs` downloads as `Spectral_BV711_Beads.fcs`. Each page
  gives both names.
- **Everything at once, or from a script**: [`manifest.json`](manifest.json) lists every file
  with its download address, size and SHA-256.
- All files are in the [`data` release](https://github.com/Karcytics/Karcytics-Education/releases/tag/data).

To check a download: `shasum -a 256 FILE` (macOS, Linux) or `certutil -hashfile FILE SHA256`
(Windows) should print the checksum on the dataset's page.

## Using the data in Karcytics

- **Academy courses** download the files they need by themselves; you don't need to download
  anything first. If a dataset's folder is already in your Downloads folder, the course uses it.
- **Learner mode** (the free student licence) opens exactly the files published here, with every
  feature of the flow module. Use them to go beyond the courses: different gates, different
  questions, a different method.

## Using the data elsewhere

The files are standard FCS 3.0 and 3.1 files. They open in any flow cytometry software, in Python
(for example `flowio` or `FlowKit`) and in R (`flowCore`).

## What we changed

The files are the authors' own, unchanged, except where a dataset's page says otherwise:

- **Renamed**: some files are saved under shorter names. Each page lists the original name or path
  of every file.
- **Picked**: where the authors published one large zip, we keep only the files the courses use.
- **Cut down by events** (the tongue tumour only): the original is 7.2 GB, so the cell files
  keep an even sample of their events. The script that does this is in
  [`scripts/`](scripts/tongue_tumour_subset.py), and it reproduces our files byte for byte from
  the originals.

## Licences and citing

Each dataset keeps the licence its authors chose (see the table and [LICENSE.md](LICENSE.md)).
Using a dataset means crediting its authors: cite the record and paper given on its page, and say
if you used our modified copy.

Our own text and films (the courses, this README, the dataset pages, captions and transcripts) are CC BY 4.0,
by Karcytics. Credit them like this: *"Reading a Reporter" by Karcytics, CC BY 4.0,
https://github.com/Karcytics/Karcytics-Education*. The Karcytics and AruFlow names and logos aren't included.
