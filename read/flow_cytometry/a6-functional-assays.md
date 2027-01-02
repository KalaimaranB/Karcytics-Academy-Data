# A6 · Functional Assays: Dividing or Dying?

A cancer lab's knockdown slows its cells. Fit the cell cycle from DNA content and count divisions with CFSE to find out whether the cells stopped or died, and which gene is responsible.

About 45 minutes. Licence: CC BY 4.0, Karcytics.

Written with AI. Not verified yet.

<details><summary>The result, in one picture (gives away the answer)</summary>

![Figure](../../modules/flow_cytometry/courses/a6-functional-assays/images/figure.svg)

</details>

## What it teaches

- DNA content on a linear axis: G0/G1, S, G2/M at twice G1, and sub-G1
- Doublets gated on the DNA dye's own pulse: two G1 nuclei look like one in G2/M
- What a fit can't say: S and G2/M without a G2/M peak, and poor-fit warnings
- Sub-G1 is dying cells and debris, not a phase of the cycle
- Division dyes halve with each division; the undivided control sets generation 0

## Data

- [ire1-cell-cycle](../../datasets/ire1-cell-cycle.md)

## The lesson

### 1. The case 🧫

A myeloma lab has a puzzle. Their cancer cells carry an shRNA against **IRE1**, a stress sensor in the endoplasmic reticulum, that switches on with the drug **doxycycline (Dox)**. With Dox, the cells grow more slowly.

Two questions:
- **Dividing or dying?** Did the cells stop dividing, or are they dying?
- **IRE1 or XBP1?** IRE1's best-known job is to cut the message for **XBP1**. A second line carries an shRNA against XBP1 instead. Does it do the same?

The files are the lab's own, shared with their paper (Zuazo-Gaztelu et al. 2025, *PLoS Biology*).

**Question.** Warm-up from F1 🔁 Two cells stuck together pass the laser as one event. Compared with a single cell, its signal's **area** is...

- About the same
- About twice as large
- Half as large

<details><summary>Answer</summary>

**About twice as large**

Twice the area for about the same height. Keep that in mind: a DNA stain makes two stuck-together cells look like one cell with twice the DNA.

</details>

**Question.** Warm-up from F1 🔁 What does a **group** decide?

- Which plots are coloured alike
- Which compensation matrix is used
- Which samples a new gate is copied to

<details><summary>Answer</summary>

**Which samples a new gate is copied to**

A gate drawn on one sample is copied to the others in its group. Today's files hold two experiments, and they'll need separate groups.

</details>

**Predict.** Your prediction 🔮 A cell copies its DNA in S phase, then divides after G2/M. If knocking down IRE1 stops cells dividing, where would most of them pile up?

- In G0/G1, before copying their DNA
- In S, halfway through copying
- In G2/M, with their DNA copied
- Nowhere in particular

<details><summary>Answer</summary>

We'll check it against the fit in Chapter 4.

</details>

What's in the 14 files 🗂️

**8 DNA-content tubes**, stained with **PI**, run in April 2023:
- **AI** = the shIRE1 cells, **AX** = the shXBP1 cells
- the number is **hours on Dox**: 0 (no Dox), 24, 48 and 72

**6 division tubes**, stained with **CFSE**, run in September 2022: two tubes each at **12**, **24** and **48 hours**.

Two experiments, months apart, with different dyes.

### 2. Set-up 🏷️ Each PI tube carries **one dye**, just like a single-stain control. Is that what they are here?

**Question.** 

- Yes: PI is the only dye
- Yes, for the 0 h tubes
- No: every tube here is a sample to analyse

<details><summary>Answer</summary>

**No: every tube here is a sample to analyse**

A role says what a tube is for, not how many dyes it holds. Every PI tube is a sample whose DNA we measure, and with one dye there is nothing to compensate.

</details>

**In AruFlow.** Give all 14 tubes the role **Full Panel**: **Roles & Groups → 🏷️ Bulk Assign Roles…** sets them in one go, or set each tube's **Role** cell.

Two experiments, two groups 📁

In F1 you met groups. These two runs have different dyes and different scatter, so a gate drawn on a PI tube must not be copied to the CFSE tubes.

You don't have to sort them by hand: each file records the experiment it came from, in its **Experiment** keyword.

