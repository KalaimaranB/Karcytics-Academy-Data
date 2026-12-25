# IRE1 knock-down: cell cycle (PI) and proliferation (CFSE) in myeloma cells

AMO1 multiple myeloma cells carrying a doxycycline-inducible shRNA against IRE1 (the "AI" files)
or against XBP1 (the "AX" files). The question in the paper, and in the Academy's case
"Dividing or Dying?": when IRE1 is knocked down and the cells grow more slowly, have they stopped
dividing, or are they dying?

- **Instrument**: BD FACSymphony A1, 2022.
- **Used in**: A6, Functional Assays.
- **Source**: Zuazo-Gaztelu et al. 2025, "A nonenzymatic dependency on inositol-requiring enzyme 1
  controls cancer cell cycle progression and tumor growth", *PLoS Biology* 23:e3003086. Data:
  [Zenodo 14928071](https://doi.org/10.5281/zenodo.14928071) (files for Figures 2A and 2D).
- **Licence**: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

## Files

- **Cell cycle, Figure 2A** (8 files, `Specimen_001_AI_0_001.fcs` to `..._AX_72_008.fcs`):
  each line after 0, 24, 48 and 72 hours of Dox, stained with propidium iodide for DNA content
  (G1, S and G2/M).
- **Proliferation, Figure 2D** (6 files, `Specimen_001_12_001.fcs` to `..._48_002.fcs`): cells
  labelled with CFSE, which halves with every division, read at 12, 24 and 48 hours, two tubes
  each. The record doesn't say which of each pair had Dox.

Channels: FSC and SSC (area, height and width, for doublets), a live/dead channel, CFSE and Time.

## What we changed

Nothing: the file names and contents are the authors' own.

## Cite

Zuazo-Gaztelu I. et al. (2025) *PLoS Biology* 23:e3003086, and the data record,
doi:10.5281/zenodo.14928071.

<!-- generated:start -->
## Download

- **Everything, as one zip** (30.2 MB): [CellCycle_all.zip](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/CellCycle_all.zip).
  It unpacks into a folder named `Karcytics Academy Cell Cycle Files`. Put that folder in your
  Downloads folder and the Academy finds the files there without downloading them.
- **One file at a time**: the table below. The release renames files for the web (spaces and brackets become `_`, and every name starts with `CellCycle_`).

| File | Download | Size | SHA-256 |
| --- | --- | --- | --- |
| Specimen_001_AI_0_001.fcs | [CellCycle_Specimen_001_AI_0_001.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/CellCycle_Specimen_001_AI_0_001.fcs) | 2.8 MB | `1020ef06de47f56650968d51a3a39bc86a0d3b27a2d159d74440a1bdcc8df3e0` |
| Specimen_001_AI_24_002.fcs | [CellCycle_Specimen_001_AI_24_002.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/CellCycle_Specimen_001_AI_24_002.fcs) | 2.8 MB | `4434f864649cee173b600d062625de9f15cc5f0e673a50350aec1842a77993b0` |
| Specimen_001_AI_48_003.fcs | [CellCycle_Specimen_001_AI_48_003.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/CellCycle_Specimen_001_AI_48_003.fcs) | 3.1 MB | `1d93272343ba75dfda6d11e4f6ddd4684754c1f1be0d9311ff4c7ce292ecfa25` |
| Specimen_001_AI_72_004.fcs | [CellCycle_Specimen_001_AI_72_004.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/CellCycle_Specimen_001_AI_72_004.fcs) | 3.6 MB | `597bb0596ab9f815955b77ea50c0dd8ed8181d6766ae61c955f7615536f7d6ae` |
| Specimen_001_AX_0_005.fcs | [CellCycle_Specimen_001_AX_0_005.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/CellCycle_Specimen_001_AX_0_005.fcs) | 2.8 MB | `2c16faab44df16355850d16283dcc71fb715d65894ea62229c3dc1e376aa40af` |
| Specimen_001_AX_24_006.fcs | [CellCycle_Specimen_001_AX_24_006.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/CellCycle_Specimen_001_AX_24_006.fcs) | 2.8 MB | `c4f07d701e0a53e1a7c223b7a77b55075754aa705dc0dd0044bf502d9f511832` |
| Specimen_001_AX_48_007.fcs | [CellCycle_Specimen_001_AX_48_007.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/CellCycle_Specimen_001_AX_48_007.fcs) | 2.8 MB | `9cbf772db3eecbf13b087e44d8f8540ff7506e6fcc6a4476a3eba02f363c5a54` |
| Specimen_001_AX_72_008.fcs | [CellCycle_Specimen_001_AX_72_008.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/CellCycle_Specimen_001_AX_72_008.fcs) | 2.8 MB | `3707f6108d51190efe7b85f199558ad92377c2e33135a563babfc4a738c5b6ff` |
| Specimen_001_12_001.fcs | [CellCycle_Specimen_001_12_001.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/CellCycle_Specimen_001_12_001.fcs) | 1.6 MB | `3a6668107574617605b3629b85b265d5714684e143b7cba5f6baee8ae258cd6d` |
| Specimen_001_12_002.fcs | [CellCycle_Specimen_001_12_002.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/CellCycle_Specimen_001_12_002.fcs) | 1.7 MB | `52e0eae1a65dff4389064a60443930ea85eb1abed78d8a71071e99363814bf36` |
| Specimen_001_24_001.fcs | [CellCycle_Specimen_001_24_001.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/CellCycle_Specimen_001_24_001.fcs) | 1.7 MB | `d060c24a1a6d0a0371392f26be33b3fde90fa527d60e402abb0ed0ce83de7496` |
| Specimen_001_24_002.fcs | [CellCycle_Specimen_001_24_002.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/CellCycle_Specimen_001_24_002.fcs) | 1.7 MB | `3e4acbd8c21f8ec79dbb39657a7f5b461e8fe9f7d4fc524519edb50b6156be2b` |
| Specimen_001_48_001.fcs | [CellCycle_Specimen_001_48_001.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/CellCycle_Specimen_001_48_001.fcs) | 1.7 MB | `8990fad54b82a6bedc42e5743b3dd3f5a1a56bef863bacd62451d6842f72258c` |
| Specimen_001_48_002.fcs | [CellCycle_Specimen_001_48_002.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/CellCycle_Specimen_001_48_002.fcs) | 1.7 MB | `b54dbd81ecb26e372d12b9b9fd205e976dc148447ade8c92d281855b4f38265f` |

Zip SHA-256: `954340d6c381c10094603d437dbb2695dcc4a99a75dc46e2190e87feffee4a01`
<!-- generated:end -->
