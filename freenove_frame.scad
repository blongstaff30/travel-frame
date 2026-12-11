// Freenove FNK0104N gift-frame enclosure — first-pass, parametric prototype.
// Units: mm. Designed in portrait so the USB-C receptacle shown at the board's
// short edge can face downward. Verify board width/height and USB location with
// calipers before printing the final enclosure; change the parameters below.
// Licensed for personal use; not a Freenove product.

$fn = 48;
PART = "rear"; // "rear", "bezel", "stand", "fit_gauge", or "preview"

// --- Fit assumptions (provisional until measured) ---
board_w = 52.0;       // board width after rotating USB edge to bottom
board_h = 94.0;       // board height after rotation
screen_w = 50.4;      // visible-area aperture; adjust after checking actual panel
screen_h = 75.4;

// --- Enclosure ---
case_w = 78.0;
case_h = 128.0;
case_r = 5.0;
wall = 2.4;
back_th = 2.4;
rear_depth = 15.6;
front_th = 2.4;

// --- Openings / hardware ---
usb_w = 17.0;         // centered, generous bottom cable notch
usb_in = 10.0;        // notch depth into bottom edge
usb_z0 = 4.5;         // vertical range through the rear pan
usb_z1 = 13.0;
front_screw_x = 33.0;
front_screw_y = 55.0;
stand_pivot_x = 14.0;
stand_pivot_y = 53.0;
stand_screw_d = 3.3;  // M3 clearance in stand and rear wall
front_screw_clear = 3.3;
front_boss_pilot = 2.5; // M3 self-tapping into printed boss

// Rounded rectangle centered at origin.
module rr2d(w, h, r) {
    offset(r=r) square([w-2*r, h-2*r], center=true);
}

module ring2d(ow, oh, orad, iw, ih, irad) {
    difference() {
        rr2d(ow, oh, orad);
        rr2d(iw, ih, irad);
    }
}

module screw_xy(x, y, d, z0, h) {
    translate([x, y, z0]) cylinder(d=d, h=h);
}

module rear() {
    difference() {
        union() {
            // Open-front rear pan, printed back-down with the cavity facing up.
            difference() {
                linear_extrude(height=rear_depth)
                    rr2d(case_w, case_h, case_r);
                translate([0,0,back_th])
                    linear_extrude(height=rear_depth-back_th+0.2)
                        rr2d(case_w-2*wall, case_h-2*wall, max(1,case_r-wall));
            }

            // Reinforced front-to-back screw towers in the four outer corners.
            for (sx=[-1,1], sy=[-1,1])
                translate([sx*front_screw_x, sy*front_screw_y, back_th])
                    cylinder(d=7.2, h=rear_depth-back_th);

            // Low board-edge support pads. Add thin foam tape here after fitting.
            for (sx=[-1,1], sy=[-1,1])
                translate([sx*(board_w/2+0.5)-3.0, sy*(board_h/2-5.0)-2.5, back_th])
                    cube([6.0,5.0,1.2]);

        }

        // Open USB-C tunnel through the bottom edge. The notch clears the plug
        // and cable even when the stand is deployed.
        translate([-usb_w/2, -case_h/2-1, usb_z0])
            cube([usb_w, usb_in+2, usb_z1-usb_z0]);

        // M3 self-tapping front-bezel screws.
        for (sx=[-1,1], sy=[-1,1])
            screw_xy(sx*front_screw_x, sy*front_screw_y, front_boss_pilot, -0.1, rear_depth+0.2);

        // Stand pivot bores with captive M3 hex-nut pockets on the cavity side.
        for (sx=[-1,1]) {
            screw_xy(sx*stand_pivot_x, stand_pivot_y, stand_screw_d, -0.1, back_th+0.2);
            translate([sx*stand_pivot_x, stand_pivot_y, 0.15])
                cylinder(d=5.8, h=2.35, $fn=6);
        }
    }
}

module bezel() {
    difference() {
        union() {
            // Main visible frame face.
            linear_extrude(height=front_th)
                rr2d(case_w, case_h, case_r);

            // Alignment skirt on the rear side; it nests inside the pan wall.
            translate([0,0,-1.8])
                linear_extrude(height=1.8)
                    ring2d(case_w-2*wall-0.5, case_h-2*wall-0.5,
                           max(1,case_r-wall),
                           case_w-2*wall-5.0, case_h-2*wall-5.0,
                           max(1,case_r-wall-1.5));

            // Raised bottom-chin shoulders, split around the USB opening.
            for (sx=[-1,1])
                translate([sx*(usb_w/2+1.5+((case_w-usb_w)/2-5.0)/2)-((case_w-usb_w)/2-5.0)/2, -case_h/2, front_th-0.01])
                    cube([(case_w-usb_w)/2-5.0, 8.0, 2.0]);
        }

        // Display window, sized to mask the PCB and show only the panel area.
        translate([0,0,-2.1])
            linear_extrude(height=front_th+4.2)
                rr2d(screen_w, screen_h, 1.5);

        // Four bezel screw clearances.
        for (sx=[-1,1], sy=[-1,1])
            screw_xy(sx*front_screw_x, sy*front_screw_y,
                     front_screw_clear, -2.1, front_th+4.2);

        // Cable path continues through the bezel's lower edge.
        translate([-usb_w/2, -case_h/2-1, -2.1])
            cube([usb_w, usb_in+2, front_th+4.2]);
    }
}

// Capsule-style 2D strut between two coordinates.
module strut2d(a, b, d) {
    hull() {
        translate(a) circle(d=d);
        translate(b) circle(d=d);
    }
}

module stand2d() {
    union() {
        // Two splayed legs make the A; the center crossbar braces them.
        strut2d([-stand_pivot_x, stand_pivot_y], [-25,-62], 7.0);
        strut2d([ stand_pivot_x, stand_pivot_y], [ 25,-62], 7.0);
        strut2d([-stand_pivot_x, stand_pivot_y], [ stand_pivot_x,stand_pivot_y], 8.0);
        strut2d([-20,-17], [20,-17], 6.0);
        // Feet are split so the USB cable can pass between them.
        strut2d([-25,-62], [-17,-62], 11.0);
        strut2d([ 17,-62], [ 25,-62], 11.0);
    }
}

module stand() {
    difference() {
        linear_extrude(height=4.0) stand2d();
        for (sx=[-1,1])
            translate([sx*stand_pivot_x, stand_pivot_y, -0.1])
                cylinder(d=stand_screw_d, h=4.2);
    }
}

module fit_gauge() {
    // Small, quick-print bezel opening check (not the full frame).
    difference() {
        linear_extrude(height=1.6) rr2d(64, 89, 3);
        translate([0,0,-0.1]) linear_extrude(height=1.8)
            rr2d(screen_w, screen_h, 1.5);
    }
}

module preview() {
    color("dimgray") rear();
    translate([0,0,rear_depth]) color("silver") bezel();
    // Stand shown flat against the rear for assembly preview.
    translate([0,0,-4.2]) color("gray") stand();
}

if (PART == "rear") rear();
else if (PART == "bezel") bezel();
else if (PART == "stand") stand();
else if (PART == "fit_gauge") fit_gauge();
else preview();
