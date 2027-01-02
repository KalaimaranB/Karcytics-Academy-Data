# B3 · Honest Negatives: Autofluorescence and FMOs

Tumour tissue glows. See which dye the glow hides in, narrow wide FMO gates with a guarded fix, then gate immune, T and myeloid cells in three tumours and answer the lab's question.

About 50 minutes. Licence: CC BY 4.0, Karcytics.

Written with AI. Not verified yet.

<details><summary>The result, in one picture (gives away the answer)</summary>

![Figure](../../modules/flow_cytometry/courses/b3-honest-negatives/images/figure.svg)

</details>

## What it teaches

- Why tumour tissue is autofluorescent
- One autofluorescence spectrum or a learned model of it, and when each helps
- FMOs in a spectral panel, and the guard on the FMO fix

## Data

- [tongue-tumour](../../datasets/tongue-tumour.md)

## The lesson

### 1. The case 🔬

The tumour lab is back with their real question: *"What is actually infiltrating these tumours? We have three."*

Unmixing is done, but a tumour **glows** by itself, and a negative that's too wide hides dim cells or invents positive ones. Today you make the negatives honest: the tissue's own glow, and the **FMO** controls the lab ran for seven markers. Then you answer their question.

**Question.** Warm-up from F3 🔁 The **FMO CD45 PerCP** tube has all 26 dyes but PerCP. What should its cells read in the PerCP channel?

- About zero, give or take the spread the other dyes cause
- As bright as CD45+ cells
- Exactly zero for every cell

<details><summary>Answer</summary>

**About zero, give or take the spread the other dyes cause**

Around zero, with a spread. How wide that spread is tells you where CD45+ can honestly start: that is the FMO's job.

</details>

Why a tumour glows ✨

- Cells carry molecules that fluoresce by themselves: **NADH** and **flavins** in their mitochondria, mostly under violet and blue light.
- **Macrophages** glow most: their stores of digested material build up fluorescent pigment, and tumours are full of them.
- **Dead and dying cells**, common in a tumour, glow more than live ones.

In B1 you met the answer: measure the glow on an **unstained** sample of the same tissue and unmix it as one more signature.

**Predict.** Your prediction 🔮 Suppose you **leave the glow in**: unmix with no autofluorescence signature. Which marker's FMO gate will widen the most?

- CD45 PerCP
- B220 BV510
- CD3 BV786
- All about the same

<details><summary>Answer</summary>

You'll test it in Chapter 3.

</details>

### 2. Three tumours 📂

This is a new workspace, so you'll set up B1's experiment again, with more files: three tumours, their unstained tumour, seven FMO tubes and B1's reference controls.

**In AruFlow.** Click **➕ Add Samples**.

The new files 🗂️

- **Tumour 4** and **Tumour 7 Full stain**: two more tumours, all 26 dyes.
- **Tumour FMO …**: cells pooled from the tumours, stained with every dye but one. **Tumour FMO CD45 PerCP** lacks PerCP, the dye on CD45.

The lab ran FMOs for the seven markers they gate on, the ones where a wrong boundary would change their answer.

