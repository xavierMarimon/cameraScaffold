# Parameters used in the published study

Every operator-set value, with the file and line where it lives. Values marked
**SETUP-SPECIFIC** must be re-determined if the optics, working distance or capture
resolution change.

## Illumination — `src/a1_main_arduinoLight.m`

| Parameter | Value |
|---|---|
| Arduino board / port | Uno, `COM9` **(change for your machine)** |
| NeoPixel data pin | `D6` |
| Number of LEDs | 12 |
| LED type | `GRB` |
| Colour | white, all 12 LEDs |
| Brightness (normalised) | **0.05** |

## Acquisition — `src/a2_main_focus.m`, `src/image_adquire.m`

| Parameter | Value |
|---|---|
| Raspberry Pi address | `169.254.121.215`, user `pi` **(change for your machine)** |
| Capture resolution | **640 × 480** |
| Rotation | 180°, `bilinear` interpolation |
| Distortion coefficient *k* | **−0.15** — **SETUP-SPECIFIC** (6 mm CS-mount lens at the working distance used) |
| Distortion model | `lensdistort` default `ftype = 4`: `s = r(1 + k r²)`, i.e. Eq. 1 of the paper; `cubic` interpolation, `crop` border |
| Greyscale conversion | `im2gray` (Rec. 601 luma: 0.2989 R + 0.5870 G + 0.1140 B) |

## Segmentation — `src/a3_main_scaffold.mlx`

| Parameter | Value |
|---|---|
| Crop rectangle | `[0.5 0.5 396 402]` — **SETUP-SPECIFIC** |
| Binarisation threshold `level` | **0.757** — fixed for the published example; replace with `graythresh(image_crop)` for a per-image Otsu threshold |

## Feature extraction — `src/scaffoldfeat_whitebackground.m`

| Parameter | Value |
|---|---|
| Pixel scale `distance` | **193.01 px/cm** — **SETUP-SPECIFIC**; `cmPerPixel = 1/distance` |
| Pore area filter | 20 px² < *A* < 8000 px² |
| Scaffold-body filter | *A* > 8000 px² |
| Connectivity | `bwlabel` default (8-connectivity) |

`src/scaffoldfeat_blackbackground.m` is the black-stage variant and uses
`distance = 180 px/cm` and a pore filter of 20–300 px².

## Compactness — `src/compute_compactness.m`

Implements, per pore *k*:

```
C(k)   = A(k) / ( P(k)^2 / (4*pi) )          % Eq. 7, isoperimetric quotient
C_e(k) = C(k) / (pi/4)                        % Eq. 8, square-normalised
C_p(k) = 100 * C_e(k)                if C_e <= 1
       = 100 * (2 - C_e(k))          if C_e >  1   % Eq. 9, penalised score
```

Reference values: perfect square → *C*ₚ = 100 %; circle → 72.7 %; regular hexagon →
84.5 %; equilateral triangle → 77.0 %.

Display range of the compactness map: `caxis([70 99])`, colormap `jet(256)`.

## Outputs

| File | Content |
|---|---|
| `foto inicial.jpg` | cropped greyscale image beside its binarised version |
| `foto analizada 1.jpg` | overlay with numbered pores, red pore boxes, green scaffold box |
| `featureTable.xlsx` | one row per pore: `area_pores_cm2`, `peri_pores_cm` |
