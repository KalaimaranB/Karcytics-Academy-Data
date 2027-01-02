# C1 · Reading a Reporter

Measure GFP promoters in E. coli from the noise floor up: gate bacteria, set the autofluorescence line from a strain with no GFP, and learn when the median is the honest number and when % positive is.

About 40 minutes. Licence: CC BY 4.0, Karcytics.

Written with AI. Not verified yet.

<details><summary>The result, in one picture (gives away the answer)</summary>

![Figure](../../modules/flow_cytometry/courses/c1-reading-a-reporter/images/figure.svg)

</details>

## What it teaches

- Bacteria sit near the scatter noise floor: telling cells from debris
- The non-fluorescent strain sets the autofluorescence floor
- Graded and bimodal responses
- Median, % positive and the 'on' level answer different questions

## Data

- [flopr-promoters](../../datasets/flopr-promoters.md)

## The lesson

### 1. The case 💡

A student team is building a biosensor in *E. coli*: a promoter that should switch on **GFP**. Before they trust their own sensor, they measure parts everyone knows: the iGEM **InterLab** promoters, which hundreds of teams have measured.

- **pNeg**: the same cells with no GFP gene
- **pWeak**, **pMed**, **pStrong**: three promoters, J23117, J23106 and J23101, each driving GFP

Two questions: **how bright is each promoter**, and **is every cell doing the same thing?** The files are real, shared with the FlopR paper (Robinson, Fedorec et al. 2020).

**Question.** Warm-up from F1 🔁 An **FMO** control has every stain but one. What does it tell you about that missing stain?

- How bright the stain's positive cells are
- Where negative ends for it, in these cells
- How much the stain spills into others

<details><summary>Answer</summary>

**Where negative ends for it, in these cells**

An FMO shows how bright cells look without the stain, so you know where real signal starts. Today pNeg plays that part for GFP: the same cells, with no GFP.

</details>

**Question.** Warm-up from F3 🔁 You gated B cells with a **Range** gate on a histogram, with the FMO overlaid. Where did its left edge go?

- At the top of the FMO's peak
- Just past where the FMO's curve ends
- At the far right of the axis

<details><summary>Answer</summary>

**Just past where the FMO's curve ends**

Past the control's tail, so almost no unstained cell is counted as positive. You'll draw GFP+ the same way, past pNeg's tail.

</details>

Flow for microbes 🦠

- **They're tiny.** An *E. coli* is about 2 µm long, a tenth of a lymphocyte. Its scatter is faint, close to the instrument's own noise, so scatter is read on a **log** scale.
- **The trigger.** The cytometer only records an event bright enough to cross a threshold. Anything fainter was never saved, so the data has a floor.
- **Not everything is a cell.** Media and buffers carry particles that scatter light like small bacteria.
- **GFP reports.** A cell glows in proportion to the GFP it made, so brightness reads how hard the promoter worked. Cells glow faintly by themselves too: **autofluorescence**.

**Predict.** Your prediction 🔮 pStrong has the strongest of the three promoters. Plot 10,000 pStrong cells' GFP as a histogram. What shape do you expect?

- One bright peak: every cell about the same
- One bright peak, but very wide
- Two peaks: bright cells and dim ones
- Not sure yet

<details><summary>Answer</summary>

You'll see it in Chapter 5.

</details>

What's in the 12 files 🗂️

Three wells of each strain, grown in LB and run on the same day on an Attune NxT. Each name is the strain and the well: **pStrong_4** is pStrong's well 4.

**BL1** is the detector for GFP: excited by the blue 488 nm laser, read through a 530 nm filter. Each signal comes as **-H** (height), **-A** (area) and **-W** (width), so this data can be gated for singlets.

**Question.** Which **role** fits pNeg: the same cells, with no GFP gene?

- Full Panel
- Unstained
- FMO Control
- Single Stain

<details><summary>Answer</summary>

**Unstained**

With one fluorescent protein, the strain without it is the unstained control: it shows how bright these cells are on their own.

</details>

**In AruFlow.** Set the roles: the three **pNeg** tubes **Unstained**, the other nine **Full Panel**. **Roles & Groups → 🏷️ Bulk Assign Roles…** sets several at once, or set each tube's **Role** cell.

### 3. Finding the cells 🔎

**In AruFlow.** Click the **Gating** tab at the top.

**In AruFlow.** Double-click **pNeg_1** in the Sample List: the strain with no GFP.

**Question.** The plot opens on linear **FSC-A × SSC-A**, and the cells are a smudge in the bottom-left corner. Why?

- The sample is mostly empty
- Bacteria scatter little light, and linear axes squash small values
- The laser was too weak

<details><summary>Answer</summary>

**Bacteria scatter little light, and linear axes squash small values**

On a linear axis a few bright events set the range and the faint majority shares the first sliver of it. A log axis gives each tenfold step the same room.

