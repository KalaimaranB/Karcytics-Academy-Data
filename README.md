# Karcytics Academy Data

Real flow cytometry data for learning flow cytometry analysis. These are the FCS files that the
[Karcytics](https://karcytics.ca) Academy's courses use, published in one place, with where each
dataset came from, its licence, and exactly how our copy differs from the original.

You can use them with any flow cytometry software that opens FCS files, not just Karcytics. Every
dataset is under an open licence or awaiting one (see [LICENSE.md](LICENSE.md)); please cite its
authors (see each dataset's page).

## Datasets

> **Mystery Organs is withdrawn for now.** Its files are offline until the course and the lab
> that made them confirm a licence in writing. The links to it below won't work until then.

<!-- generated:start -->
| Dataset | Academy courses | Files | Size | Licence | Source | Download |
| --- | --- | --- | --- | --- | --- | --- |
| [Mystery Organs: mouse thymus, spleen and bone marrow](datasets/mystery-organs.md) | F1, F2, F3, A1, A2, A3, A4 | 10 | 111.8 MB | To be confirmed | [UBC MICB 323](https://github.com/KalaimaranB/Karcytics-flow-cytometry-Releases/releases/tag/tutorial-assets) | [zip](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Organs_all.zip) |
| [IRE1 knock-down: cell cycle (PI) and proliferation (CFSE) in myeloma cells](datasets/ire1-cell-cycle.md) | A6 | 14 | 33.7 MB | CC BY 4.0 | [Zenodo 14928071](https://doi.org/10.5281/zenodo.14928071) | [zip](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/CellCycle_all.zip) |
| [Promoter strengths: E. coli GFP reporters (iGEM InterLab devices)](datasets/flopr-promoters.md) | C1, C2 | 12 | 4.5 MB | CC BY 4.0 | [Zenodo 3977408](https://doi.org/10.5281/zenodo.3977408) | [zip](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Reporter_all.zip) |
| [IPTG induction series: an E. coli GFP dose response on three days](datasets/iptg-induction.md) | C3 | 33 | 85.2 MB | MIT | [Zenodo 2671633](https://doi.org/10.5281/zenodo.2671633) | [zip](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_all.zip) |
| [Tongue tumour: a 26-dye spectral panel with references, FMOs and three tumours](datasets/tongue-tumour.md) | B1, B3 | 38 | 425.2 MB | CC BY 4.0 | [Zenodo 23265727](https://doi.org/10.5281/zenodo.23265727) | [zip](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_all.zip) |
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
- All files are in the [`data` release](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/tag/data).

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

The text of this repository (this README and the dataset pages) is CC BY 4.0, by Karcytics.
