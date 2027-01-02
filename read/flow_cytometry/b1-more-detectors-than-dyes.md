# B1 · More Detectors Than Dyes

A 26-dye tumour panel on 64 detectors. See each dye's signature across every detector, check them before you trust them, and unmix your first spectral sample.

About 45 minutes. Licence: CC BY 4.0, Karcytics.

Written with AI. Not verified yet.

<details><summary>The result, in one picture (gives away the answer)</summary>

![Figure](../../modules/flow_cytometry/courses/b1-more-detectors-than-dyes/images/figure.svg)

</details>

## What it teaches

- A dye has a signature across every detector, not one peak channel
- Compensation is the square case of unmixing
- Reference controls: beads or cells, and the negative that matches them
- Autofluorescence is one more signature
- Why spectra that look alike are a problem

## Data

- [tongue-tumour](../../datasets/tongue-tumour.md)

## The lesson

### 1. The case 🌈

A tumour-immunology lab sends you their files: a mouse **tongue tumour**, stained with **26 dyes**, run on a spectral cytometer with five lasers and **64 fluorescence detectors**. Their message: *"Which immune cells got into this tumour? We've never unmixed our own data. Where do we start?"*

Before anyone gates a single cell, the 26 dyes have to be pulled apart. This course does that with you, step by step. The files are real, shared by Petti and colleagues (Zenodo, CC BY 4.0); Karcytics uses a smaller copy.

**Question.** Warm-up from F2 🔁 On the LSR II, each dye had a detector of its own. What did compensation take out of each detector?

- The light the other dyes spilled into it
- The cells' own glow
- Events that weren't single cells

<details><summary>Answer</summary>

**The light the other dyes spilled into it**

Each dye's light reaches more than its own detector, so compensation subtracts the spill using single-stain controls. Today the same idea goes all the way.

</details>

A spectral cytometer 🔬

- **Every dye is read by every detector.** Instead of one filter per dye, the light is split into 64 narrow slices, from violet to far red, for each laser.
- **A dye is a shape.** Across those 64 detectors, each dye leaves its own pattern of brightness: its **signature**, or spectrum.
- **Unmixing** reads each cell's 64 numbers and works out how much of each of the 26 signatures, added together, makes them up.
- **Reference controls** teach it the signatures: one tube per dye, each carrying that dye alone.

**Predict.** Your prediction 🔮 Suppose one of the 26 reference controls is wrong: the PE beads carried a little PE-Cy5 as well. After unmixing, whose numbers could be wrong?

- Only PE's
- PE's and PE-Cy5's
- Any of the 26 dyes'
- Not sure yet

<details><summary>Answer</summary>

You'll come back to this at the end.

</details>

What's in the 29 files 🗂️

- **25 bead tubes**, one per dye, named for it: **BV786 (Beads)** carries BV786 alone, on antibody-capture beads.
- **FVS440UV (Cells)**: the viability dye on cells. It stains dead cells, not an antibody, so it can't go on beads.
- **Unstained (Cells)**: cells with no dye, the negative for that cell control.
- **Tumour 2 Full stain**: the tumour with all 26 dyes. **Tumour 2 Unstained**: the same tumour with none.

Scroll the table: each file has about 70 channels, **UV1-A** to **R8-A**, one per detector, named for its laser (UV, V, B, YG, R) and its slice.

**Question.** Why would a lab use **beads** for most of its reference controls, not cells?

- Beads glow on their own, which helps
- Cells can't carry dyes
- Beads catch plenty of any antibody, so every dye gives a bright, clean signal

<details><summary>Answer</summary>

**Beads catch plenty of any antibody, so every dye gives a bright, clean signal**

A signature is only as good as its brightest events. Beads bind the antibody whatever its marker, so even a marker that is rare on cells gives a bright control. Their catch: a tandem dye or a fluorescent protein can look slightly different on beads than on cells.

</details>

**In AruFlow.** Set the roles 🏷️ Click **Roles & Groups → 🏷️ Bulk Assign Roles…**. For each line, type the filter, click **Select all shown**, pick the role and click **Assign Role**:

- **(Beads)** → **Single Stain** (25)
- **FVS** → **Single Stain** (1)
- **Unstained** → **Unstained** (2)
- **Full stain** → **Full Panel** (1)

**Question.** Unmixing works on a **group**: it unmixes every sample in it with the same signatures. Which files belong in the tumour's group?

- All 29
- The two Tumour 2 tubes
- Only Tumour 2 Full stain

<details><summary>Answer</summary>

**The two Tumour 2 tubes**

The stained tumour, and the unstained tumour that shows its own glow. You'll see why that glow matters in Chapter 4.

</details>

**In AruFlow.** Make the group 📁 In the table, select **Tumour 2 Full stain** and **Tumour 2 Unstained** (Cmd/Ctrl-click the second), right-click them, and choose **Add to Group → New Group…**. Name it **Tumour**.

### 3. Signatures 🌈

**In AruFlow.** Click the **Spillover** tab at the top.

**In AruFlow.** Set **Group** to **Tumour**. The label beside it should say **Spectral · unmixing**: Karcytics saw 64 detectors for 26 dyes and knows this group needs unmixing, not compensation.

Step 1: the controls 🧪

Karcytics found the reference controls by their roles: 26 stained (25 beads and FVS440UV on cells) and 2 unstained. **Unstained (Cells)** is marked as the negative for the cell control. A bead tube needs no separate negative: it holds beads that caught no antibody, and those are its own.

Each signature is the positive events' light **minus** the matching negative's, so a control and its negative must be the same kind of particle.