</details>

**In AruFlow.** Put both axes on log 📐

Click **⚙ Transforms**. On the **X-Axis** tab choose **Log** under Scale Type, then do the same on the **Y-Axis** tab. Close the dialog when the plot looks right.

**In AruFlow.** Your turn ✍️

Draw a **Polygon** around the main cloud of bacteria and name it **Bacteria**. Leave out the scattered events far from it.

Leave some room above and to the right: other strains may not sit exactly where pNeg does. Auto-Copy gives the gate to all 12 tubes.

**In AruFlow.** Check it on another strain 👀

A gate drawn on one tube is a guess about the others. Double-click **pStrong_1** in the Sample List. If it opens on Bacteria (the population you were viewing), click **↑ Parent Gate** to see all its events with your gate drawn over them.

The gate holds every strain ✅

pStrong's bright cells scatter more light than pNeg's, so a gate drawn tightly on the control would have dropped them, and with them a share of the brightest cells. Whenever strains or treatments differ, check a gate on each kind of sample before you trust it.

**Question.** Next, singlets. F1 showed them on FSC-A × FSC-H. The FlopR authors gated bacteria on side scatter, **SSC-A × SSC-H**. Two cells stuck together sit...

- On the diagonal, just further out
- Below the diagonal: more area for their height
- Above the diagonal: more height for their area

<details><summary>Answer</summary>

**Below the diagonal: more area for their height**

A longer pulse of about the same height has more area, so with SSC-A across and SSC-H up, clumps fall below the line of single cells.

</details>

**In AruFlow.** On **pNeg_1**, double-click **Bacteria** in the gating hierarchy to plot just those events. Set **X** to **SSC-A** and **Y** to **SSC-H**, both on **Log** (⚙ Transforms).

**In AruFlow.** Single cells make a tight diagonal line. Draw a **Polygon** along it, leaving out the events that fall below it, and name it **Singlets**.

### 4. The floor 🧱

pNeg has no GFP gene, but it isn't dark. Cells hold molecules that glow faintly in the same colours as GFP, such as flavins, and the detector adds its own noise. Together they make the **autofluorescence floor**.

A reporter is only on where it rises above that floor, measured on the same cells, in the same medium, on the same day. That's why pNeg is in this plate, and why signal at the floor isn't 'leakiness'.

**In AruFlow.** Plot pNeg's GFP 📊

On **pNeg_1**, double-click **Singlets** in the gating hierarchy. Switch **Pseudocolor** to **Histogram** and set **X** to **BL1-H**.

BL1-H opens on **Biexponential**, which squeezes the values near zero where pNeg sits. In **⚙ Transforms** choose **Log**, so the axis reads in plain tenfold steps.

**Question.** pNeg's GFP peak sits at about 100, not at 0. Where does that signal come from?

- A little GFP leaking from the promoter
- The cells' own glow, plus detector noise
- GFP from the other strains' wells

<details><summary>Answer</summary>

**The cells' own glow, plus detector noise**

Autofluorescence and noise. Any reporter strain carries the same floor, so a reporter only counts as on where it rises above pNeg.

</details>

**In AruFlow.** Draw the line ✍️

Click **Range** in the Gating ribbon and drag from **just past the right end of pNeg's curve** to the right edge of the plot. Name it **GFP+**.

Almost none of pNeg should fall inside it. Auto-Copy gives it to every tube.

The line is set ✅

Almost no pNeg cell is past it, so a cell past it is making GFP you can believe. It's your call where exactly it goes, and Chapter 5 shows when that call matters.

### 5. Reading the ladder 🪜

**In AruFlow.** Overlay the strains to see their whole curves. Click the **Comparisons** tab.

**In AruFlow.** Click **Edit Population Selection**. Click **None**, then check **Singlets** in four columns: **pNeg_1**, **pWeak_1**, **pMed_1** and **pStrong_1**. Close the picker when they're checked.

**In AruFlow.** Select **📊 Histogram Overlay** as the plot type.

**In AruFlow.** Set it up 🎛️

- **Channels:** check only **BL1-H**.
- **Layout:** **Overlay (all on one axis)**.
- **X-axis scale:** **Log₁₀**, so a tenfold step is the same width everywhere.

**In AruFlow.** Click **🔬 Generate Plot**. Cyto carries on once it's ready.

**Question.** Compare **pWeak_1**'s curve with **pNeg_1**'s. What happened to pWeak?

- Nothing: the two curves match
- A few cells switched on, the rest stayed off
- The whole curve moved a little to the right

<details><summary>Answer</summary>

**The whole curve moved a little to the right**

One population, every cell a little brighter: a graded response. A weak promoter makes a little GFP in each cell, not a lot in a few.

</details>

**Question.** Now **pStrong_1**. How many peaks does its curve have, and where?