**In AruFlow.** Click **+ Column** and tick **Experiment** to show the keyword. Then open **+ Column** again and click **Make Groups by Experiment**.

Two groups ✅

They're named after the experiments: **…17042023…** holds the 8 PI tubes (17 April 2023), **…010922…** the 6 CFSE tubes (1 September 2022).

A keyword the cytometer saved did the sorting: one reason to name experiments and tubes carefully when you acquire.

### 3. Reading DNA content 🧬

**PI** binds DNA in proportion to how much there is. In a cell-cycle stain the cells are fixed and their RNA digested, so DNA is all PI sees, and its brightness counts DNA:
- **G0/G1**: one copy of the genome, the tallest peak
- **S**: partway through copying, between the peaks
- **G2/M**: two copies, twice as bright
- **sub-G1**: less than one copy: broken DNA of dying cells, and debris

Because *twice* matters, DNA is read on a **linear** scale, not a log one.

**Question.** On a linear PI-A axis, the G0/G1 peak sits at about 45,000. Where should the G2/M peak sit?

- About 46,000, just above it
- About 450,000
- About 90,000

<details><summary>Answer</summary>

**About 90,000**

Twice G1. The fit reports it as G2/G1: close to 2 when the channel is linear and on scale. A value far from 2 is a sign the set-up is off.

</details>

**In AruFlow.** Click the **Gating** tab at the top.

**In AruFlow.** In the **Groups** panel, click the April 2023 group, **…17042023…**.

**In AruFlow.** Double-click **AI_0_001** in the Sample List: shIRE1 cells with no Dox, our baseline.

**In AruFlow.** Your turn ✍️

You drew **Cells** in F1. Do it again here: on **FSC-A × SSC-A**, draw a gate around the cells and leave the debris in the bottom-left corner out. Name it **Cells**.

Auto-Copy gives it to every PI tube in the group.

**Question.** F1 showed the usual singlet gate, on FSC-A × FSC-H. Why does the cell-cycle fit gate doublets on the **PI** pulse instead?

- These files have no FSC-H
- Two stuck G1 nuclei have G2/M's PI area
- Doublets don't matter for DNA

<details><summary>Answer</summary>

**Two stuck G1 nuclei have G2/M's PI area**

Twice the area, as in the warm-up, but a longer pulse for the same height. Comparing PI-A with PI-H or PI-W finds them on the very signal they'd distort.

</details>

### 4. The fit 📈

**In AruFlow.** Click the **Analyses** tab at the top.

**In AruFlow.** Click **Cell Cycle** along the top of the Analyses tab.

The settings 🔧

- **Samples**: the tubes to fit. Tick the 8 PI tubes (the **AI** and **AX** ones).
- **DNA channel**: once they're ticked, Karcytics guesses **PI-A**, the area of the PI pulse.
- **Doublets by**: the same dye's **PI-H** or **PI-W**, as you just reasoned.
- **Model**: **Dean-Jett-Fox** fits G0/G1 and G2/M as bell curves and S as a smooth curve between them.

Check every guess before you fit: PI is also used as a live/dead stain.

**In AruFlow.** Tick the 8 PI tubes, set **Population** to **Cells**, check **PI-A** and a PI doublet channel, and click **Fit**.

The shIRE1 rows 🔎

You predicted: *(your answer)*.

Read the **AI** rows from 0 h to 72 h: **G0/G1** rises from about **58%** to about **80%** within a day of Dox, and **S** falls from about **35%** to under 15%.

The cells pile up **before copying their DNA**: a **G1 arrest**.

**Question.** Now the **AX** rows: shXBP1 cells, 0 to 72 h of Dox. What did knocking down XBP1 do?

- The same G1 arrest
- Almost nothing: G0/G1 stays near 55-60%
- A pile-up in G2/M

<details><summary>Answer</summary>

**Almost nothing: G0/G1 stays near 55-60%**

The shXBP1 cells keep cycling: S stays around 35% at every time point. Losing XBP1 doesn't stop division; losing IRE1 does.

</details>

**Question.** Why does the shXBP1 line matter so much to the lab's conclusion?

- It doubles the number of samples
- It checks the Dox dose was right
- It separates IRE1 itself from its XBP1 output

<details><summary>Answer</summary>

