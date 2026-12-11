# FNK0104N gift-frame enclosure — fold-out flap version

**Status: slim fit-check prototype, not a verified production fit.** The vendor repository identifies FNK0104N as the 3.5-inch ST77922 touch model; its board image labels the panel 320×480 and shows the USB-C receptacle on a short edge. This design turns that edge down, so the screen is portrait. Source: https://github.com/Freenove/Freenove_ESP32_S3_Display

The public vendor files do not provide a dimensioned mechanical drawing. The current CAD uses estimated board dimensions of **52 × 94 mm** after rotation. The thinner setting uses a 12.6 mm rear pan and 1.8 mm bezel (14.4 mm at the main body; the bottom chin reaches 15.4 mm). This reduces clearance behind the board, so check the real board/component depth before printing the full case. Edit `board_w`, `board_h`, `screen_w`, `screen_h`, `rear_depth`, or `back_th` near the top of `freenove_frame.scad` if your measurements require it.

## Files

- `freenove_frame.scad` — editable parametric source. Set `PART` to `"rear"`, `"bezel"`, `"flap"`, or `"fit_gauge"` to export individual parts.
- `screen_fit_gauge.stl` — small, quick-print aperture gauge; check it against the actual lit display area.
- `rear_shell.stl` — slimmer enclosed back/sides with a rear cable pass-through and bottom-edge USB-C access notch.
- `front_bezel.stl` — slimmer front frame with the masked display aperture and a shallow raised chin.
- `fold_out_flap.stl` — broad lower-back flap reaching to within 0.5 mm of the frame bottom; its center notch aligns with the rear cable pass-through.

## Print / assembly

- All dimensions are millimetres. Suggested starting settings: 0.2 mm layers, 3 walls, 20% infill. No supports are intended.
- Print `rear_shell.stl` with its flat back on the build plate and cavity upward; print the bezel face-down; print the flap flat.
- Use four M3 self-tapping screws to join bezel to rear shell. Attach the flap with two M3×16 screws, washers, and locknuts through the side-to-side hinge bores. Tighten only enough to create pivot friction so the flap stays open.
- Place thin foam tape on the four internal support pads to retain the board without pressing on components. Rotate the board so its USB-C port faces the bottom notch. For a hidden cable route, feed the cable through the 16 × 9 mm rear slot and flap notch, then plug it into the bottom-facing port from inside before closing the case. The bottom notch remains available as an alternate cable path.
- Side ports are intentionally not exposed; the rear cable pass-through and bottom USB-C notch are the only cable openings.

Print the gauge first. The thinner cavity and rear cable route still need a full-size fit check, especially board/component depth, USB plug bend radius, flap clearance, and hinge friction.