- One, far to the right
- Two: a big bright one, and a small one near pNeg's
- Two of about the same size

<details><summary>Answer</summary>

**Two: a big bright one, and a small one near pNeg's**

pStrong is bimodal: most cells very bright, and a smaller group as dim as cells with no GFP. Two populations, not one.

</details>

Your prediction 🔮

You predicted: **(your answer)**.

pStrong turned out to hold two populations: bright cells, and events no brighter than pNeg's. A single number can't describe two populations, which is what the Statistics tab is about to show.

**In AruFlow.** Click the **Statistics** tab.

**In AruFlow.** Click **Edit Population Selection**, click **None**, then check the **Singlets** and **GFP+** rows (every tube). Close the picker.

**In AruFlow.** Keep **Percent Parent** and **MFI** checked and uncheck **Count**. MFI is the median, here of GFP; Percent Parent of GFP+ is the share of Singlets past your line.

**In AruFlow.** Click the channel button beside **MFI**, tick **BL1-H** and untick any other channel.

**In AruFlow.** Click **📊 Compute Statistics**. Cyto carries on once it's ready.

Your numbers

Read the median of **BL1-H** for each strain from your own gates (AruFlow lists them for you here).

Three questions about them.

**Question.** pWeak_1 has few GFP+ cells, yet its median is above pNeg's. Is pWeak mostly off?

- Yes: most of its cells make no GFP
- No: every cell is a little brighter, but few cross the line
- Can't tell without more wells

<details><summary>Answer</summary>

**No: every cell is a little brighter, but few cross the line**

pWeak is graded: one population, shifted a little. % GFP+ only counts cells past your line, so here it describes the line. Report the median, as a fold over pNeg.

</details>

**Question.** Suppose you moved GFP+'s left edge from about 250 to about 600, both past pNeg's tail. What would happen to pWeak's % GFP+?

- Almost nothing
- It would fall from about a third to about 1%
- It would rise

<details><summary>Answer</summary>

**It would fall from about a third to about 1%**

On these files pWeak goes from about 37% to 1%, while pMed stays above 95% and pStrong_1 near 87%. For a graded response, % positive measures your line.

</details>

**Question.** **pStrong_4**'s median is about as low as pNeg's. Is pStrong's well 4 switched off?

- Yes: its median says so
- No: a minority is on, as bright as well 1's on cells
- The well failed and should be deleted

<details><summary>Answer</summary>

**No: a minority is on, as bright as well 1's on cells**

More than half its events are dim, so the median lands among them. The on cells are as bright as in well 1; there are just fewer of them.

</details>

**Question.** **pStrong_7** is roughly half on. Its median sits between its two populations. Which cells is it a typical value for?

- The on cells
- The off cells
- Neither: few cells are anywhere near it

<details><summary>Answer</summary>

**Neither: few cells are anywhere near it**

With two populations, the median can land in the gap between them, a value almost no cell has. It's a number about the mixture, not about any cell.

</details>

**Question.** So for a bimodal strain like pStrong, which numbers describe it honestly?

- The median of all its cells
- % GFP+ and the GFP+ cells' median
- The mean of all its cells

<details><summary>Answer</summary>

**% GFP+ and the GFP+ cells' median**

How many cells are on, and how bright the on cells are. For a graded strain like pWeak it's the reverse: report the median as a fold over pNeg.

</details>

Who are pStrong's dim events? 🤔

On scatter they're **smaller** than pNeg's cells, which is why some read even dimmer than pNeg. The data can't say what they are: debris, damaged cells, or cells that stopped making GFP. A very strong promoter costs a cell a lot, and synthetic biologists watch for cells that escape it, but this record doesn't test that.

What is certain: report what you can see, and say what you can't.

**Question.** pStrong's three wells are about 87%, 57% and 16% GFP+. What goes in the team's report?

- Just well 1, the cleanest
- The average, about 53%
- All three, or their mean with the spread

<details><summary>Answer</summary>

**All three, or their mean with the spread**

The wells disagree, and that's a finding in itself: pStrong is the least predictable strain on this plate. Replicates exist to show exactly this.

</details>

Case closed 🧾

**How bright is each promoter?** pWeak sits about 2× above the floor, pMed about 150×, and pStrong's on cells far above both.

**Is every cell doing the same thing?** For pWeak and pMed, yes: one population each. pStrong splits into on and off, in shares that differ well to well.

The rule to keep: a **graded** response gets a median (as a fold over the floor); a **bimodal** one gets % on plus the on cells' median.

**In AruFlow.** Save your work: click **⚠️ Save Workspace** at the top right.

Reading a Reporter complete. You're a **Reporter Reader**! 🏆

You gated bacteria near the noise floor, set a line from the control, and chose the honest number for each kind of response. Next on the map: derived parameters, to take cell size out of the reporter.
