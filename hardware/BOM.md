# Bill of materials

Manufacturer list prices in each currency, retrieved **August 2026**, excluding VAT and
local sales tax. The two columns are not currency conversions of one another.

| Component | Supplier | € (ex VAT) | US$ (ex VAT) |
|---|---|---|---|
| Raspberry Pi 3 Model B+ single-board computer | Raspberry Pi | 34.37 | 35.00 |
| Raspberry Pi High Quality Camera (12.3 MP, Sony IMX477) | Raspberry Pi | 43.61 | 50.00 |
| Raspberry Pi 6 mm wide-angle lens, CS-mount | Raspberry Pi | 21.64 | 25.00 |
| Adafruit NeoPixel Ring, 12 × 5050 RGB LED, 37 mm (ID 1643) | Adafruit | 7.79 | 8.95 |
| Arduino Uno Rev3 (A000066) | Arduino | 24.02 | 27.60 |
| microSD card, 32 GB, class 10 / A1 | various | 16.00 | 18.00 |
| Official 5.1 V / 2.5 A micro-USB power supply | Raspberry Pi | 5.80 | 8.00 |
| PLA filament, 1.75 mm (≈150 g) | consumable | 3.27 | 3.75 |
| TPU filament, 1.75 mm (≈20 g) | consumable | 0.56 | 0.64 |
| Jumper wires, breadboard, M3 fasteners | various | 13.00 | 15.00 |
| **Total** | | **≈170** | **≈190** |

Including 21% EU VAT the total is approximately **€205**. Excluded: the FDM 3D printer
used to produce the mount, the host computer, and the MATLAB / Image Processing Toolbox
licences.

## Printed and machined parts

| File | Material | Notes |
|---|---|---|
| `stl/Camholder.STL` | PLA | Camera holder / monopod head |
| `stl/BaseSupport.STL` | PLA | Base support |
| — | TPU | Flexible LED-ring adapter, printed from the ring geometry; see `cad/` |

Print the stage in **black or white** to maximise contrast against the specimen: the
pipeline provides a `scaffoldfeat_whitebackground` and a `scaffoldfeat_blackbackground`
variant, which differ in which polarity is treated as pore.

## CAD sources

`cad/` contains the SolidWorks parts and assembly:

| File | Part |
|---|---|
| `CamHolder.SLDPRT` | camera holder |
| `BaseSupport.SLDPRT` | base support |
| `Floor.SLDPRT` | imaging stage |
| `Assembly.SLDASM` | full assembly |
| `Raspberry Pi HQ Camera.SLDPRT` | camera body, for fit checking — see `src/third_party/NOTICE.md` if this model came from an external library |

## Wiring

- NeoPixel ring: data → Arduino digital pin **D6**; 5 V and GND → Arduino rails.
- Camera: CSI ribbon → Raspberry Pi camera port.
- Arduino → host computer by USB (`COM9` in the published configuration).
- Raspberry Pi → host computer over Ethernet/Wi-Fi (static IP in the published
  configuration).

## Notes

- The **Raspberry Pi 3 Model B+ is not end-of-life**; the manufacturer states production
  until at least January 2030.
- Substituting a **Raspberry Pi 5 (2 GB)** requires a 27 W USB-C supply and a 22-pin to
  15-pin CSI FPC cable, raising the total to ≈ €204 / US$231.
