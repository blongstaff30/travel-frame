// Freenove FNK0104N gift-frame enclosure — measured-fit parametric prototype.
// Units: mm. Portrait orientation puts the board USB-C edge at the bottom.
// Board outline, hole pitch, screen size, and stack heights are based on a
// community build guide; confirm the first print against your exact revision.
// Licensed for personal use; not a Freenove product.

$fn = 48;
PART = "rear"; // "rear", "bezel", "flap", "fit_gauge", or "preview"

// Measurements from a community fit-tested FNK0104N enclosure guide.
board_w = 54.5;       // portrait width, USB-C edge at bottom
board_h = 101.5;      // portrait height
board_th = 1.6;
board_hole_d = 3.0;
board_hole_pitch_x = 47.9;
board_hole_pitch_y = 94.5;
component_max_h = 6.0;
board_clearance = 0.3;
board_standoff_h = component_max_h + board_clearance;
board_post_d = 8.0;
board_nut_circum_d = 5.9; // M2.5 hex nut pocket, across corners
board_nut_depth = 2.0;
board_screw_clear_d = 2.8;
board_screw_tip_clearance = 2.5;
screen_stack_h = 4.0;
screen_w = 55.4;      // 55 mm screen, plus 0.2 mm clearance per side
screen_h = 83.4;      // 83 mm screen, plus 0.2 mm clearance per end

// --- Enclosure ---
case_w = 78.0;
case_h = 128.0;
case_r = 5.0;
wall = 2.4;
back_th = 2.8;
rear_depth = back_th + board_standoff_h + board_th + screen_stack_h + 0.2;
front_th = 1.8;

// --- Lower hinged flap ---
flap_w = 56.4;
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
hinge_z = 4.4;           // pivot inside the rear-shell side margins
hinge_barrel_d = 8.4;
hinge_bore_d = 3.3;      // M3 screw clearance through flap knuckles
hinge_nut_circum_d = 6.6; // M3 hex nut pocket across corners
hinge_nut_depth = 2.5;
hinge_nut_tip_d = 3.3;
hinge_nut_tip_len = 1.0;
hinge_head_d = 5.8;
hinge_head_recess = 2.2;

// --- Openings / hardware ---
usb_w = 13.0;           // fit-tested clearance used for the board USB-C access
usb_h = 8.0;
usb_port_center_z = back_th + board_standoff_h + board_th - 3.1; // aligns to the guide's board-port wall window
usb_z0 = usb_port_center_z - usb_h/2;
usb_z1 = usb_port_center_z + usb_h/2;
usb_relief_w = 15.0;    // hidden interior relief for the plug body
usb_relief_h = 10.0;
usb_relief_depth = 10.5;
front_press_w = case_w - 2*wall - 0.6;
front_press_h = case_h - 2*wall - 0.6;
snap_tab_t = 0.7;
snap_tab_w = 6.0;
snap_arm_l = 10.0;
snap_hook_out = 0.25;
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

module xhex(x0, len, y, z, d) {
    translate([x0, y, z]) rotate([0,90,0]) cylinder(d=d, h=len, $fn=6);
}

// Resin-tuned low-deflection cantilevers: long arms and shallow hooks.
// Test the press fit gently before installing the board.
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

module board_post(x,y) {
    // M2.5 nut trap and screw-tip clearance are cut from the post top in rear().
    translate([x,y,back_th]) cylinder(d=board_post_d, h=board_standoff_h);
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
                translate([-34.7,hinge_y-hinge_barrel_d/2-0.1,-0.1])
                    cube([7.2,hinge_barrel_d+0.2,back_th+0.2]);
                translate([27.5,hinge_y-hinge_barrel_d/2-0.1,-0.1])
                    cube([7.2,hinge_barrel_d+0.2,back_th+0.2]);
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

            // Four screw posts locate and clamp the PCB through its Ø3.0 mm mounting holes.
            for (sx=[-1,1], sy=[-1,1])
                board_post(sx*board_hole_pitch_x/2, sy*board_hole_pitch_y/2);

            // Rear-shell hinge knuckles. They sit in the side margins, not over the PCB.
            xcyl(-39.0, 4.5, hinge_y, hinge_z, hinge_barrel_d);
            xcyl( 34.5, 4.5, hinge_y, hinge_z, hinge_barrel_d);

        }

        // Small exterior aperture shows the USB-C receptacle; a larger hidden
        // relief behind the wall clears the plug housing.
        translate([-usb_w/2, -case_h/2-0.1, usb_z0])
            cube([usb_w, wall+0.2, usb_h]);
        translate([-usb_relief_w/2, -case_h/2+wall-0.1,
                   usb_port_center_z-usb_relief_h/2])
            cube([usb_relief_w, usb_relief_depth, usb_relief_h]);

        // Blind hex nut traps and screw-tip reliefs for the four board mounts.
        for (sx=[-1,1], sy=[-1,1]) {
            x = sx*board_hole_pitch_x/2;
            y = sy*board_hole_pitch_y/2;
            translate([x,y,back_th+board_standoff_h-board_nut_depth])
                cylinder(d=board_nut_circum_d,h=board_nut_depth+0.1,$fn=6);
            translate([x,y,back_th+board_standoff_h-board_nut_depth-board_screw_tip_clearance])
                cylinder(d=board_screw_clear_d,
                         h=board_nut_depth+board_screw_tip_clearance+0.2);
        }

        // Blind hex pockets capture the M3 hinge nuts; small tip bores stop short of the exterior.
        xhex(-39.0+2.0, hinge_nut_depth, hinge_y, hinge_z, hinge_nut_circum_d);
        xhex( 34.5, hinge_nut_depth, hinge_y, hinge_z, hinge_nut_circum_d);
        xcyl(-39.0+1.0, hinge_nut_tip_len, hinge_y, hinge_z, hinge_nut_tip_d);
        xcyl( 37.0, hinge_nut_tip_len, hinge_y, hinge_z, hinge_nut_tip_d);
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

            // Hinge knuckles sit outside the board edge; short webs tie them to the flap.
            xcyl(-34.5, 4.5, hinge_y, hinge_z-flap_z_offset, hinge_barrel_d);
            xcyl( 30.0, 4.5, hinge_y, hinge_z-flap_z_offset, hinge_barrel_d);
            translate([-30.2,hinge_y-hinge_barrel_d/2,0])
                cube([2.1,hinge_barrel_d,hinge_barrel_d]);
            translate([28.1,hinge_y-hinge_barrel_d/2,0])
                cube([2.1,hinge_barrel_d,hinge_barrel_d]);
        }

        // Hidden M3×8 pivot screws: clearance in the flap, head recess at the inner ends.
        xcyl(-34.6, 4.7, hinge_y, hinge_z-flap_z_offset, hinge_bore_d);
        xcyl( 29.9, 4.7, hinge_y, hinge_z-flap_z_offset, hinge_bore_d);
        xcyl(-32.2, hinge_head_recess, hinge_y, hinge_z-flap_z_offset, hinge_head_d);
        xcyl( 30.0, hinge_head_recess, hinge_y, hinge_z-flap_z_offset, hinge_head_d);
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