**It separates IRE1 itself from its XBP1 output**

If the arrest came through XBP1, losing XBP1 would arrest the cells too. It didn't, so IRE1 controls the cycle another way. The paper calls it a nonenzymatic dependency on IRE1.

</details>

Read the notes ⚠️

Click the **AI_72_004** row. Its G0/G1 peak has split into two humps, and Karcytics says so under the plot: the model fits it poorly (a high chi-square).

Every row also says there's **no G2/M peak above S**. Late S and G2/M run together, so how they're split depends on the model, not the data. **G0/G1 and sub-G1 are reliable; read S and G2/M together.**

**Question.** The 72 h shIRE1 row reads S = 0%. Can you write "no shIRE1 cells were in S phase at 72 h"?

- No: report G0/G1, and S with G2/M
- Yes: the fit says 0%
- Yes, after switching to Watson

<details><summary>Answer</summary>

**No: report G0/G1, and S with G2/M**

Report what the data holds: G0/G1 near 80% at every Dox time point. The paper's own fits agree with Karcytics' to within 4 points on G0/G1.

</details>

**Question.** Sub-G1 is a few percent in most rows. Is sub-G1 a phase of the cell cycle?

- Yes: cells resting before G1
- No: it's broken DNA from dying cells, and debris
- Yes: it's where doublets go

<details><summary>Answer</summary>

**No: it's broken DNA from dying cells, and debris**

Sub-G1 counts death, not a phase. It stays low here, so these cells mostly stop rather than die. But it depends on the gate: the paper's tighter gates found about 7% at 72 h.

</details>

### 5. Division 🫧

A DNA stain shows where cells are *now*. A **division dye** shows how many times they *have* divided.

**CFSE** sticks to the proteins inside a cell. When the cell divides, each daughter gets half, so every generation is **half as bright**. On a log scale the generations are peaks an equal step apart, counted from the brightness of cells that haven't divided yet: the **undivided control**.

**Question.** Which CFSE tube should be brighter: the one at 12 hours or the one at 48 hours?

- 48 hours: more time to take up dye
- 12 hours: fewer divisions have halved it
- Both the same

<details><summary>Answer</summary>

**12 hours: fewer divisions have halved it**

So the 12 h tube is the best undivided control here: same cells, same stain, least divided.

</details>

**In AruFlow.** Your turn ✍️

The CFSE tubes need a **Cells** gate of their own. On the **Gating** tab, view the September 2022 group (**…010922…**), open a CFSE tube and draw **Cells**: their scatter sits lower than the PI tubes'.

**In AruFlow.** Your turn again 📈

Open **Analyses → Proliferation** and fit the 6 CFSE tubes (the ones without AI or AX in their names) on **Cells**, with the **CFSE** channel. Choose the **Undivided control** yourself, and check Karcytics' guess.

Divisions counted 🔢

At **24 h** about a third of the cells have divided; at **48 h**, about 75-80%, about two divisions on average.

The notes say the **generations overlap**. A cell line divides out of step, so its peaks blur into one broad peak that slides down. Report **Divided %** and the **Division index**, which stay steady; the share in each generation is only an estimate.

**Question.** The two 48 h tubes differ: about 82% against 73% divided. One had Dox, one didn't. Which had Dox?

- The 73% tube: knockdown slows division
- The 82% tube
- You can't tell: the files don't record it

<details><summary>Answer</summary>

**You can't tell: the files don't record it**

The tube names are 48_001 and 48_002 and no keyword names the condition. Data can't label itself: name every tube, or record its condition, when you acquire.

</details>

Case closed 🧾

**Dividing or dying?** Mostly not dividing. shIRE1 cells pile up in **G0/G1** within a day of Dox, S empties, and sub-G1 stays low.

**IRE1 or XBP1?** IRE1. The shXBP1 cells keep cycling, so IRE1 holds the cycle through something other than XBP1: the paper's headline finding.

What you'd still want: replicates (the lab ran three), a death assay such as Annexin V, and labelled CFSE tubes.

**In AruFlow.** Save your work: click **⚠️ Save Workspace** at the top right.

Functional Assays complete — you're a **Cell Cycle Analyst**! 🏆

You fitted DNA content, read what a fit can and can't say, and counted divisions. The Academy map shows what's next.
