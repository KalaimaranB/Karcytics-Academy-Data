# Tongue tumour: a 26-dye spectral panel with references, FMOs and three tumours

Mouse epithelial (tongue) tumours stained with a 26-colour spectral panel designed to use the
cells' own autofluorescence, with single-stain bead references for every dye, unstained cells,
fluorescence-minus-one (FMO) controls and three stained tumours. The questions in the Academy's
case "Tongue Tumour": can 26 dyes be told apart on 64 detectors, where does the tumour's own glow
hide, and which immune cells infiltrate each tumour?

- **Instrument**: Cytek Aurora, five lasers, 64 fluorescence detectors, 2026.
- **Used in**: B1, More Detectors Than Dyes, and B3, Honest Negatives.
- **Source**: Petti L., Djebbour H., Cazareth J. & Anjuère F. (Université Côte d'Azur, IPMC),
  "OMIP-XX: A 26-color spectral flow cytometry panel integrating intrinsic cell
  autofluorescence for the comprehensive characterization of mouse epithelial tumor immune
  microenvironment and draining lymph nodes". Data:
  [Zenodo 23265727](https://doi.org/10.5281/zenodo.23265727), "Flow cytometry dataset for OMIP
  publication_Petti".
- **Licence**: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

## Files

- **25 bead references** (`APC (Beads).fcs` and so on): one dye each, every event kept.
- **Cell references**: `FVS440UV (Cells).fcs` (the viability dye, which is stained on cells)
  and `Unstained (Cells).fcs`, its negative.
- **Tumours**: `Tumour 2 Full stain.fcs` and `Tumour 2 Unstained.fcs`, then
  `Tumour 4 Full stain.fcs` and `Tumour 7 Full stain.fcs`.
- **Seven FMOs** for the markers the course's gates use: B220 BV510, CD11b PerCP-Cy5.5,
  CD3 BV786, CD4 BUV805, CD45 PerCP, CD8 BV480 and SiglecF BV750
  (`Tumour FMO CD45 PerCP.fcs` and so on).

## What we changed

The record is one 7.2 GB zip. We keep these 38 files and cut the cell files down by events,
taken evenly through each file so their time order is kept:

| Files | Events kept |
| --- | --- |
| Bead references | all |
| FVS440UV (Cells), Unstained (Cells) | 60,000 |
| Tumour 2 Unstained, each FMO | 100,000 |
| Tumours 2, 4 and 7, Full stain | 150,000 |

Every text keyword the instrument wrote is kept, and each file's `$COMMENT` says how many of
its events were kept. We checked the copy against the full files with Karcytics' unmixing:
the same 26 spectra, the same panel checks, the same FMO decisions and the same populations. At
100,000 events the FMOs keep every decision the full files give; at 60,000 one of them changes.

[`scripts/tongue_tumour_subset.py`](../scripts/tongue_tumour_subset.py) makes these files from
the full ones. With flowio 1.3.0 it reproduces them byte for byte.

## Cite

The data record, doi:10.5281/zenodo.23265727 (Petti, Djebbour, Cazareth & Anjuère), and the
OMIP paper when it is published. Say that you used an event-subsampled copy.

<!-- generated:start -->
## Download

- **Everything, as one zip** (393.7 MB): [Spectral_all.zip](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_all.zip).
  It unpacks into a folder named `Karcytics Academy Spectral Files`. Put that folder in your
  Downloads folder and the Academy finds the files there without downloading them.
- **One file at a time**: the table below. The release renames files for the web (spaces and brackets become `_`, and every name starts with `Spectral_`).

| File | Download | Size | SHA-256 |
| --- | --- | --- | --- |
| APC (Beads).fcs | [Spectral_APC_Beads.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_APC_Beads.fcs) | 1.4 MB | `1913412affbe7e22090ff0a1e67b004231d385df6fe21051c9e636fd0c4353e2` |
| APC-Fire 750 (Beads).fcs | [Spectral_APC-Fire_750_Beads.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_APC-Fire_750_Beads.fcs) | 1.4 MB | `f126111f1200775f69ea5fbdf545714cd60f646e5782b9e39cc5bd6ce5f41077` |
| Alexa Fluor 700 (Beads).fcs | [Spectral_Alexa_Fluor_700_Beads.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_Alexa_Fluor_700_Beads.fcs) | 1.4 MB | `b77b2b7df4842702cd2fd3d0ed5198365cbf672125df83132ccc04e0a0be5552` |
| BB515 (Beads).fcs | [Spectral_BB515_Beads.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_BB515_Beads.fcs) | 1.4 MB | `292cf549224c87be889dd133a49ad8d2a1eebba66fbb4ae9e3497d06b4929da8` |
| BUV395 (Beads).fcs | [Spectral_BUV395_Beads.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_BUV395_Beads.fcs) | 1.4 MB | `6e08ae8a18d53473a554bd56e478cfc3b8aa9ae594387dad868bbd9408524384` |
| BUV563 (Beads).fcs | [Spectral_BUV563_Beads.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_BUV563_Beads.fcs) | 1.4 MB | `756d7c139258a2060091486726277e241d9390c15e9652ba4f11c39a2eb7b236` |
| BUV661 (Beads).fcs | [Spectral_BUV661_Beads.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_BUV661_Beads.fcs) | 1.4 MB | `4e9bc716fb3b0382df0245ca0326a52c9151b42e8a94dc954a1cd29ecad34bd4` |
| BUV737 (Beads).fcs | [Spectral_BUV737_Beads.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_BUV737_Beads.fcs) | 1.4 MB | `61a56d4b9c78f9ff7af5d7bb259e335b5ed638c163f8a2edc2208d730e1dd8d7` |
| BUV805 (Beads).fcs | [Spectral_BUV805_Beads.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_BUV805_Beads.fcs) | 1.4 MB | `253d6889063ac72579eb1888154cc785c311d5c2c17bee284ef0f246e3e605e1` |
| BV421 (Beads).fcs | [Spectral_BV421_Beads.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_BV421_Beads.fcs) | 1.4 MB | `70b8aabe698a5211b8670958ee7b051ea1aa7e7c7eef88421d1d91db7fa58c63` |
| BV480 (Beads).fcs | [Spectral_BV480_Beads.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_BV480_Beads.fcs) | 1.4 MB | `75b36c8719372eda3a8c1ba56ada4736241f1dfa8cf095ec01254d58545b66e1` |
| BV510 (Beads).fcs | [Spectral_BV510_Beads.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_BV510_Beads.fcs) | 1.4 MB | `d2f8d29aa588e56867d3aff6a82cd3746e178683c5666dec47c24b385c43422f` |
| BV605 (Beads).fcs | [Spectral_BV605_Beads.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_BV605_Beads.fcs) | 1.4 MB | `260dedfa7711b7c775a78dddefb3c93782347ee8e541d1eb17130e9fa767ea7e` |
| BV650 (Beads).fcs | [Spectral_BV650_Beads.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_BV650_Beads.fcs) | 1.4 MB | `a858e9906c4deae01d4dac2bdddb6cc7dedabea6d33e634d99cefd560e5936fb` |
| BV711 (Beads).fcs | [Spectral_BV711_Beads.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_BV711_Beads.fcs) | 1.4 MB | `1fa916d8d929391c40b3748c4583355626dcc35179c1890d019e44243da30d5c` |
| BV750 (Beads).fcs | [Spectral_BV750_Beads.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_BV750_Beads.fcs) | 1.4 MB | `b669915d862fa1ee0a93d51458db207d1d6e4004eb9431802322f212b27e0161` |
| BV786 (Beads).fcs | [Spectral_BV786_Beads.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_BV786_Beads.fcs) | 1.4 MB | `6b7c747bfc1ee7fcccc778bfc6942eee3e5224cffa5315c03663088d6f9941c8` |
| FVS440UV (Cells).fcs | [Spectral_FVS440UV_Cells.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_FVS440UV_Cells.fcs) | 17.1 MB | `527f95962d63d44b0b7a6e3890711c3766fb54627c7fbddfa42fe470d49e1c64` |
| PE (Beads).fcs | [Spectral_PE_Beads.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_PE_Beads.fcs) | 1.4 MB | `35eb4f0ed7b48d0d61d8b2dbf38201cbf5828fbcdbf65ddecf58124cb0a4e55a` |
| PE-CF594 (Beads).fcs | [Spectral_PE-CF594_Beads.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_PE-CF594_Beads.fcs) | 1.4 MB | `f93f9a5ea90699ccb72ea4395523d7c6b35b48fa18cb87bec618ac84929c8a2f` |
| PE-Cy5 (Beads).fcs | [Spectral_PE-Cy5_Beads.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_PE-Cy5_Beads.fcs) | 1.4 MB | `91d29975fbb977ba645cd306e1f3aeedd3e3201f763d0bc0ebea4ff412f42a85` |
| PE-Cy7 (Beads).fcs | [Spectral_PE-Cy7_Beads.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_PE-Cy7_Beads.fcs) | 1.4 MB | `0fcdb98481b2aa94ebb7c0381f5bf472b661d1f13c8462ee143418276fede060` |
| Pacific Blue (Beads).fcs | [Spectral_Pacific_Blue_Beads.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_Pacific_Blue_Beads.fcs) | 1.4 MB | `6c45fa8e80c46fafbafe481a0174caa5495d69ed2e4b96b3b58beefb28e0b68a` |
| PerCP (Beads).fcs | [Spectral_PerCP_Beads.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_PerCP_Beads.fcs) | 1.4 MB | `dddca0cb2519b6c56de9e6d2c8567e2852aa8c48bb9de0c005b6a5e204005948` |
| PerCP-Cy5.5 (Beads).fcs | [Spectral_PerCP-Cy5.5_Beads.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_PerCP-Cy5.5_Beads.fcs) | 1.4 MB | `f938882bb675cbc9953fa3661393239a950b25db396c75079c8b169f47fd4141` |
| PerCP-eFluor 710 (Beads).fcs | [Spectral_PerCP-eFluor_710_Beads.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_PerCP-eFluor_710_Beads.fcs) | 1.4 MB | `ff9e31fa64be4ad9698fd2615b797c8a781b52bab92155979b9f0961c8183f89` |
| Tumour 2 Full stain.fcs | [Spectral_Tumour_2_Full_stain.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_Tumour_2_Full_stain.fcs) | 42.6 MB | `150aff53f051d9e81f1e8a6862cb3a590c3ba11dfddf971d577648f20b2d9cff` |
| Tumour 2 Unstained.fcs | [Spectral_Tumour_2_Unstained.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_Tumour_2_Unstained.fcs) | 28.4 MB | `bc5c139939f582f8aee00e2000d90ae3dcbda0dd4881395ee6a281671d2c40e1` |
| Unstained (Cells).fcs | [Spectral_Unstained_Cells.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_Unstained_Cells.fcs) | 17.1 MB | `e981a62a5927d1b88a90cb44b4579d58ff9db7e13af1a9e9def2e2c723db4777` |
| Tumour 4 Full stain.fcs | [Spectral_Tumour_4_Full_stain.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_Tumour_4_Full_stain.fcs) | 42.6 MB | `80e79fc1d6da9fcc0a7c174702832cca02391889bb78da20574c5f6986c8ef5e` |
| Tumour 7 Full stain.fcs | [Spectral_Tumour_7_Full_stain.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_Tumour_7_Full_stain.fcs) | 42.6 MB | `f2ec16bd398e83ec88e7645fccf5bc47a7f78f8d90baeda3d5a0d0868a09a0df` |
| Tumour FMO B220 BV510.fcs | [Spectral_Tumour_FMO_B220_BV510.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_Tumour_FMO_B220_BV510.fcs) | 28.4 MB | `1a7e78ef82158d2cda457e6f18fc47924405a195cbe2bdff8d9ce0c070e5c242` |
| Tumour FMO CD11b PerCP-Cy5.5.fcs | [Spectral_Tumour_FMO_CD11b_PerCP-Cy5.5.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_Tumour_FMO_CD11b_PerCP-Cy5.5.fcs) | 28.4 MB | `3b4138623e2da8813b32dd843acc20b0bcc8ea7527884f55e40a2e2b30a90b36` |
| Tumour FMO CD3 BV786.fcs | [Spectral_Tumour_FMO_CD3_BV786.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_Tumour_FMO_CD3_BV786.fcs) | 28.4 MB | `73169b121fad8a913115862f64107083d35f2d12d4712bc57377341092f71abe` |
| Tumour FMO CD4 BUV805.fcs | [Spectral_Tumour_FMO_CD4_BUV805.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_Tumour_FMO_CD4_BUV805.fcs) | 28.4 MB | `986071d7c334123dddeb214ac7a3a44b62a99de93f1d27af7d5efe0bef822c13` |
| Tumour FMO CD45 PerCP.fcs | [Spectral_Tumour_FMO_CD45_PerCP.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_Tumour_FMO_CD45_PerCP.fcs) | 28.4 MB | `879542632b2d3b03bf3180bf0a0d64b986771182c38506803361e951d8abb858` |
| Tumour FMO CD8 BV480.fcs | [Spectral_Tumour_FMO_CD8_BV480.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_Tumour_FMO_CD8_BV480.fcs) | 28.4 MB | `719b24248ced95cdb0f251d945b96e5e922513909d922a94b2e82a557c761506` |
| Tumour FMO SiglecF BV750.fcs | [Spectral_Tumour_FMO_SiglecF_BV750.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Spectral_Tumour_FMO_SiglecF_BV750.fcs) | 28.4 MB | `315eacf322fb6cb985ce68fd0df52cda66db7eea098050d217e5467946b900d3` |

Zip SHA-256: `388caef9be64c5edbc07ce9367f7714bbb98dcc7f7a3e66e16f318a113190a36`
<!-- generated:end -->
