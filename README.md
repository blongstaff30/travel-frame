# FNK0104N gift-frame enclosure — fold-out flap version

**Status: slim fit-check prototype, not a verified production fit.** The vendor repository identifies FNK0104N as the 3.5-inch ST77922 touch model; its board image labels the panel 320×480 and shows the USB-C receptacle on a short edge. This design turns that edge down, so the screen is portrait. Source: https://github.com/Freenove/Freenove_ESP32_S3_Display

The public vendor files do not provide a dimensioned mechanical drawing. The current CAD uses estimated board dimensions of **52 × 94 mm** after rotation. The slim setting uses a 12.6 mm rear pan and 1.8 mm front shell (**14.4 mm overall**); the front face has a flat outer surface, no screw holes or proud features, and a press-in snap fit. Check the real board/component depth before printing the full case. Edit `board_w`, `board_h`, `screen_w`, `screen_h`, `rear_depth`, or `back_th` near the top of `freenove_frame.scad` if your measurements require it.

## Files

- `freenove_frame.scad` — editable parametric source. Set `PART` to `"rear"`, `"bezel"`, `"flap"`, or `"fit_gauge"` to export individual parts.
- `screen_fit_gauge.stl` — small, quick-print aperture gauge; check it against the actual lit display area.
- `rear_shell.stl` — slimmer enclosed back/sides with a rear cable pass-through and bottom-edge USB-C access notch.
- `front_bezel.stl` — flat flush front shell with only the display aperture; press-in fit with hidden internal snaps.
- `fold_out_flap.stl` — broad lower-back flap reaching to within 0.5 mm of the frame bottom; its center notch aligns with the rear cable pass-through.

## Print / assembly

- All dimensions are millimetres. Suggested starting settings: 0.2 mm layers, 3 walls, 20% infill. PETG is recommended for the snap tabs; test the press fit before assembling the electronics.
- Print `rear_shell.stl` with its flat back on the build plate and cavity upward; print `front_bezel.stl` face-down so the hidden snaps build upward; print the flap flat.
- Press the front shell evenly into the rear pan until the four hidden side snaps engage. The front is retained without screws, holes, or raised trim. Attach the flap with two M3×16 screws, washers, and locknuts through the side-to-side hinge bores; adjust them for pivot friction.
- Place thin foam tape on the four internal support pads to retain the board without pressing on components. Rotate the board so its USB-C port faces the bottom notch. For a hidden cable route, feed the cable through the 16 × 9 mm rear slot and flap notch, then plug it into the bottom-facing port from inside before closing the case. The bottom notch remains available as an alternate cable path.
- Side ports are intentionally not exposed; the rear cable pass-through and bottom USB-C notch are the only cable openings.

Print the gauge first. The thin cavity, snap fit, and rear cable route need a physical fit check, especially board/component depth, latch engagement, USB plug bend radius, flap clearance, and hinge friction.
