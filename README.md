# FNK0104N gift-frame enclosure — fold-out flap version

**Status: fit-check prototype, not a verified production fit.** The vendor repository identifies FNK0104N as the 3.5-inch ST77922 touch model; its board image labels the panel 320×480 and shows the USB-C receptacle on a short edge. This design turns that edge down, so the screen is portrait and the cable exits the bottom. Source: https://github.com/Freenove/Freenove_ESP32_S3_Display

The public vendor files do not provide a dimensioned mechanical drawing. The current CAD uses estimated board dimensions of **52 × 94 mm** after rotation. Before printing the full case, measure your board and compare it with the small gauge. If the board differs, edit `board_w`, `board_h`, and (if needed) `screen_w`, `screen_h` near the top of `freenove_frame.scad`, then export again.

## Files

- `freenove_frame.scad` — editable parametric source. Set `PART` to `"rear"`, `"bezel"`, `"flap"`, or `"fit_gauge"` to export individual parts.
- `screen_fit_gauge.stl` — small, quick-print aperture gauge; check it against the actual lit display area.
- `rear_shell.stl` — enclosed back and sides with the lower-flap recess and bottom USB-C notch.
- `front_bezel.stl` — front frame with the masked display aperture and a small raised chin beside the cable opening.
- `fold_out_flap.stl` — broad lower-back flap, hinged near the middle of the frame; no A-shaped stand.

## Print / assembly

- All dimensions are millimetres. Suggested starting settings: 0.2 mm layers, 3 walls, 20% infill. No supports are intended.
- Print `rear_shell.stl` with its flat back on the build plate and cavity upward; print the bezel face-down; print the flap flat.
- Use four M3 self-tapping screws to join bezel to rear shell. Attach the flap with two M3×16 screws, washers, and locknuts through the aligned side-to-side hinge bores. Tighten only enough to create pivot friction so the flap stays open; the small finger scoop is for opening it.
- Place thin foam tape on the four internal support pads to retain the board without pressing on components. Rotate the board so its USB-C port faces the bottom notch. The open flap leaves the centered cable path clear.
- Side ports are intentionally not exposed; only the bottom USB-C route is open. The hinge bores are at the side margins and are for the pivot hardware.

Print the gauge first. A full-size test print is still needed to confirm board depth, retention, hinge friction, flap clearance, and cable access before printing the second enclosure.