**In AruFlow.** Set the roles 🏷️ **Roles & Groups → 🏷️ Bulk Assign Roles…**, a filter per line (B1's files keep theirs; a fresh workspace needs them all):

- **FMO** → **FMO Control** (7)
- **Full stain** → **Full Panel** (3)
- **(Beads)** and **FVS** → **Single Stain** (26)
- **Unstained** → **Unstained** (2)

**Question.** Should the FMO tubes go in the **Tumour** group, to be unmixed with the tumours?

- No: they're controls, like the bead tubes
- Yes: an FMO only means something unmixed the same way

<details><summary>Answer</summary>

**Yes: an FMO only means something unmixed the same way**

An FMO shows the spread the unmixing leaves in the missing dye. Unmixed any other way, it would show some other spread.

</details>

**In AruFlow.** Put all **11 Tumour** files in the **Tumour** group 📁 Select them in the table, right-click and choose **Add to Group → Tumour** (in a fresh workspace: **New Group…**, named Tumour).

### 3. The glow ✨

**In AruFlow.** Click the **Spillover** tab and set **Group** to **Tumour**.

**In AruFlow.** The group has new tubes, so unmix it from the start. If the tab opens on step 4 (B1's unmixing, which doesn't cover them), click **1  Controls** in the steps bar. Then click **Check signatures →**.

**Question.** Step 2 shows the same 26 spectra as in B1, with the same one flag. Why didn't two more tumours and seven FMO tubes change them?

- The new tubes are too few to matter
- Spectra come from the reference controls, which didn't change
- Karcytics kept B1's spectra without checking

<details><summary>Answer</summary>

**Spectra come from the reference controls, which didn't change**

Signatures are learned from the single-stain controls alone. The tumours are what gets unmixed; only the glow is read from them, from the unstained tumour.

</details>

**In AruFlow.** Click **Choose a method →**.

**In AruFlow.** Test your prediction 🧪

Keep **Per-cell weighted least squares**, but under autofluorescence click the **None** card: the glow stays in. Click **Unmix Tumour**, and wait for step 4 to finish its review.

With the glow left in

For each FMO tube, look at the dye it's missing: how far do its brightest cells reach, as a share of that dye's real brightness? Above **5%**, dim positive cells could hide under it.

**In AruFlow.** Now take the glow out ✂️

Click **3  Choose a method** in the steps bar, click **One autofluorescence spectrum**, and **Unmix Tumour** again. Karcytics reads the glow from **Tumour 2 Unstained** and unmixes it as a 27th signature.

Your prediction

You predicted: **(your answer)**.

The tumour's glow is brightest in detector **V7**, BV510's own peak: of all 26 dyes, BV510's spectrum is the closest to the glow. Left in, the glow is read as BV510, and B220's negative widens. Taken out, it has a signature of its own.

**Question.** The third card, **Learned per cell**, goes further: it predicts each cell's own glow from unstained cells like it. When is it worth choosing?

- Always: it's the more precise option
- For beads
- Very glowing tissue, with an unstained sample of that same tissue

<details><summary>Answer</summary>

**Very glowing tissue, with an unstained sample of that same tissue**

Lung, brain and tumours glow strongly and unevenly, which is where a per-cell model helps. It needs an unstained sample of the same tissue, carrying no dye or fluorescent protein, or it learns the wrong thing.

</details>

### 4. The FMO check 🎯

Look at **CD45 PerCP** in step 4: its FMO gate is far above 5%, even with the glow taken out. Cells with **no PerCP at all** reach as high as real CD45+ cells would. A CD45+ gate drawn without this FMO would count some of them.

**Question.** The glow is out. What else pushes PerCP up on cells that carry none?

- PerCP is a dim dye
- The FMO tube was stained with PerCP by mistake
- Other dyes' light leaks into PerCP, because cells don't match the bead spectra exactly

<details><summary>Answer</summary>

**Other dyes' light leaks into PerCP, because cells don't match the bead spectra exactly**

The signatures came from beads. On cells, a dye (tandems most) can look slightly different, so part of a bright dye's light is left over and given to a dye whose spectrum fits it. On the FMO, where PerCP should be zero, that leakage shows.

</details>

The FMO fix 🛠️

On an FMO, the missing dye's value shouldn't depend on any other dye. Where it does, the fix fits that dependence (a straight line through the other dyes' values) and takes it back out, from the whole group.

It's guarded: fitted on **half** of the FMO's cells, checked on the other half, and kept only if it narrows the gate there.

**In AruFlow.** Click **Reduce wide FMO gates**, and wait for the review to finish.

What the fix did

Compare each wide gate before and after the fix, on cells that weren't used to work it out (AruFlow shows the comparison here).

**Question.** These fixes were learned from tumour FMOs. Would you apply them to the lab's lymph node samples too?

- Yes: the same dyes leak the same way everywhere
- No: a fix belongs to the kind of sample its FMO came from

<details><summary>Answer</summary>

**No: a fix belongs to the kind of sample its FMO came from**

That's why Karcytics fits a fix only from FMOs in the same group as the samples, and only for wide gates: on narrow ones it could do more harm than good.

</details>

What you can trust now ✅

A marker whose FMO gate is under 5% can be gated close to its negative. One still above 5% can be trusted for its **bright** cells, but not to call dim ones. Keep that in mind for the gates you draw next: CD3, CD4 and CD8 were narrow from the start.

### 5. The answer 🧭

**In AruFlow.** Click the **Gating** tab, then click **Tumour** in the Groups panel: gates drawn now are copied to every sample in that group, and to nothing else.

**In AruFlow.** Double-click **Tumour 2 Full stain**. Set **X** to **FSC-A** and **Y** to **SSC-A**, then draw a **Rect** named **Cells**: leave out the small debris on the left and the events piled against the right edge.

**In AruFlow.** Double-click **Cells**, set **X** to **FSC-A** and **Y** to **FSC-H**, and draw a **Polygon** named **Singlets** along the diagonal.

Keep its **top edge well above** the cells: only doublets, below the diagonal, should go. Small round immune cells sit along the top edge.

**Question.** **FVS440UV** is a viability dye: it gets into cells whose membrane is broken. Where are the dead cells?

- Bright in FVS440UV
- Dim in FVS440UV

<details><summary>Answer</summary>

**Bright in FVS440UV**

Dead cells take the dye up and glow brightly in it. They also stick antibodies and glow by themselves, so they're removed before any marker is gated.

</details>

**In AruFlow.** Double-click **Singlets**, set **X** to **FVS440UV** and **Y** to **FSC-A**, and draw a **Rect** named **Live** around the dim cells, left of about 3×10⁴.

**In AruFlow.** Double-click **Live**, set **X** to **PerCP** (CD45) and **Y** to **BB515** (EpCAM). Draw a **Rect** named **CD45+** around the right-hand population, from about 10⁴.

To place its left edge with the FMO: switch the plot to **Histogram** and pick **Tumour FMO CD45 PerCP** in the **FMO** menu. Positives start where the FMO ends.

**In AruFlow.** Double-click **CD45+**, set **X** to **BV786** (CD3) and **Y** to **PerCP-Cy5.5** (CD11b). Two Rects inside it:

- **T cells**: lower right (CD3+, CD11b−)
- **Myeloid**: upper left (CD3−, CD11b+)

Check them on the other tumours 👀

Your gates were copied to Tumour 4 and Tumour 7. Double-click each in the Sample List and step through the gates: a gate drawn on one tumour is a guess about the others. Tumour 7 has more dead cells, so its Live gate matters most.

**In AruFlow.** Click the **Statistics** tab.

**In AruFlow.** Click **Edit Population Selection**, click **None**, then check the **CD45+**, **T cells** and **Myeloid** rows. Close the picker.

**In AruFlow.** Keep **Percent Parent** checked and uncheck the rest.

**In AruFlow.** Click **📊 Compute Statistics**. Cyto carries on once it's ready.

Your numbers

Note each tumour's numbers from your own gates (AruFlow lists them for you here).

**Question.** From your numbers: which tumour has the largest share of **T cells** among its immune cells?

The lab's answer 🧭

- Most immune cells in these tumours are **myeloid**: macrophages, monocytes, neutrophils. T cells are a small share.
- One tumour has more immune cells, and more of them T cells, than the other two.
- These are three single tumours: describe the difference, but don't claim it as a finding without more animals.

And every number rests on honest negatives: the glow taken out, and gates placed with FMOs whose spread you checked.

**In AruFlow.** Save your work: click **⚠️ Save Workspace** at the top right.

Course complete ✨

- Tissue **glows**, most in the dyes whose spectrum looks like the glow: take it out with an unstained sample of the same tissue.
- An **FMO** measures how wide a negative really is, after unmixing.
- The **FMO fix** takes leakage out, only when it holds up on cells it wasn't fitted on, and only for that kind of sample.
- A marker with a wide FMO is trusted for its bright cells, not its dim ones.
