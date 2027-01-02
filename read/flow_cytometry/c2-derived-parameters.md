# C2 · Derived Parameters for Circuits

Test a common correction instead of trusting it: read GFP's slope against cell size, build a ratio and a formula of your own, and see from the CVs how much of the spread is size.

About 40 minutes. Licence: CC BY 4.0, Karcytics.

Written with AI. Not verified yet.

<details><summary>The result, in one picture (gives away the answer)</summary>

![Figure](../../modules/flow_cytometry/courses/c2-derived-parameters/images/figure.svg)

</details>

## What it teaches

- Amount, not concentration: a bigger cell holds more GFP
- Reading a slope on log × log: 1 is in proportion, 0 is no link
- Why GFP ÷ SSC overcorrects when the slope is under 1, and dividing by just enough
- A ratio carries the noise of both its parts
- Cell-to-cell noise is real biology, and size explains little of it

## Data

- [flopr-promoters](../../datasets/flopr-promoters.md)

## The lesson

### 1. The case 📏

The student team from C1 is back with **pMed**, the middle promoter. Every cell carries the same DNA, yet their GFP spreads over a tenfold range.

A labmate has a fix: *"Bigger cells make more of everything. Divide each cell's GFP by its side scatter and the noise goes away."* It's common advice. Before the team takes it, they test it.

Two questions: **how much of the spread is cell size**, and **does dividing by side scatter take it out?**

**Question.** Warm-up from C1 🔁 You put bacteria on **log** axes. On a log axis, a cell twice as bright as another sits...

- Twice as far from zero
- The same distance to the right, wherever the two are
- On top of it: log hides small differences

<details><summary>Answer</summary>

**The same distance to the right, wherever the two are**

On log, 100 to 200 and 10,000 to 20,000 are the same step. That's why a straight line on log × log means one thing grows as a power of the other.

</details>

Size and a reporter 🧫

- **Amount, not concentration.** A cytometer reads how much GFP a cell holds. A cell twice the size, at the same concentration, holds twice the GFP.
- **Side scatter** grows with a bacterium's size and contents, so it stands in for size. It is not a ruler: it has its own noise.
- **Reading the slope** on log × log: GFP against SSC at **slope 1** means GFP in proportion to size. **Slope 0** means size makes no difference. Dividing by SSC is the right fix only when the slope is 1.

**Predict.** Your prediction 🔮 For pMed, what slope will GFP against side scatter have?

- About 1: GFP in proportion to size
- Between 0 and 1: bigger cells hold more, but less than in proportion
- About 0: size makes no difference
- Not sure yet

<details><summary>Answer</summary>

You'll fit it in Chapter 3.

</details>

**Predict.** Your prediction 🔮 Divide every pMed cell's GFP by its side scatter. What happens to the spread (the CV)?

- It shrinks a lot: size was most of it
- It shrinks a little
- It stays about the same
- It grows
- Not sure yet

<details><summary>Answer</summary>

You'll measure it in Chapter 5.

</details>

**In AruFlow.** The two gates from C1, again 🔁

Click the **Gating** tab, then double-click **pNeg_1** in the Sample List.

**In AruFlow.** Put **FSC-A × SSC-A** on **Log** (⚙ Transforms, both tabs) and draw a **Polygon** named **Bacteria** around the main cloud.

Leave room up and to the right: pStrong's bright cells are bigger than pNeg's, and this gate must keep them.

**In AruFlow.** Now singlets: double-click **Bacteria** in pNeg_1's gating hierarchy, put **SSC-A × SSC-H** on Log, and draw a **Polygon** named **Singlets** along the diagonal, leaving out the events below it.

### 3. The trend 📈

**In AruFlow.** Click the **Gating** tab at the top.

**In AruFlow.** Double-click **pMed_1** in the Sample List, then double-click **Singlets** in its gating hierarchy: single cells only, so a clump's doubled signal can't fake a big, bright cell.

**In AruFlow.** Set **X** to **SSC-A** (size) and **Y** to **BL1-H** (GFP), both on **Log** (⚙ Transforms).

**Question.** The cloud leans up to the right. Which reading fits?

- Cells with more side scatter tend to hold more GFP
- GFP's light leaks into the side-scatter detector
- The detectors saturate at the top

<details><summary>Answer</summary>

**Cells with more side scatter tend to hold more GFP**

Bigger cells hold more of everything, GFP included. The question is how much more, and that's the slope.

</details>

Your trend

Put a line through your pMed_1 Singlets, on log × log, and note its slope. Bigger cells hold more GFP, but on these files less than in proportion: the slope sits between 0 and 1. And the cloud is wide, so size explains little of the spread.

You predicted: **(your answer)**.

### 4. Dividing ➗

A **derived parameter** (ƒ) is a new number Karcytics works out for every cell from its channels. It acts like a real detector: plot it, gate on it, take statistics on it.

The labmate's fix is one: GFP ÷ SSC, cell by cell. Build it and see.

**In AruFlow.** Click **ƒ New Derived** on the Gating ribbon.

**In AruFlow.** Build the ratio ➗

- **Start from:** Ratio A ÷ B
- **A:** BL1-H, the reporter, on top
- **B:** SSC-A, the size proxy, underneath

The formula fills in as **[BL1-H] / [SSC-A]**. Keep the name and click **Save**.

