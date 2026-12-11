// Freenove FNK0104N gift-frame enclosure — first-pass, parametric prototype.
// Units: mm. Designed in portrait so the USB-C receptacle shown at the board's
// short edge can face downward. Verify board width/height and USB location with
// calipers before printing the final enclosure; change the parameters below.
// Licensed for personal use; not a Freenove product.

$fn = 48;
PART = "rear"; // "rear", "bezel", "flap", "fit_gauge", or "preview"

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
back_th = 2.8;
rear_depth = 12.6;
front_th = 1.8;

// --- Lower hinged flap ---
flap_w = 56.0;
flap_h = 65.5;
flap_top_y = 2.0;        // hinge is approximately halfway up the frame
flap_center_y = flap_top_y - flap_h/2;
flap_bottom_y = flap_top_y - flap_h;
flap_th = 2.0;
flap_z_offset = 0.2;     // recessed just below the surrounding back plane
cable_back_w = 16.0;
cable_back_h = 9.0;
cable_back_y = -57.5;    // rear cable feed-through near the board's bottom USB edge
cable_slot_w = 16.0;
cable_slot_h = 12.0;
hinge_y = flap_top_y;
hinge_z = 3.0;           // pivot is inside the back-shell thickness
hinge_barrel_d = 5.6;
hinge_bore_d = 3.3;      // M3 clearance; use M3x16 bolts, washers, and nuts

// --- Openings / hardware ---
usb_w = 17.0;         // centered, generous bottom cable notch
usb_in = 10.0;        // notch depth into bottom edge
usb_z0 = 4.5;         // vertical range through the rear pan
usb_z1 = 13.0;
front_press_w = case_w - 2*wall - 0.6;
front_press_h = case_h - 2*wall - 0.6;
snap_tab_t = 0.8;
snap_tab_w = 6.0;
snap_arm_l = 7.5;
snap_hook_out = 0.6;
snap_y_positions = [-30.0, 30.0];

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

// Cylinder with its axis along X.
module xcyl(x0, len, y, z, d) {
    translate([x0, y, z]) rotate([0,90,0]) cylinder(d=d, h=len);
}

// Snap geometry uses print orientation: the face lies on the bed and its
// internal skirt/tabs rise from the rear of the face.
snap_x0 = front_press_w/2 - 0.4;
snap_z_root = front_th + 1.0;
snap_z_tip = snap_z_root + snap_arm_l;
snap_hook_deep = snap_z_tip - 0.8;
snap_hook_ramp_end = snap_hook_deep - 0.2;
snap_hook_front = snap_hook_deep - 0.8;
module snap_tab_right(y0) {
    translate([0,y0+snap_tab_w,0])
        rotate([90,0,0])
            linear_extrude(height=snap_tab_w)
                polygon(points=[
                    [snap_x0,                  snap_z_root],
                    [snap_x0+snap_tab_t,       snap_z_root],
                    [snap_x0+snap_tab_t,       snap_hook_front],
                    [snap_x0+snap_tab_t+snap_hook_out, snap_hook_ramp_end],
                    [snap_x0+snap_tab_t+snap_hook_out, snap_hook_deep],
                    [snap_x0+snap_tab_t,       snap_hook_deep],
                    [snap_x0+snap_tab_t,       snap_z_tip],
                    [snap_x0,                  snap_z_tip]
                ]);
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
                // Recess for the lower flap; leaves a thin closed back wall.
                translate([0,flap_center_y,-0.1])
                    linear_extrude(height=2.35)
                        rr2d(flap_w+0.5, flap_h+0.5, 2.5);
                // Clearance for the flap's pivot knuckles at the two side margins.
                translate([-33.2,hinge_y-hinge_barrel_d/2-0.1,-0.1])
                    cube([5.9,hinge_barrel_d+0.2,back_th+0.2]);
                translate([27.3,hinge_y-hinge_barrel_d/2-0.1,-0.1])
                    cube([5.9,hinge_barrel_d+0.2,back_th+0.2]);
                // Through-hole for a cable to enter/exit on the rear, just below the board.
                translate([0,cable_back_y,-0.1])
                    linear_extrude(height=back_th+0.2)
                        rr2d(cable_back_w,cable_back_h,2.0);
                // Hidden detent pockets for the front-shell press-fit tabs.
                for (yy=snap_y_positions) {
                    translate([case_w/2-wall, yy-snap_tab_w/2-0.3,
                               rear_depth+front_th-snap_hook_deep-0.3])
                        cube([1.1,snap_tab_w+0.6,2.4]);
                    translate([-case_w/2+wall-1.1, yy-snap_tab_w/2-0.3,
                               rear_depth+front_th-snap_hook_deep-0.3])
                        cube([1.1,snap_tab_w+0.6,2.4]);
                }
            }

            // Low board-edge support pads. Add thin foam tape here after fitting.
            for (sx=[-1,1], sy=[-1,1])
                translate([sx*(board_w/2+0.5)-3.0, sy*(board_h/2-5.0)-2.5, back_th])
                    cube([6.0,5.0,1.2]);

            // Rear-shell hinge knuckles. They sit in the side margins, not over the PCB.
            xcyl(-39.0, 6.0, hinge_y, hinge_z, hinge_barrel_d);
            xcyl( 33.0, 6.0, hinge_y, hinge_z, hinge_barrel_d);

        }

        // Open USB-C tunnel through the bottom edge. The notch clears the plug
        // and cable even with the flap open.
        translate([-usb_w/2, -case_h/2-1, usb_z0])
            cube([usb_w, usb_in+2, usb_z1-usb_z0]);

        // M3 hinge-pin bores through the rear-shell knuckles.
        xcyl(-39.1, 6.2, hinge_y, hinge_z, hinge_bore_d);
        xcyl( 32.9, 6.2, hinge_y, hinge_z, hinge_bore_d);
    }
}

