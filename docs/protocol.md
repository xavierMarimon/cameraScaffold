# Acquisition and analysis protocol

## 0 — One-off assembly

1. Print `hardware/stl/Camholder.STL` and `BaseSupport.STL` in PLA, and the LED-ring
   adapter in TPU. Print the stage in black or white for maximum contrast.
2. Fit the Raspberry Pi High Quality Camera with the 6 mm CS-mount lens and mount it
   looking **downwards**; the pipeline rotates the frame 180° to compensate.
3. Clip the NeoPixel ring into the TPU adapter around the lens barrel and wire it to the
   Arduino (data on D6, 5 V and GND on the rails).
4. Connect the camera ribbon to the Pi CSI port and the Arduino to the host by USB.
5. In MATLAB: **Home → Add-Ons → Get Hardware Support Packages** → install the Raspberry Pi
   and Arduino support packages, including the `Adafruit/NeoPixel` add-on library.

## 1 — Per-session calibration

> This is the one-off cost of a session; record it separately from per-specimen time.

1. Run `src/a1_main_arduinoLight.m`. Check the COM port matches your machine. Brightness
   0.05, white, all 12 LEDs.
2. Run `src/a2_main_focus.m`. Check the Pi IP address matches. With the live preview
   running, adjust **focus** and **aperture** by hand until the pore boundaries are sharp.
3. Set the **monopod height** so the whole scaffold fits with a margin, and do not change
   it again during the session.
4. **Calibrate the scale.** Image a printed grid of certified square side length and set
   `distance` (px/cm) in the `scaffoldfeat_*` function so the measured area matches the
   nominal area. Skipping this is the single largest source of systematic error — an
   uncalibrated system underestimated pore area by ~11.6% in our reference assay.

## 2 — Per specimen

1. Place the scaffold flat on the stage, centred under the lens.
   - **Transparent or low-contrast specimens** (hydrogel, silica–gelatin inks) must be
     stained. We used methylene blue at 50 µL per 5 mL of ink, added before printing.
   - Choose the `scaffoldfeat_whitebackground` or `..._blackbackground` variant to match
     the stage colour.
2. Acquire the image, either with `image_adquire(mypi)` for a live capture or by reading a
   saved file in `a3_main_scaffold.mlx`.
3. Set `crop_position` to enclose the scaffold. `imcrop(I_gray)` with no second argument
   lets you draw it interactively and returns the rectangle.
4. Set the binarisation `level`. Use `graythresh(image_crop)` for a per-image Otsu
   threshold, and inspect the binarised preview before accepting it. **Record whether you
   adjusted it manually** — it is an operator-dependent step.
5. Check the overlay: pores filled, red pore boxes, green scaffold box, numbers matching
   the spreadsheet rows. The boxes are indicators only and are not used in the measurement.
6. `featureTable.xlsx` contains one row per pore with area (cm²) and perimeter (cm);
   `compute_compactness` returns *C*ₚ per pore and the colour-indexed map.

## 3 — Interpreting compactness

| *C*ₚ | Meaning |
|---|---|
| 100 % | Perfect square pore — target geometry |
| 85–99 % | Mild rounding or mild boundary irregularity |
| 72.7 % | Perfectly circular pore |
| < 70 % | Substantial deformation: filament spreading, wall erosion, print shearing |

*C*ₚ penalises departure from the square target **symmetrically** — a pore rounder than a
square and one equally more convoluted score the same. To distinguish them, report *C*ₑ as
well: *C*ₑ > 1 means over-rounded, *C*ₑ < 1 means convoluted.

*C*ₑ is the reciprocal of the printability index Pr = P²/(16A) used in the bioink
shape-fidelity literature, so Pr = 1/*C*ₑ if you need to compare with published values.

## 4 — Limitations to keep in view

- Two-dimensional projected geometry of the **uppermost printed layer** only.
- The distortion coefficient *k* = −0.15 is specific to the lens and working distance.
- Area trueness depends on the manual pixel-per-centimetre calibration.
- Capture is at 640 × 480, so small pores cover few pixels and their repeatability is
  correspondingly worse.