**In AruFlow.** Click **Check signatures →**.

**In AruFlow.** Step 2: every dye's signature 📈

Each row is one dye's spectrum, built from its control. Click the **BV786** row: the chart below draws its signature across all 64 detectors.

**Question.** Look at the solid line. BV786 is brightest in one violet detector. What about the others?

- They're all zero
- Several detectors pick up part of its light
- Every detector reads it equally

<details><summary>Answer</summary>

**Several detectors pick up part of its light**

Its peak in V15, tails into V14 and V16, and small bumps elsewhere: under the UV and red lasers, which excite it a little too, and at V1-V3. That whole shape, not the peak, is what unmixing uses.

</details>

**In AruFlow.** Dyes that look alike 👯

The dashed line is BV786's closest **look-alike** in this panel. Now click **PerCP-Cy5.5**, a tandem dye: PerCP with a second dye attached.

**Question.** Its look-alike is **PerCP-eFluor 710**, another PerCP tandem, with a similarity near 0.9 (1 is the same shape). Can unmixing still tell them apart?

- No: anything this close is the same to it
- Yes, as easily as any two dyes
- Yes, from the detectors where they differ, at some cost

<details><summary>Answer</summary>

**Yes, from the detectors where they differ, at some cost**

Unmixing uses every detector, so two shapes that differ in a few slices still separate. The cost is spread: noise in one is more easily read as the other. Karcytics flags a pair above 0.95, and no method separates two dyes above about 0.9999.

</details>

**Question.** One row is flagged and listed first: **BV711**, a **dim control**. Its positive beads stand only a little above the negative ones. The tick box beside each dye decides whether its spectrum is used. What do you do with BV711?

- Keep it ticked, and treat BV711's own numbers with care
- Untick it, so a doubtful spectrum stays out

<details><summary>Answer</summary>

**Keep it ticked, and treat BV711's own numbers with care**

A dye that's in the sample has to be in the unmix. A dim control gives a noisier spectrum, so BV711 (CD64) is the marker to read cautiously; a brighter control would be the real fix, next time.

</details>

Panel health 🩺

Below the table, **panel health** gives one number for the whole set: how hard the 26 signatures are to pull apart together (a condition number). Low is good. One wrong spectrum is the usual reason it's high, which is why the checks come first, before any method.

### 4. Unmixing ⚗️

**In AruFlow.** Click **Choose a method →**.

**Question.** In F2, 6 dyes had 6 detectors: compensation solved each cell's 6 amounts exactly. Here 26 dyes meet 64 detectors. What changes?

- More readings than amounts, so it finds the amounts that fit them best
- Nothing: it's the same subtraction
- Each dye gets two or three detectors of its own

<details><summary>Answer</summary>

**More readings than amounts, so it finds the amounts that fit them best**

Compensation is the square case: one detector per dye, solved exactly. Unmixing has more equations than unknowns and finds the best fit. The extra detectors are the point: they're how look-alike dyes get told apart.

</details>

Two choices, already made for you ✅

- **Per-cell weighted least squares**: "best fit" weighs each detector by how noisy it is for that cell, so a bright detector's noise doesn't swamp the faint ones.
- **One autofluorescence spectrum**: tissue glows by itself. Karcytics measures that glow on **Tumour 2 Unstained** and unmixes it as one more signature, so it isn't mistaken for a dye.

**How it works** on a card plays the method on one of your own cells, if you'd like to see it.

**In AruFlow.** Click **Unmix Tumour**. It takes a little while: every cell's 64 readings become 27 amounts, 26 dyes and the glow.

Step 4: did it fit? 🔍

Each cell's 27 amounts, put back together, should give back its 64 readings. **Fit** says how many cells this fails for. A small share is normal: debris, doublets, a dye that wasn't on the list. A large share would mean a spectrum is missing or wrong.

The rest of this page, the FMO checks and fine-tuning, is B2's and B3's work.

### 5. The tumour, unmixed 🔬

**In AruFlow.** The 64 detector channels are gone: each dye has a channel of its own now, named for it. Click the **Gating** tab.

**In AruFlow.** Double-click **Tumour 2 Full stain** in the Sample List. Set **X** to **PerCP** (the dye on **CD45**, on every immune cell) and **Y** to **BB515** (on **EpCAM**, on the tumour's epithelial cells). If the axes look squashed, open **⚙ Transforms** and click **Auto-Range**.

**Question.** Where are the **immune cells** on this plot?

- High PerCP, low BB515
- High BB515, low PerCP
- High on both

<details><summary>Answer</summary>

**High PerCP, low BB515**

CD45 marks immune cells, EpCAM the tumour's epithelium. The events low on both are everything else: stromal cells, dead cells and debris, which gates before these would take out. Gating this tumour properly is B3's work.

</details>

Your prediction 🔮

You predicted: **(your answer)**.

Any of them. Each cell's 26 amounts are solved **together**: a PE spectrum carrying some PE-Cy5 makes the fit give PE-Cy5's light partly to PE, which pushes the dyes that share those detectors to compensate, and so on. One wrong control moves populations in channels that look unrelated. That's why Step 2 checks every signature before you unmix.

Course complete 🌈

- A dye is a **signature** across every detector, built from its reference control minus the matching negative.
- **Unmixing** finds the best fit of all the signatures to each cell. Compensation is its square case.
- Look-alike spectra cost spread, a dim control costs confidence, and one wrong control moves everything, so check before you unmix.
- Tissue glow is one more signature, measured on an unstained sample.

Next, **B2** checks a panel harder: a bad control on purpose, and the review.