module bezel() {
    difference() {
        union() {
            // Main visible frame face.
            linear_extrude(height=front_th)
                rr2d(case_w, case_h, case_r);

            // Alignment skirt with clearance for the shell; snap tabs remain hidden inside.
            translate([0,0,front_th])
                linear_extrude(height=1.2)
                    ring2d(front_press_w, front_press_h,
                           max(1,case_r-wall),
                           case_w-2*wall-5.0, case_h-2*wall-5.0,
                           max(1,case_r-wall-1.5));

            // Four internal cantilever snaps: two on each side wall.
            for (yy=snap_y_positions) {
                snap_tab_right(yy-snap_tab_w/2);
                mirror([1,0,0]) snap_tab_right(yy-snap_tab_w/2);
            }
        }

        // Display window, sized to mask the PCB and show only the panel area.
        translate([0,0,-2.1])
            linear_extrude(height=front_th+4.2)
                rr2d(screen_w, screen_h, 1.5);

        // The only front opening is the display window.
    }
}

module flap() {
    difference() {
        union() {
            // Lower panel with a shallow finger scoop at its free edge.
            translate([0,flap_center_y,0])
                linear_extrude(height=flap_th)
                    difference() {
                        rr2d(flap_w, flap_h, 2.5);
                        translate([0,-flap_h/2+cable_slot_h/2-0.25])
                            square([cable_slot_w,cable_slot_h+0.5],center=true);
                    }

            // Flap knuckles alternate with the rear-shell knuckles.
            xcyl(-33.0, 5.5, hinge_y, hinge_z-flap_z_offset, hinge_barrel_d);
            xcyl( 27.5, 5.5, hinge_y, hinge_z-flap_z_offset, hinge_barrel_d);
        }

        // M3 pivot bores through both flap knuckles.
        xcyl(-33.1, 5.7, hinge_y, hinge_z-flap_z_offset, hinge_bore_d);
        xcyl( 27.4, 5.7, hinge_y, hinge_z-flap_z_offset, hinge_bore_d);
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
    translate([0,0,rear_depth+front_th]) rotate([180,0,0]) color("silver") bezel();
    // Flap shown open about 35 degrees from the rear-shell hinge line.
    translate([0,hinge_y,hinge_z])
        rotate([35,0,0])
            translate([0,-hinge_y,flap_z_offset-hinge_z])
                color("gray") flap();
}

if (PART == "rear") rear();
else if (PART == "bezel") bezel();
else if (PART == "flap") flap();
else if (PART == "fit_gauge") fit_gauge();
else preview();
