# cameraScaffold

**A low-cost imaging platform for quantitative characterisation of scaffold surface macrotopography.**

Hardware designs, MATLAB source code and parameter settings for the platform described in:

> Marimon X., Saman-Sakkal E., Rodríguez R., Portela A., Cerrolaza M., Mateos M.A., Pérez-Antoñanzas R.
> *A Low-Cost Imaging Platform for Quantitative Characterisation of Scaffold Surface
> Macrotopography, with Potential Application in Craniofacial Tissue Engineering.*
> Medical & Biological Engineering & Computing (in press).

Code by the authors is released under the [MIT licence](LICENSE). Two third-party
functions are redistributed under their own terms — see
[`src/third_party/NOTICE.md`](src/third_party/NOTICE.md).

---

## What it does

The system acquires a single **zenithal (top-down) image** of a 3D-printed scaffold under
controlled ring illumination and segments it to quantify, for every detected pore:

| Output | Symbol | Units |
|---|---|---|
| Pore area | *A* | cm² |
| Pore perimeter | *P* | cm |
| Isoperimetric quotient | *C* = 4π*A*/*P*² | – (1 = circle, π/4 = square) |
| Square-normalised compactness | *C*ₑ = *C*/(π/4) = 16*A*/*P*² | – (1 = perfect square) |
| Penalised quality score | *C*ₚ | % (100 = square, 72.7 = circle) |

Outputs are an overlay image with numbered pores, a colour-indexed compactness map, and a
spreadsheet of per-pore area and perimeter.

> **Scope.** This is a **two-dimensional** measurement of the uppermost printed layer. It
> does not resolve internal 3D architecture, pore interconnectivity or through-thickness
> geometry. For those, use micro-CT.
>
> **Semi-automated, not fully automated.** Focus, aperture, monopod height, illumination
> level, crop region and segmentation threshold are set by the operator, and the
> pixel-per-centimetre scale must be calibrated for each working distance.

---

## Repository layout

```
cameraScaffold/
├── LICENSE                          MIT (authors' code)
├── CITATION.cff
├── README.md
├── src/
│   ├── a1_main_arduinoLight.m       set LED ring colour and brightness (Arduino)
│   ├── a2_main_focus.m              live preview loop for manual focusing
│   ├── a3_main_scaffold.mlx         MAIN ANALYSIS — Live Script, run this one
│   ├── image_adquire.m              capture → rotate → undistort → greyscale
│   ├── scaffoldfeat_whitebackground.m   labelling + area/perimeter, white stage
│   ├── scaffoldfeat_blackbackground.m   same, black stage
│   ├── scaffoldfeat.m               earlier variant, pixel units only
│   ├── compute_compactness.m        Eqs. 7–9 of the paper
│   └── third_party/
│       ├── lensdistort.m            radial distortion correction (J. de Vries)
│       ├── str2cell.m               string utility (not called by the pipeline)
│       └── NOTICE.md                provenance and licence status
├── hardware/
│   ├── BOM.md                       costed bill of materials
│   ├── stl/                         BaseSupport.STL, Camholder.STL — print these
│   └── cad/                         SolidWorks sources (.SLDPRT / .SLDASM)
├── data/example/                    put the example images here (see its README)
└── docs/
    ├── PARAMETERS.md                every operator-set value used in the paper
    └── protocol.md                  step-by-step acquisition protocol
```

---

## Requirements

### Software

| Product | Required? | Notes |
|---|---|---|
| MATLAB | **Yes** — commercial | R2024b used. `im2gray` requires ≥ R2020b |
| Image Processing Toolbox | **Yes** — commercial | `imrotate`, `imcrop`, `imbinarize`, `bwlabel`, `regionprops`, `imoverlay`, `label2rgb` |
| MATLAB Support Package for Raspberry Pi Hardware | Yes, for acquisition | free to licensed users |
| MATLAB Support Package for Arduino Hardware | Yes, for the LED ring | free to licensed users |
| Arduino add-on library `Adafruit/NeoPixel` | Yes, for the LED ring | installed with the Arduino support package |
| **Computer Vision Toolbox** | **Not required** | distortion is corrected by the bundled `lensdistort.m`, not by a camera-calibration object |

Install the support packages from **Home → Add-Ons → Get Hardware Support Packages**.

The analysis stage uses only standard image-processing primitives (Otsu thresholding,
connected-component labelling, region properties), so it can also be reproduced under
**GNU Octave** with the `image` package, or in **Python** with OpenCV / scikit-image
(`picamera2` replacing the Raspberry Pi support package for acquisition).

### Hardware

See [`hardware/BOM.md`](hardware/BOM.md) — approximately **€170 / US$190** excluding VAT,
the FDM printer, the host computer and software licences.

---

## Quick start

### 1 — Illumination

```matlab
run('src/a1_main_arduinoLight.m')
```
Creates the Arduino object on **COM9**, drives a 12-LED **GRB** NeoPixel ring on digital
pin **D6**, sets all LEDs to white and brightness to **0.05**.
*Change the COM port to match your machine.*

### 2 — Focus

```matlab
run('src/a2_main_focus.m')
```
Opens a live preview loop (640×480, rotated 180°) so the lens can be focused by hand.
Press **Ctrl+C** to leave the loop when the pore boundaries look sharp.
*Change the IP address to match your Raspberry Pi.*

### 3 — Analyse

Open **`src/a3_main_scaffold.mlx`** and run it section by section. It:

1. reads the image (`imread('images.png')` — or call `image_adquire(mypi)` to capture live);
2. crops to the scaffold (`crop_position`);
3. binarises with a threshold `level`;
4. calls `scaffoldfeat_whitebackground` → labelling, blob filtering, area and perimeter in cm;
5. draws the overlay with numbered pores and writes `featureTable.xlsx`;
6. calls `compute_compactness` → per-pore *C*ₚ and the colour-indexed map.

---

## Calibrating the pixel-per-centimetre scale

**Area trueness depends entirely on this value.** In the paper, the reference-grid assay
showed a systematic **underestimation of ~11.6%** attributable to this calibration and to
boundary assignment at the segmentation threshold.

The scale is hard-coded near the top of the `scaffoldfeat_*` functions:

```matlab
distance   = 193.01;          % pixels per centimetre at the working distance used
cmPerPixel = (1 / distance);
```

To recalibrate:

1. Place a printed grid of known square side length (0.5 cm was used) on the stage.
2. Set the monopod to the working height you will use for your specimens — **do not change
   it afterwards**.
3. Run the pipeline on the grid image (`imtool` is handy for reading off pixel distances).
4. Set `distance` so that the measured area matches the nominal area.

Repeat whenever the monopod height, the lens or the capture resolution changes.

---

## Known issues and things a user should check

These are recorded openly rather than left for the reader to discover.

- **`scaffoldfeat*.m`, scaffold filtering.** `props_scaffold` is computed from `L_pores`
  rather than `L_scaffold`, so the index list used to filter the scaffold body is derived
  from the pore label matrix. This does not affect the per-pore area, perimeter or
  compactness outputs, but the returned `scaffoldArea` / `scaffoldProps` should be treated
  with care.
- **Threshold.** `a3_main_scaffold.mlx` uses a fixed `level = 0.757` for the published
  example rather than calling `graythresh`. Substitute `level = graythresh(image_crop)` for
  a per-image Otsu threshold, and inspect the binarised preview before accepting it.
- **Capture resolution.** Images are acquired at **640×480**, well below the sensor's
  12.3 MP. Small pores therefore cover few pixels, which is why repeatability degrades for
  the smallest pores. Raising the resolution requires recalibrating `distance`.
- **Hard-coded connection settings.** `a2_main_focus.m` contains a static IP
  (`169.254.121.215`) and the default Raspberry Pi credentials. Change both for your own
  setup, and do not reuse default credentials on a networked device.
- **`str2cell.m`** is bundled but is not called by the pipeline.

---

## Citing

Please cite the paper, and optionally the software (see [`CITATION.cff`](CITATION.cff)).

## Licence

Code written by the authors: **MIT**, see [LICENSE](LICENSE). The STL and CAD files are
released under the same terms. Third-party functions in `src/third_party/` remain under
their original licences — see [`src/third_party/NOTICE.md`](src/third_party/NOTICE.md).
