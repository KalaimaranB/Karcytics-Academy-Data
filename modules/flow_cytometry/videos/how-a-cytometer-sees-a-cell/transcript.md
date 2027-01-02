# How a cytometer sees a cell

Transcript, made from the captions.

Imagine a tube holding a few million immune cells. A flow cytometer will measure every single one of them... one at a time, thousands every second. And each cell? It ends up as a single point on a plot. Let's follow one cell, all the way from the tube to that point.

First, the cytometer draws the sample up from the tube, through a thin probe, and into the flow cell. There, a faster stream of sheath fluid wraps around the sample, and squeezes the cells into single file. This is called hydrodynamic focusing. Now, one by one, each cell crosses a laser beam. Every particle that crosses is recorded as an event. Usually, that's one cell... but it can also be debris, or two cells stuck together.

When our cell crosses the laser, it scatters the laser light in every direction. The cytometer collects that light in two places. Light that carries straight on, nearly in line with the beam, goes to the forward scatter detector. A small bar blocks the laser beam itself, so only the light scattered by the cell gets through. Light that leaves at the side is gathered by a lens, at right angles to the beam, and sent down its own path, to more detectors. So, what is a detector? It's a sensor that turns light into an electrical signal. The more light that hits it, the bigger the signal.

Our cell crosses the laser in just a few millionths of a second. So the light, and the signal, rise and fall: each detector records a pulse. The cytometer measures the pulse's height, its area, and its width. Forward scatter roughly tracks the cell's size. Side scatter roughly tracks what's inside: the granules, the nucleus, its internal complexity. So now, our cell has two numbers. Put those two numbers on a plot, forward scatter across, and side scatter up... and our cell becomes a single dot. Do that for thousands of cells, and groups appear! Small, smooth lymphocytes sit low. Granular cells sit high. And debris piles up in the corner.

Here's a question for you. A large, granular cell and a small, smooth one cross the laser. Which one gives more side scatter?

The granular one! All those granules scatter light out to the side.

Scatter tells you about size and shape. But to tell cell types apart, we add colour. Before the sample goes in, it's stained with antibodies. Each antibody binds one marker, like C D forty-five, and carries a fluorescent dye. When the laser light hits the dye, the dye absorbs it... and gives light back at a longer wavelength, a different colour. This is fluorescence. That coloured light leaves the cell at the side too, mixed in with the side scatter. So, along the side path, mirrors and filters sort the light by colour, and each colour band goes to its own detector.

Now, a detector doesn't know anything about C D forty-five. It only measures how much light arrives in its own colour band. We know what that number means because we chose the dye: our C D forty-five antibody carries a dye that glows in this band. So this detector tells us how much C D forty-five our cell carries. Plot that against side scatter... and the leukocytes, the cells carrying C D forty-five, stand out from everything else. But there's a catch. Emission spectra are broad, with long tails, and neighbouring dyes overlap. So a detector also catches a little light from a neighbouring dye. That's called spillover.

Think about this one. Dye A spills into detector B. A cell carries only dye A. What will detector B report?

Some signal... even though there's no dye B at all! Course one shows you how compensation corrects for this.

For every event, the cytometer saves a row of numbers: one for each detector, with the scatter values first. Thousands of rows make one F C S file. Fluorescence covers a huge range, from almost nothing to many thousands of times brighter. So plots usually use a log-like axis, where each step is ten times the last. Remember this one: the display is not the data. Switch between a linear, a log, or a logicle axis, and the picture changes. The numbers underneath? They never change. You'll also see values below zero. Don't worry, that's normal! The instrument subtracts background, and compensation subtracts spillover. So a cell with no dye ends up scattered around zero, and some land just below it. It's noise around nothing, not an error.

So that's the journey: from a tube, to a stream, to a pulse of light, to a number... to a dot on a plot. Next time, we'll turn those dots into biology.
