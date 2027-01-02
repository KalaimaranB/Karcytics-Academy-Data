# C3 · Induction Series

One plasmid, ten inducer doses, three days. Record the design, tell a dimmer from a switch, and read leakiness, fold change and the half-way dose from your own numbers.

About 45 minutes. Licence: CC BY 4.0, Karcytics.

Written with AI. Not verified yet.

<details><summary>The result, in one picture (gives away the answer)</summary>

![Figure](../../modules/flow_cytometry/courses/c3-induction-series/images/figure.svg)

</details>

## What it teaches

- How the lac repressor and IPTG make a dial
- Dimmer (one peak that slides) or switch (two peaks)
- Leakiness, measured against the autofluorescence floor
- Fold change with the floor taken out, and the half-way dose (EC50)
- Why doses step by multiplying, and why days are repeats

## Data

- [iptg-induction](../../datasets/iptg-induction.md)

## The lesson

### 1. The case 🎚️

The student team's sensor needs a **dial**: a way to set how much of a protein the cells make. A lab in Portugal published one, **pJS102**: GFP under the **lac repressor**, turned up by the inducer **IPTG**.

Before building on it, the team tests it: **ten IPTG doses** from 0 to 1250 µM, on **three different days**, beside **pZH501**, the same cells with no GFP.

Four questions: Is it a **dimmer** or a **switch**? How **leaky** is it with no IPTG? How far does it turn up, and where is **half-way**? Does it give the **same answer every day**? The files are real, shared with Silva et al. 2019.

**Question.** Warm-up from C1 🔁 You compared every promoter with **pNeg**, the strain with no GFP, not with zero. Why?

- pNeg sets the trigger threshold
- Cells glow a little on their own, without any GFP
- pNeg was the brightest strain

<details><summary>Answer</summary>

**Cells glow a little on their own, without any GFP**

Autofluorescence puts a floor under every reading. Today pZH501 plays pNeg's part: the same cells, with no GFP.

</details>

**Question.** Warm-up from C1 🔁 pWeak's whole curve moved a little to the right. Which number described it honestly?

- % GFP+, past a line from pNeg
- The median, as a fold over the floor
- The brightest cell's value

<details><summary>Answer</summary>

**The median, as a fold over the floor**

