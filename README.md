# FNK0104N gift-frame enclosure — measured-fit prototype

The enclosure now uses the FNK0104N’s measured board outline and mounting pattern from a community build guide: 101.5 × 54.5 × 1.6 mm, four Ø3.0 mm holes on 94.5 × 47.9 mm pitch, 83 × 55 mm screen glass, 4 mm screen rise, and up to 6 mm of underside components.[3] The Freenove listing identifies the 3.5-inch IPS-touch variant.[2] This is a third-party mechanical measurement, not a Freenove dimensioned drawing.

The board is rotated portrait with USB-C at the bottom. Four M2.5 screws clamp its mounting holes to hidden heat-set inserts, so the PCB is positively retained instead of relying on foam friction. The body is about **16.7 mm** thick; its rear cavity is sized around the measured screen/component stack. The flush front face has only the display aperture and presses into hidden snap pockets. The bottom USB-C opening is 13 × 8 mm, based on the community fit-tested enclosure; an internal relief clears the plug body, and the rear pass-through plus flap notch supports the hidden cable route.[1][3]

## Files

- `freenove_frame.scad` — editable parametric source. Set `PART` to `"rear"`, `"bezel"`, `"flap"`, or `"fit_gauge"` to export individual parts.
- `screen_fit_gauge.stl` — small, quick-print aperture gauge; check it against the actual lit display area.
- `rear_shell.stl` — rear pan with four board-mount posts/inserts, a 13 × 8 mm bottom USB-C aperture, an internal plug relief, and a rear cable pass-through.
- `front_bezel.stl` — flat flush front with the full panel opening and four hidden press-in snaps.
- `fold_out_flap.stl` — lower-back hinged flap reaching to within 0.5 mm of the frame bottom; its center notch clears the rear cable route.

## Print / assembly

- All dimensions are millimetres. Suggested starting settings: 0.2 mm layers, 3 walls, 20% infill. PETG is recommended for the snap tabs; test the press fit before assembling electronics.
- Print `rear_shell.stl` with its flat back on the build plate and cavity upward; print `front_bezel.stl` face-down so the hidden snaps build upward; print the flap flat.
- Install four M2.5 heat-set inserts (nominal 3.5 × 4 mm) in the internal posts. Place the board on the posts and secure it through its four mounting holes with four M2.5 × 6 mm screws from the display side; their heads are hidden behind the solid front bezel border. Press the front shell into the rear pan until all four hidden snaps engage. The front stays unpierced. The flap pivots on two recessed M3 × 8 mm screws threaded into blind plastic pilots. Their heads are inside the hinge knuckles, with no external washers or locknuts; adjust the screws for pivot drag.
- For the neat cable route, feed the cable through the 16 × 9 mm rear slot and flap notch, then plug it into the bottom-facing port from inside before closing the case. The bottom port aperture is only 13 × 8 mm; the hidden internal relief provides plug-body clearance.
- The side ports are covered; the bottom USB-C aperture and rear cable pass-through are the intended cable openings.

The board outline and hole pitch are sourced from a community build guide, not an OEM mechanical drawing. Print the gauge and a full-size fit check first; confirm that the actual board holes, component clearance, USB-C alignment, insert size, and snap force match before printing the second enclosure.

## Sources

[1] https://github.com/fvdschrier-creator/freenove-fnk0104n-esp32-s3-case-and-schematics — Community FNK0104N enclosure and build guide
[2] https://store.freenove.com/products/fnk0104 — Freenove FNK0104 product page
[3] https://raw.githubusercontent.com/fvdschrier-creator/freenove-fnk0104n-esp32-s3-case-and-schematics/main/FKN0104N_Case/Freenove_FNK0104N_bouwgids_v2.pdf — FNK0104N enclosure build guide PDF
