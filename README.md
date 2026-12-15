# QR Code Generator

3D-printable QR codes, published as a static web app on GitHub Pages.
OpenSCAD runs as WebAssembly directly in the browser; no server, no installation.

**Live:** https://michaelhq.github.io/qr-code-generator/

Based on the FreeCAD macro *QR-Code Generator* V1.03 (payload formats and design ideas); the geometry is rebuilt in OpenSCAD.

## Features
- **Content types:** link, Wi-Fi, contact (vCard 3.0), e-mail, phone, SMS, WhatsApp, Telegram, Signal, Threema, text, location
- Error correction L, M, Q or H (raised automatically when this needs no more modules); shows the encoded text,
  the QR version, the number of modules and the module size
- **Surface:** raised code on the plate, flat inlay (flush with the plate top) or recessed inlay
- **Design:** squares (touching or separate, with rounded corners) or dots; square or rounded finder patterns;
  quiet zone, plate margin, corner radius, plate thickness
- **Colours and printing**
  - *Several extruders / tool changer* (1 to 8): plate and code are parts of one object, each with its own extruder
  - *One extruder with colour change* (raised code only): a filament change at the top of the plate
- **3MF** for PrusaSlicer and EasyPrint, STL (geometry only)
- **Open in EasyPrint** and **Open in PrusaSlicer**: upload the 3MF to Prusa's import service and open it
  (approach and endpoint taken from [Ghost Studio](https://github.com/gzeus/3D-Ghost-Generator), MIT; the endpoint is not publicly documented by Prusa)
- Shareable links (without the Wi-Fi password); save and load all settings as a JSON file (including the Wi-Fi password)

## Colours in the slicers
| | Several extruders | One extruder |
|---|---|---|
| **EasyPrint** | parts on their extruders, colours from the generator | two colours on top of each other; EasyPrint offers *Color change* itself |
| **PrusaSlicer** | parts on their extruders; colours of your loaded filaments | colour change (`M600`) at the top of the plate, stored in the 3MF |
| **PrusaSlicer with template** | as above, with the tool colours from the generator | as above |

Open the 3MF in PrusaSlicer with *File → Open Project* (or *Open as project* when dropping it).

- EasyPrint reads the colours from `Metadata/Prusa_Slicer_full_spectrum.json`; PrusaSlicer ignores this file.
- PrusaSlicer loads the settings of a 3MF (`Metadata/Slic3r_PE.config`) only as a whole; values that are missing are
  replaced by defaults, which would replace your printer and filament profiles. A colour alone therefore cannot be set.
- **PrusaSlicer template (optional):** save an empty project in PrusaSlicer with your printer and filaments
  (*File → Save Project As*) and load it in the generator. The 3MF then contains these settings with only the tool
  colours (`extruder_colour`) replaced. The template is stored in your browser only. After a PrusaSlicer update,
  save and load it again.
- The colour change for one extruder uses an empty `Slic3r_PE.config`, so PrusaSlicer loads it as a project without
  changing any profile. EasyPrint ignores colour changes and pauses stored in a 3MF.

## Geometry
- Module size = code size / (number of modules + 2 × quiet zone); the info table shows it. Below 1 mm the code is hard to print;
  1.5 mm or more is safer with a 0.4 mm nozzle.
- Touching squares are one area: horizontal runs joined, separated by 0.005 mm where areas meet only at a corner
  (otherwise the outline would pinch to a point), corners rounded with `offset()`.
- Dots are at most 90 % of a module, so they never touch.
- Flat and recessed: the plate has a cavity with exactly the outline of the code; the code part fills it.
  At least 0.6 mm of plate stays below the inlay.

## Files
| File | Purpose |
|---|---|
| `model.scad` | Plate and code; the code is passed in as a string of `0`/`1` (`qr`), row by row |
| `content.js` | Content types, input fields, payload text and QR encoding |
| `config.js` | Title, parts, colour and extruder settings, 3MF export (extruders, colour change, template), info table |
| `index.html`, `app.js`, `style.css` | User interface, preview (three.js), STL and 3MF export |
| `prusa.js` | Upload to Prusa and hand-off to EasyPrint and PrusaSlicer |
| `worker.js` | Loads the engine and renders with `-D name=value` (Manifold backend) |
| `vendor/` | OpenSCAD (WebAssembly), three.js, fflate and the QR code library, see `vendor/README.md` |
| `fonts/` | `fonts.conf` and Liberation Sans for OpenSCAD |
| `scripts/update-vendor.ps1` | Downloads the pinned third-party files into `vendor/` and `fonts/` and checks them against `vendor/SHA256SUMS` |
| `scripts/test-local.ps1` | Local test server (PowerShell 7) |
| `.github/workflows/pages.yml` | Checks `vendor/SHA256SUMS` and publishes on every push to `main` |

## Third-party files
The site loads only files from this repository: no CDN, and nothing is downloaded during the deploy.
Versions, sources and licenses are listed in `vendor/README.md`. To update them, change the version in
`scripts/update-vendor.ps1` and run `.\scripts\update-vendor.ps1 -WriteHashes`.

## Local testing (Windows, PowerShell 7)
Run from the project folder:

    .\scripts\update-vendor.ps1      # once: downloads OpenSCAD, three.js, fflate and the fonts
    .\scripts\test-local.ps1         # http://localhost:8000 (Ctrl+C to stop)

## Planned
Blocks and capsules, diagonal bridges, type icons, outer frame, stand, magnets and hanger hole.

## Licenses
- Generator and model: MIT License (see `LICENSE`)
- QR encoding: [QR Code generator library](https://www.nayuki.io/page/qr-code-generator-library) by Project Nayuki, MIT (`vendor/qrcodegen/`)
- OpenSCAD (WebAssembly build in `vendor/openscad/`): GPL-2.0-or-later; source code: see `vendor/README.md`
- three.js, fflate (`vendor/`): MIT
- Liberation Sans (`fonts/`): SIL Open Font License 1.1
- QR Code is a registered trademark of DENSO WAVE INCORPORATED.
