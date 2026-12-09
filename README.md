# Dear_data_project for University.
This is a repo for my year one Computer Science dear data project where I collect data the different kinds of spectacles people wear that I encounter in my daily life including university commute and other places. 
I then use processing to visualise it in a fun and creative way.
Data collection was down through a GitHub pages hosted HTML form connected to a google sheets spreadsheet to record the entries.
The purpose of hosting the form on GitHub pages was to be able to access an updated form on my phone instantly after any changes are made through the laptop.
I found that the form often needed editing and addition of options throughout the project.

link to data collection form; https://theanesh-j.github.io/Glass-data-input-form-/

# Dear Data 100 — Glasses Flower

An interactive Processing sketch that turns a personal dataset of glasses observations into an animated 3D flower.

## What you are looking at

The flower grows outward from its centre as the observations play in date-and-time order. Each observation reveals or recolours a petal using the recorded frame colour. The centre changes colour to represent the glasses type. The flower has 22 outer petals and 11 inner petals; after all 33 are visible, later observations update petals in sequence.

The sketch starts playing automatically, so no interaction is required to watch it. Use the controls below to pause or explore the 3D view.

## Controls

- **P** — pause or resume the sketch and its timeline.
- **B** — turn the Perlin-noise bloom motion on or off.
- **Space** — show or hide the 3D axes.
- **Hold Z** — rotate the flower around the Z axis.
- **Drag the mouse** — rotate the view.

The `playbackSpeed` variable in `flower.pde` adjusts timeline speed. A value of `1.0` is the baseline; `2.0` is twice as fast.

## Processing tabs

- **`flower.pde`** — creates and arranges petals, advances the timeline, and handles animation and controls.
- **`Petal.pde`** — defines the `Petal` class, its 3D mesh, and the frame-colour mapping.
- **`DataLoader.pde`** — loads the CSV, reads observation fields, and parses date/time values.

Place `Dear -Data-Glasses - Sheet1-5.csv` in the sketch's `data/` folder. The loader expects the columns `Date`, `Time`, `Shape`, `Frame Style`, `Colour`, `Type`, `Location`, and `Notes`.

## Current data mappings

- **Date and Time** determine observation order and playback timing.
- **Colour** changes the observation's petal colour.
- **Type** changes the flower-centre colour.
- **Shape**, **Frame Style**, and **Location** are available in the data but are not currently represented visually.
- **Notes** are intentionally not used.

The sketch uses Processing Java mode with the `P3D` renderer and HSB colour mode.
