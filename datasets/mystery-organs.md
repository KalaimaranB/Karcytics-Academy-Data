# Mystery Organs: mouse thymus, spleen and bone marrow

> **Withdrawn for now.** These files are offline until the course and the lab that made them
> confirm a licence in writing. The download links on this page won't work until then.

Three mouse samples, one each from the thymus, the spleen and the bone marrow, stained with a
five-colour immunophenotyping panel and a viability dye. The puzzle: which sample came from which
organ? (This page doesn't say. Working it out is the point of the Academy's Mystery Organs
courses.)

- **Instrument**: BD LSR II, acquired 1 April 2019.
- **Used in**: the Academy's Fundamentals (F1 to F3) and the Conventional track's population
  analysis courses (A1 to A4), all on one experiment.
- **Source**: teaching data from UBC's MICB 323 lab course.
- **Licence**: to be confirmed. Until it is, please ask (through
  [karcytics.ca](https://karcytics.ca)) before reusing these files for anything but learning.

## Panel

| Marker | Fluorochrome | Channel name in the file |
| --- | --- | --- |
| CD45 (all leukocytes) | APC | CD45 |
| CD3 (T cells) | violet 450 nm dye (the FMO tube says e450) | CD3 |
| CD4 (helper T cells) | PE | CD4 |
| CD8 (cytotoxic T cells) | APC-Cy7 | CD8 |
| B220 (B cells) | FITC | B220 |
| Viability | propidium iodide | PI |

Plus forward and side scatter (FSC-A, SSC-A) and Time.

## Files

- `Specimen_001_Blank.fcs`: unstained cells.
- `Specimen_001_PI.fcs`: cells with PI only.
- Five FMO controls (`Specimen_001_FMO APC.fcs` and so on): the full panel minus one dye each.
- `Specimen_001_Sample A.fcs`, `B` and `C`: the three organs, fully stained.

## What we changed

Nothing: the files are as acquired.

<!-- generated:start -->
## Download

- **Everything, as one zip** (80.2 MB): [Organs_all.zip](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Organs_all.zip).
  It unpacks into a folder named `Karcytics CytoAcademy Flow Files`. Put that folder in your
  Downloads folder and the Academy finds the files there without downloading them.
- **One file at a time**: the table below. The release renames files for the web (spaces and brackets become `_`, and every name starts with `Organs_`).

| File | Download | Size | SHA-256 |
| --- | --- | --- | --- |
| Specimen_001_Blank.fcs | [Organs_Specimen_001_Blank.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Organs_Specimen_001_Blank.fcs) | 11.0 MB | `a48637befecc2683788d5879170a5724ab969adc2fb47ea6a60f7c133b8ca515` |
| Specimen_001_PI.fcs | [Organs_Specimen_001_PI.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Organs_Specimen_001_PI.fcs) | 11.1 MB | `39a5230839fa35f672fcd9345cbc4f121a11e9f6fddd23713b40df4f73849b7b` |
| Specimen_001_FMO APC.fcs | [Organs_Specimen_001_FMO_APC.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Organs_Specimen_001_FMO_APC.fcs) | 11.1 MB | `984d77b501c9e3d5972f4e2fb1e5e9018423ccc18fd0be923216980c74c85334` |
| Specimen_001_FMO APCCy7.fcs | [Organs_Specimen_001_FMO_APCCy7.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Organs_Specimen_001_FMO_APCCy7.fcs) | 11.2 MB | `be101bec4e437220391402c5857fac4532000c818f9538390ca24a665ba5745e` |
| Specimen_001_FMO FITC.fcs | [Organs_Specimen_001_FMO_FITC.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Organs_Specimen_001_FMO_FITC.fcs) | 11.2 MB | `e590765822e0f8b06ca1e991e277fdc0eeebd4543ea6d4826cf8d11c0600baaa` |
| Specimen_001_FMO PE.fcs | [Organs_Specimen_001_FMO_PE.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Organs_Specimen_001_FMO_PE.fcs) | 11.2 MB | `5bbab776956d21bab9b047e61efef37437299c0bdd1deef5a06f26ca221fa04a` |
| Specimen_001_FMO e450.fcs | [Organs_Specimen_001_FMO_e450.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Organs_Specimen_001_FMO_e450.fcs) | 11.2 MB | `94edf97d2754a68bdb559c7dd07255243273e2b0b118d1105ff49968feb2599d` |
| Specimen_001_Sample A.fcs | [Organs_Specimen_001_Sample_A.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Organs_Specimen_001_Sample_A.fcs) | 10.9 MB | `d3a14041489f891c48a31a495ed4e8569e4b878b9b99eb1673d5b3194dd67ea4` |
| Specimen_001_Sample B.fcs | [Organs_Specimen_001_Sample_B.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Organs_Specimen_001_Sample_B.fcs) | 11.4 MB | `dddbccbb17d100a3fe0c20c3d842865804555ff845d210c432b6145dfdb7e625` |
| Specimen_001_Sample C.fcs | [Organs_Specimen_001_Sample_C.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Organs_Specimen_001_Sample_C.fcs) | 11.5 MB | `e870254b55057c3765184f49c52870f35a5fe1c12197f393a12872deef846e5f` |

Zip SHA-256: `38aa370f20567de7cf4960c0e9e6eb1a74467a69e5727f55d1541c3790bf99f8`
<!-- generated:end -->