**In AruFlow.** Close the Derived Parameters window (**Close**, highlighted).

**In AruFlow.** Keep **X** on **SSC-A** and set **Y** to your new **ƒ** parameter: derived parameters are listed after the real channels. Both axes on **Log**.

**Question.** The labmate's fix on the plot: SSC-A across, GFP ÷ SSC up. Which way does the cloud lean now?

- Down to the right: the biggest cells now look dimmest
- About flat: no trend left
- Still up to the right

<details><summary>Answer</summary>

**Down to the right: the biggest cells now look dimmest**

Dividing by SSC takes out a slope of exactly 1, more than your cells had.

</details>

Overcorrected ⚖️

Dividing by SSC assumes GFP grows in proportion to size: slope 1. Your cells' slope was smaller, so the division takes out more than size put in, and the biggest cells now look too dim.

A fix that adds its own trend isn't a fix. Check the slope before you divide.

Divide by just enough 🧮

If GFP grows like SSC to the power *b*, your slope, dividing by SSC to that same power takes the trend out, no more. Use your slope from Chapter 3, rounded to one decimal.

**In AruFlow.** Click **ƒ New Derived** again.

**In AruFlow.** Your own formula

Make a second derived parameter with your own slope, *b*, as the power:

- **Start from:** Custom formula
- **Formula:** [BL1-H] / [SSC-A]^b, with your slope in place of b (^ means to the power of)
- **Name:** GFP/SSC^b

Keep **Log** and click **Save**.

**In AruFlow.** Close the Derived Parameters window, then set **Y** to your **ƒ GFP/SSC^b**, on Log.

**Question.** GFP ÷ SSC^b on the plot. Which way does the cloud lean now?

- Down to the right: the biggest cells now look dimmest
- About flat: no trend left
- Still up to the right

<details><summary>Answer</summary>

**About flat: no trend left**

Dividing by SSC^b takes out a slope of b, your own slope rounded.

</details>

### 5. The numbers 🔢

**In AruFlow.** A plot shows a trend; a CV says how much spread is left. Click the **Statistics** tab.

**In AruFlow.** Click **Edit Population Selection**, click **None**, then check the **Singlets** rows (every tube). Close the picker.

**In AruFlow.** Check only **CV**: the standard deviation as a share of the mean. A bigger CV means more cell-to-cell spread.

**In AruFlow.** Click the channel button beside **CV** and tick three: **BL1-H**, your **ƒ GFP ÷ SSC** and your **ƒ GFP/SSC^b**. Untick anything else.

**In AruFlow.** Click **📊 Compute Statistics**. Cyto carries on once it's ready.

Your numbers

Read each pMed well's CV from your own table: GFP alone, ÷ SSC and ÷ SSC^b.

You predicted: **(your answer)**.

Three questions about them.

**Question.** ÷ SSC took out more size than your cells' slope put in, and side scatter has its own noise. What does dividing by it do to each cell's value?

- Adds SSC's error to it, so the spread can grow
- Cancels SSC's error out
- Nothing: SSC is measured exactly

<details><summary>Answer</summary>

**Adds SSC's error to it, so the spread can grow**

A ratio carries the noise of both its parts. Divide by a noisy reference that doesn't track the reporter closely, and the spread grows.

</details>

**Question.** ÷ SSC^b took the trend out, and pMed's CV barely moved. What does that say?

- Size explains only a little of the cell-to-cell spread
- The formula was wrong
- Side scatter can't measure bacteria

<details><summary>Answer</summary>

**Size explains only a little of the cell-to-cell spread**

Cells with the same DNA still differ: plasmid copies, how many ribosomes they have, when each gene fires. That noise in making GFP is most of the spread, and dividing by size can't remove it.

</details>

**Question.** In C1, pStrong showed two peaks: cells on and cells off. Would dividing by size, by any power, merge them into one?

- Yes: the off cells are just small
- No: on and off differ by far more than cell size
- Only on a linear axis

<details><summary>Answer</summary>

**No: on and off differ by far more than cell size**

Normalising takes out a smooth trend. It can't turn two states into one, and you wouldn't want it to: the split is the finding.

</details>

**Question.** So when is dividing a reporter by a reference the right call?

- Whenever the spread looks too big
- When the reference tracks what you want to cancel, at a slope you've checked
- Never: ratios are always wrong

<details><summary>Answer</summary>

**When the reference tracks what you want to cancel, at a slope you've checked**

The best reference is a second fluorescent protein from a steady promoter in the same cell: it shares the cell's size and state. Check its slope too, before you divide.

</details>

Case closed

**Is the spread cell size?** Barely. GFP rises with SSC, but size explains only a little of the spread.  
**Does ÷ SSC help?** Dividing by a slope of 1 takes out more than your cells' slope put in.  
**What would?** Dividing by just enough (SSC to your own slope) flattens the trend, but leaves the spread: it's noise in how each cell makes GFP, and it's real biology.

The team's verdict: report pMed's median and its CV as they are, and don't divide by side scatter. A spread that survives a fair correction is a measurement, not a mistake.

**In AruFlow.** Save your work: click **⚠️ Save Workspace** at the top right. Your two ƒ parameters are saved with it.

Derived Parameters complete. You're a **Signal Sharpener**! 🏆

You built a ratio and a formula of your own, read a slope on log × log, and tested a common correction instead of trusting it. Next: C3, a whole induction series.
