# IPTG induction series: an E. coli GFP dose response on three days

*E. coli* carrying pJS102, with GFP under the lac repressor, induced with ten IPTG doses from 0
to 1250 µM, plus the same cells with pZH501, which has no GFP. Repeated on three days. The
question in the Academy's case "IPTG Series": is the switch a dimmer, where every cell brightens
together, or a toggle, where cells flip from off to on?

- **Instrument**: Bio-Rad S3 cell sorter, 20, 24 and 26 December 2018. GFP is in FL1.
- **Used in**: C3, Induction Series.
- **Source**: Silva, Lopes, Grilo & Hensel 2019, "Plasmids for independently tunable, low-noise
  gene expression", *mSphere* 4:e00340-19. Data:
  [Zenodo 2671633](https://doi.org/10.5281/zenodo.2671633) (Supplementary File S2, version 2).
- **Licence**: MIT (see [LICENSE.md](../LICENSE.md)).

## Files

33 files: for each day (`Day1`, `Day2`, `Day3`), pJS102 at 0, 2, 4.5, 10, 22.4, 50, 111.8, 250,
559 and 1250 µM IPTG (`Day2_pJS102_4.5uM.fcs`), and pZH501 (`Day2_pZH501_noGFP.fcs`). The
authors label pZH501's files "1 nM ATc": it has no GFP to induce, so it is the autofluorescence
control.

Channels: FSC, SSC and FL1 to FL4 (height, area and width), Time and Sort.

## What we changed

The record is one 218 MB zip. We keep these 33 files, unchanged, under names that give the day,
the plasmid and the dose (`181224 FCS Data/pJS102_4.5_uM_IPTG.fcs` is saved as
`Day2_pJS102_4.5uM.fcs`). The table at the end gives each file's path in the zip.

## Cite

Silva J.P.N., Lopes S.V., Grilo D.J. & Hensel Z. (2019) *mSphere* 4:e00340-19, and the data
record, doi:10.5281/zenodo.2671633.

<!-- generated:start -->
## Download

- **Everything, as one zip** (47.3 MB): [Induction_all.zip](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_all.zip).
  It unpacks into a folder named `Karcytics Academy Induction Files`. Put that folder in your
  Downloads folder and the Academy finds the files there without downloading them.
- **One file at a time**: the table below. The release renames files for the web (spaces and brackets become `_`, and every name starts with `Induction_`).

| File | Download | Size | SHA-256 |
| --- | --- | --- | --- |
| Day1_pJS102_0uM.fcs | [Induction_Day1_pJS102_0uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day1_pJS102_0uM.fcs) | 2.6 MB | `8a32c8e0b9402f1416c84f0998473038d3521f47822b913e8fab6a3ed2245ba5` |
| Day1_pJS102_2uM.fcs | [Induction_Day1_pJS102_2uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day1_pJS102_2uM.fcs) | 2.6 MB | `7800ae0277d274303bed322d40c0aaa0318cc4be207e820303eda09fdbbd7686` |
| Day1_pJS102_4.5uM.fcs | [Induction_Day1_pJS102_4.5uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day1_pJS102_4.5uM.fcs) | 2.6 MB | `b6c20830a2cb2edff0cc940f86e69a45415a83185aaa62759c7f0c1ac9096520` |
| Day1_pJS102_10uM.fcs | [Induction_Day1_pJS102_10uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day1_pJS102_10uM.fcs) | 2.6 MB | `bf311cb311516f6bd7d345ae094c9aaef5bec9f407f9cfb75cf1b0449b54f5bb` |
| Day1_pJS102_22.4uM.fcs | [Induction_Day1_pJS102_22.4uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day1_pJS102_22.4uM.fcs) | 2.6 MB | `4b3960148df7e988f7ad7e9d8f8255033b9068d4780ee946ee6fb0e911171f00` |
| Day1_pJS102_50uM.fcs | [Induction_Day1_pJS102_50uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day1_pJS102_50uM.fcs) | 2.6 MB | `f52421c750e125a98716a2c2c992de732ae604a6af31e2d3bc4ab0cb257a6ba7` |
| Day1_pJS102_111.8uM.fcs | [Induction_Day1_pJS102_111.8uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day1_pJS102_111.8uM.fcs) | 2.6 MB | `2e023ca844c2770cd645bb1fb25e28eaeb361b0592420ccda2fa589e26a2c1b2` |
| Day1_pJS102_250uM.fcs | [Induction_Day1_pJS102_250uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day1_pJS102_250uM.fcs) | 2.6 MB | `3817e058dd88ddbc07e90718c8efc5e0dd83f880d565d3f4844623ed31e10161` |
| Day1_pJS102_559uM.fcs | [Induction_Day1_pJS102_559uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day1_pJS102_559uM.fcs) | 2.6 MB | `c90f60ef1dcc2561b7068d4cf265e2eb3097f74ecfe8bd46f6759cec5e8509d8` |
| Day1_pJS102_1250uM.fcs | [Induction_Day1_pJS102_1250uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day1_pJS102_1250uM.fcs) | 2.6 MB | `cd95bf3dea0dc0d86351ad8eaeb03af3ff56cbf50717282d239f9291ead14558` |
| Day1_pZH501_noGFP.fcs | [Induction_Day1_pZH501_noGFP.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day1_pZH501_noGFP.fcs) | 2.6 MB | `da19c9d75ce059ec67d84b0439866a28b9da11a7c5e949be506c4382002c7b86` |
| Day2_pJS102_0uM.fcs | [Induction_Day2_pJS102_0uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day2_pJS102_0uM.fcs) | 2.6 MB | `aea424e986663f917961fb9d09abe370760805c74a9856e9b8786a1c7bd99546` |
| Day2_pJS102_2uM.fcs | [Induction_Day2_pJS102_2uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day2_pJS102_2uM.fcs) | 2.6 MB | `6a22df741ab7e168938800ddb7760982b02c53465dccebb7291d5d90254e0c73` |
| Day2_pJS102_4.5uM.fcs | [Induction_Day2_pJS102_4.5uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day2_pJS102_4.5uM.fcs) | 2.6 MB | `bf74b828856ba81c937a9756a60c2f2d02f5697cae8db6795cb9df8eb5f889ba` |
| Day2_pJS102_10uM.fcs | [Induction_Day2_pJS102_10uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day2_pJS102_10uM.fcs) | 2.6 MB | `7ae5ffd8dffe3050fac4a48f61365527ab9e78898ed5727c4ce5aee221752e94` |
| Day2_pJS102_22.4uM.fcs | [Induction_Day2_pJS102_22.4uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day2_pJS102_22.4uM.fcs) | 2.6 MB | `9787c13a69058df0707ab6c96d08c35f902a0dca8e02992a724be858bb020f3f` |
| Day2_pJS102_50uM.fcs | [Induction_Day2_pJS102_50uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day2_pJS102_50uM.fcs) | 2.6 MB | `d9a883c87cc409522484f5cc01abc3492743a777e6f80d4e210b60d6059a8105` |
| Day2_pJS102_111.8uM.fcs | [Induction_Day2_pJS102_111.8uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day2_pJS102_111.8uM.fcs) | 2.6 MB | `d9f1a99c42898e968035c00873a0acc2c1e2bbb20a74e05ac011f7251c5e8bc0` |
| Day2_pJS102_250uM.fcs | [Induction_Day2_pJS102_250uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day2_pJS102_250uM.fcs) | 2.6 MB | `49cbb75c4fb9f544090ae77c9440affbe30ccf56a4a9ac5e9bb79da5a8754dc6` |
| Day2_pJS102_559uM.fcs | [Induction_Day2_pJS102_559uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day2_pJS102_559uM.fcs) | 2.6 MB | `073aad75317ac1f742911642ca90c3834d6387520a5ba39c376e6a960f751bad` |
| Day2_pJS102_1250uM.fcs | [Induction_Day2_pJS102_1250uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day2_pJS102_1250uM.fcs) | 2.6 MB | `a4b4a6fa96ec139d9c9317b1b5380aa54d342bb492560deaca624edade1acbc5` |
| Day2_pZH501_noGFP.fcs | [Induction_Day2_pZH501_noGFP.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day2_pZH501_noGFP.fcs) | 2.6 MB | `7972b1db5ad8a35d19c1e050a59dfafeabca4520fb87c1a5c309a8fae6e9b1df` |
| Day3_pJS102_0uM.fcs | [Induction_Day3_pJS102_0uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day3_pJS102_0uM.fcs) | 2.6 MB | `7b8e03ddd78c52fe967a3356638c8a558a45029e6e56fdf52561898011ee1067` |
| Day3_pJS102_2uM.fcs | [Induction_Day3_pJS102_2uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day3_pJS102_2uM.fcs) | 2.6 MB | `d316472a5d0f8ff9ac670e471f36aa24437bbbbbaba8ad94f1946964eae150f8` |
| Day3_pJS102_4.5uM.fcs | [Induction_Day3_pJS102_4.5uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day3_pJS102_4.5uM.fcs) | 2.6 MB | `9eac4d964679385897b26506fca98307e6f69d63f16a577048eb95d7cf28fd2e` |
| Day3_pJS102_10uM.fcs | [Induction_Day3_pJS102_10uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day3_pJS102_10uM.fcs) | 2.6 MB | `02ed8399abeafcd8c7a86927b5149b043fa35dd75bfc337235d339c462ece12e` |
| Day3_pJS102_22.4uM.fcs | [Induction_Day3_pJS102_22.4uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day3_pJS102_22.4uM.fcs) | 2.6 MB | `3a8be8e378933ee5362c995697088b02f581ebffae964df08fd24c0cc372dd2b` |
| Day3_pJS102_50uM.fcs | [Induction_Day3_pJS102_50uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day3_pJS102_50uM.fcs) | 2.6 MB | `09c2b3513dce1131de9b5b825147f08ea0a2ee339d0206c4cd872510137f5661` |
| Day3_pJS102_111.8uM.fcs | [Induction_Day3_pJS102_111.8uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day3_pJS102_111.8uM.fcs) | 2.6 MB | `636d99041213cda2bdb5c1d23f0620c01a6750aeddf2daaa3843792639d4fe6a` |
| Day3_pJS102_250uM.fcs | [Induction_Day3_pJS102_250uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day3_pJS102_250uM.fcs) | 2.6 MB | `65ce184d952561a485ead6428f5276c43ae5135d33a56c7bec00c22b91b6217f` |
| Day3_pJS102_559uM.fcs | [Induction_Day3_pJS102_559uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day3_pJS102_559uM.fcs) | 2.6 MB | `ba3c9ac9f082a04b3a8186a3a716c192c1ba5893bcb8fa92cb681d7e805074a6` |
| Day3_pJS102_1250uM.fcs | [Induction_Day3_pJS102_1250uM.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day3_pJS102_1250uM.fcs) | 2.6 MB | `058a422da0571221d131ce2bd331e388e7206fcd8410fa8c6a2a5da3b4ab16b9` |
| Day3_pZH501_noGFP.fcs | [Induction_Day3_pZH501_noGFP.fcs](https://github.com/KalaimaranB/Karcytics-Academy-Data/releases/download/data/Induction_Day3_pZH501_noGFP.fcs) | 2.6 MB | `9f1816e7ba4c4c18b7a89f05a6bc06da9730db2fe722dde62fc6d71a7b98bc6e` |

Zip SHA-256: `02fad04563916a7300c655da5a11a8f5e8cc8b43cb00c285592ec2da5fac592f`

## Where each file came from

Each file is copied unchanged out of the [source record's zip](https://zenodo.org/records/2671633/files/Supplementary%20File%20S2%20version%202.zip?download=1) (SHA-256 `7f4320be9cdaa901901650319de6a11422b5ea7d290d988b274b408dea8191b6`) and saved under a shorter name.

| File | Path inside the source zip |
| --- | --- |
| Day1_pJS102_0uM.fcs | `data/DG FCS Data/181220 FCS Data/pJS102_0_uM_IPTG.fcs` |
| Day1_pJS102_2uM.fcs | `data/DG FCS Data/181220 FCS Data/pJS102_2_uM_IPTG.fcs` |
| Day1_pJS102_4.5uM.fcs | `data/DG FCS Data/181220 FCS Data/pJS102_4.5_uM_IPTG.fcs` |
| Day1_pJS102_10uM.fcs | `data/DG FCS Data/181220 FCS Data/pJS102_10_uM_IPTG.fcs` |
| Day1_pJS102_22.4uM.fcs | `data/DG FCS Data/181220 FCS Data/pJS102_22.4_uM_IPTG.fcs` |
| Day1_pJS102_50uM.fcs | `data/DG FCS Data/181220 FCS Data/pJS102_50_uM_IPTG.fcs` |
| Day1_pJS102_111.8uM.fcs | `data/DG FCS Data/181220 FCS Data/pJS102_111.8_uM_IPTG.fcs` |
| Day1_pJS102_250uM.fcs | `data/DG FCS Data/181220 FCS Data/pJS102_250_uM_IPTG.fcs` |
| Day1_pJS102_559uM.fcs | `data/DG FCS Data/181220 FCS Data/pJS102_559_uM_IPTG.fcs` |
| Day1_pJS102_1250uM.fcs | `data/DG FCS Data/181220 FCS Data/pJS102_1250_uM_IPTG.fcs` |
| Day1_pZH501_noGFP.fcs | `data/DG FCS Data/181220 FCS Data/pZH501_1_nM_ATc.fcs` |
| Day2_pJS102_0uM.fcs | `data/DG FCS Data/181224 FCS Data/pJS102_0_uM_IPTG.fcs` |
| Day2_pJS102_2uM.fcs | `data/DG FCS Data/181224 FCS Data/pJS102_2_uM_IPTG.fcs` |
| Day2_pJS102_4.5uM.fcs | `data/DG FCS Data/181224 FCS Data/pJS102_4.5_uM_IPTG.fcs` |
| Day2_pJS102_10uM.fcs | `data/DG FCS Data/181224 FCS Data/pJS102_10_uM_IPTG.fcs` |
| Day2_pJS102_22.4uM.fcs | `data/DG FCS Data/181224 FCS Data/pJS102_22.4_uM_IPTG.fcs` |
| Day2_pJS102_50uM.fcs | `data/DG FCS Data/181224 FCS Data/pJS102_50_uM_IPTG.fcs` |
| Day2_pJS102_111.8uM.fcs | `data/DG FCS Data/181224 FCS Data/pJS102_111.8_uM_IPTG.fcs` |
| Day2_pJS102_250uM.fcs | `data/DG FCS Data/181224 FCS Data/pJS102_250_uM_IPTG.fcs` |
| Day2_pJS102_559uM.fcs | `data/DG FCS Data/181224 FCS Data/pJS102_559_uM_IPTG.fcs` |
| Day2_pJS102_1250uM.fcs | `data/DG FCS Data/181224 FCS Data/pJS102_1250_uM_IPTG.fcs` |
| Day2_pZH501_noGFP.fcs | `data/DG FCS Data/181224 FCS Data/pZH501_1_nM_ATc.fcs` |
| Day3_pJS102_0uM.fcs | `data/DG FCS Data/181226 FCS Data/pJS102_0_uM_IPTG.fcs` |
| Day3_pJS102_2uM.fcs | `data/DG FCS Data/181226 FCS Data/pJS102_2_uM_IPTG.fcs` |
| Day3_pJS102_4.5uM.fcs | `data/DG FCS Data/181226 FCS Data/pJS102_4.5_uM_IPTG.fcs` |
| Day3_pJS102_10uM.fcs | `data/DG FCS Data/181226 FCS Data/pJS102_10_uM_IPTG.fcs` |
| Day3_pJS102_22.4uM.fcs | `data/DG FCS Data/181226 FCS Data/pJS102_22.4_uM_IPTG.fcs` |
| Day3_pJS102_50uM.fcs | `data/DG FCS Data/181226 FCS Data/pJS102_50_uM_IPTG.fcs` |
| Day3_pJS102_111.8uM.fcs | `data/DG FCS Data/181226 FCS Data/pJS102_111.8_uM_IPTG.fcs` |
| Day3_pJS102_250uM.fcs | `data/DG FCS Data/181226 FCS Data/pJS102_250_uM_IPTG.fcs` |
| Day3_pJS102_559uM.fcs | `data/DG FCS Data/181226 FCS Data/pJS102_559_uM_IPTG.fcs` |
| Day3_pJS102_1250uM.fcs | `data/DG FCS Data/181226 FCS Data/pJS102_1250_uM_IPTG.fcs` |
| Day3_pZH501_noGFP.fcs | `data/DG FCS Data/181226 FCS Data/pZH501_1_nM_ATc.fcs` |
<!-- generated:end -->
