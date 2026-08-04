# Third-party code

These files were **not** written by the authors of this repository and are **not**
covered by the MIT licence in `LICENSE`. They are redistributed here so that the
analysis pipeline runs out of the box.

---

## `lensdistort.m`

- **Author:** Jaap de Vries
- **Origin:** MATLAB Central File Exchange (submission *lensdistort*), created 31 Aug 2012
- **Used for:** correction of radially symmetric barrel distortion — called from
  `src/image_adquire.m` as `lensdistort(I_rotar, -0.15)`
- **Model:** with its default `ftype = 4`, the function applies
  `s = r .* (1 + k .* r.^2)`, which is Eq. 1 of the paper. Default interpolation is
  `cubic`, default border handling is `crop`.

> **ACTION REQUIRED BEFORE PUBLISHING THE REPOSITORY:** the copy bundled here carries no
> licence header. Download the original submission from the MATLAB File Exchange and add
> its `license.txt` to this folder as `lensdistort-LICENSE.txt`. File Exchange submissions
> are normally BSD-2-Clause, but the licence that ships with the submission is the one that
> governs — do not assume it. If the licence cannot be established, remove this file and
> have users download it themselves, with the README pointing to the File Exchange entry.

---

## `str2cell.m`

- **Origin:** MATLAB Central File Exchange utility (file dated 2009)
- **Used for:** nothing — it is **not called** anywhere in the pipeline.

> **RECOMMENDATION:** delete this file. It is unused, and removing it removes a licensing
> question you do not need to answer.

---

## `hardware/cad/Raspberry Pi HQ Camera.SLDPRT`

If this CAD model was downloaded from a third party (GrabCAD, the Raspberry Pi
mechanical drawings, a component library) rather than drawn by the authors, its terms of
use apply and should be stated here. If the authors drew it, say so and it falls under the
repository MIT licence.