A graded response is one population, so its median describes it. Two populations (pStrong's on and off) needed % on plus the on cells' median.

</details>

How the dial works 🧬

- **LacI**, the lac repressor, sits on the DNA just in front of the GFP gene and blocks it.
- **IPTG** binds LacI and pulls it off the DNA, so the gene can be read.
- More IPTG frees more often, so the cells make more GFP, until every copy is free: **saturation**.

Words for reading the curve: **leakiness** is the output with no inducer at all; **fold change** is how far the dial turns, full over off; the **half-way dose** (EC50) is where the output is half-way between off and full.

**Predict.** Your prediction 🔮 With **no IPTG at all**, how bright will pJS102's cells be?

- As dim as pZH501: LacI shuts the gene off
- A little above pZH501: some GFP leaks through
- About half as bright as at full dose
- Not sure yet

<details><summary>Answer</summary>

You'll see it in Chapter 4.

</details>

**Predict.** Your prediction 🔮 At a **middle dose**, say 50 µM, what will the cells be doing?

- Every cell part-way on: one peak, in between
- Some cells fully on, the rest off: two peaks
- Not sure yet

<details><summary>Answer</summary>

You'll see it in Chapter 4.

</details>

What's in the 33 files 🗂️

Eleven tubes a day, for three days in December 2018, on a Bio-Rad S3. Each name says the **day**, the **plasmid** and the **dose**: **Day2_pJS102_4.5uM** is pJS102 at 4.5 µM IPTG on day 2, and **Day2_pZH501_noGFP** is that day's floor.

This instrument spells its channels out: **FSC-AREA**, **SSC-HEIGHT** and so on. GFP is read on **FL1** (blue 488 nm laser, green filter).

**In AruFlow.** Roles, as in C1 🏷️

Set the three **pZH501** tubes to **Unstained** and the thirty **pJS102** tubes to **Full Panel**: **Roles & Groups → 🏷️ Bulk Assign Roles…** sets several at once.

Record the design 🧪

A file name is only text. **Experiment Design** records what each tube *is*: its **Condition** (here, the dose) and its **Day**. Statistics exports then carry those columns beside every number, ready for a dose-response plot, and groups can be made from them.

**In AruFlow.** Fill it from the names ✍️

Open **Roles & Groups → 🧪 Experiment Design…**. In the row at the bottom:
- **Set Day from word 1** of each sample's name, then **Fill**
- **Set Condition from word 3**, then **Fill**

Words are split at the underscores: in Day2_pJS102_4.5uM, word 3 is 4.5uM. Check the table, then click **Done**.

**Question.** Why record the **day** at all, when every day ran the same doses?

- To sort the files by date
- So a day-to-day difference can be told apart from the dose's effect
- Days don't matter for bacteria

<details><summary>Answer</summary>

**So a day-to-day difference can be told apart from the dose's effect**

Three days are three independent repeats. If they agree, the curve belongs to the plasmid; if one day is off, you'll see it, instead of mistaking it for biology.

</details>

### 3. The cells 🔎

**In AruFlow.** Click the **Gating** tab at the top.

**In AruFlow.** Double-click **Day1_pZH501_noGFP** in the Sample List: day 1's floor.

**In AruFlow.** Scatter on log, as in C1 📐

Set **X** to **FSC-AREA** and **Y** to **SSC-AREA**. Then click **⚙ Transforms** and choose **Log** on both the **X-Axis** and **Y-Axis** tabs. Close the dialog when the cloud has room.

**In AruFlow.** Your turn ✍️

Draw a **Polygon** around the main cloud and name it **Bacteria**. Leave out the scattered events far from it, and leave a little room around the edge: 33 tubes from three days will share this gate.

One gate, three days ✅

Your gate keeps most of every tube's cloud on all three days. A day's cloud can drift (a different culture, a new laser warm-up), which is why you checked it on the other days instead of trusting day 1.

No singlet gate today: this course reads medians, and the few doublets inside the cloud barely move a median. The authors kept only the densest part of each cloud, for the same reason: to read typical single cells.

### 4. Dimmer or switch? 🔦

**In AruFlow.** Overlay day 1's doses to see their whole curves. Click the **Comparisons** tab.

**In AruFlow.** Click **Edit Population Selection** and click **None**. Then check **Bacteria** in six day 1 columns: **noGFP**, **0uM**, **10uM**, **50uM**, **250uM** and **1250uM**. Close the picker.

**In AruFlow.** Select **📊 Histogram Overlay** as the plot type.

**In AruFlow.** Set it up 🎛️

- **Channels:** check only **FL1-AREA**.
- **Layout:** **Overlay (all on one axis)**.
- **X-axis scale:** **Log₁₀**: the doses span a thousandfold, and so does GFP.

**In AruFlow.** Click **🔬 Generate Plot**. Cyto carries on once it's ready.

**Question.** Follow the curves from 0 to 1250 µM. What does a higher dose do to them?

- A second peak grows while the first shrinks
- The single peak slides to the right
- The curves stay put and get taller

<details><summary>Answer</summary>

**The single peak slides to the right**

One peak that slides is a dimmer: every cell part-way on, more with more IPTG. A switch would show two peaks, off and on, trading cells as the dose rose.

</details>

Your prediction 🔮

You predicted: **(your answer)**.

pJS102 is a dimmer: at 50 µM every cell sits part-way on. That's what the team wanted, a dial that sets every cell to the same level. It also settles the number to report: one population, so the **median**.

**Question.** Now compare the **0uM** curve with **noGFP**'s. Where does 0 µM sit?

- On top of noGFP: no GFP at all
- A little to the right of noGFP
- Near 1250 µM's

<details><summary>Answer</summary>

**A little to the right of noGFP**

With no IPTG the cells still make a little GFP: LacI lets go of the DNA now and then. That's leakiness.

</details>

Your prediction 🔮

You predicted: **(your answer)**.

No repressor holds a gene off completely. For a team that needs a protein **off**, the leak matters as much as the full level: the numbers come next.

### 5. The numbers 📊

**In AruFlow.** Click the **Statistics** tab.

**In AruFlow.** Click **Edit Population Selection**, click **None**, then check the **Bacteria** row, every tube. Close the picker.

**In AruFlow.** Check only **MFI**, the median: one number per tube, the honest one for a dimmer.

**In AruFlow.** Click the channel button beside **MFI**, tick **FL1-AREA** and untick any other channel.

**In AruFlow.** Click **📊 Compute Statistics**. Cyto carries on once it's ready.

Your numbers

Read the medians of **FL1-AREA** in your Bacteria gate, for every tube (AruFlow lists them for you here).

Four questions about them.

**Question.** How should the team describe pJS102 with **no IPTG**?

- Off: 0 µM is the floor
- Leaky: 0 µM is a few times above the floor
- Leaky: 0 µM is as bright as the floor

<details><summary>Answer</summary>

**Leaky: 0 µM is a few times above the floor**

Leakiness is measured against the floor, not against zero: the same cells with no GFP show what autofluorescence alone gives.

</details>

**Question.** 1250 µM over 0 µM is the dial's fold change. Is it the dial's own range?

- Yes: full over off, as measured
- Full over off, after taking the floor out of both
- Full over the floor

<details><summary>Answer</summary>

**Full over off, after taking the floor out of both**

Autofluorescence adds the same amount to every reading, and it counts for more in the dim one. Subtract the floor from full and from off: the GFP itself turns up further than the raw ratio says.

</details>

**Question.** The doses go 2, 4.5, 10, 22.4, 50 … 1250 µM, about ×2.2 each step. Why not 0, 125, 250 … 1250, evenly spaced?

- IPTG is cheaper in small amounts
- The response changes over a hundredfold range of dose
- The instrument needs it

<details><summary>Answer</summary>

**The response changes over a hundredfold range of dose**

The curve starts rising near 10 µM and is still rising at 1250 µM. Even steps of 125 µM would put nothing below 125 µM, where the rise starts; steps that multiply sample every part of the curve.

</details>

**Question.** The full-dose medians on the three days are close. What does that say?

- The curve belongs to the plasmid: it repeats
- The days were run together
- Three days is too few to say anything

<details><summary>Answer</summary>

**The curve belongs to the plasmid: it repeats**

Independent repeats that agree let you put error bars on the curve. A plot of one day would show the curve, but not whether it would come out the same again.

</details>

**Question.** Even at 1250 µM, a few cells per hundred sit at the floor (more on day 2). Does that change the median much?

- Yes: every cell counts equally in a median
- No: the middle cell is still a bright one
- It halves it

<details><summary>Answer</summary>

**No: the middle cell is still a bright one**

That's why a median suits this data. The record doesn't say what the dark events are: cells that lost the plasmid, dead cells or debris inside the gate. A mean would be pulled down by them; the median barely moves.

</details>

From table to curve 📈

A dose-response plot puts dose on a log axis and the median on the other, one point per day or a mean ± error. **📤 Export Table…** writes this table with the **Condition** and **Day** columns you set beside each tube, ready for that plot in your statistics tool. Try it now if you like, or later.

Case closed 🧾

**Dimmer or switch?** A dimmer: one peak that slides, every cell part-way on.  
**How leaky?** A few times above the floor with no IPTG.  
**Same every day?** Your numbers showed how close the days were.

The team can build on pJS102, and knows its limit: it never goes fully off.

**In AruFlow.** Save your work: click **⚠️ Save Workspace** at the top right.

Induction Series complete. You're a **Dose Responder**! 🏆

You recorded a plate's design, checked one gate across three days, told a dimmer from a switch, and read leakiness, fold change and the half-way dose from your own numbers.
