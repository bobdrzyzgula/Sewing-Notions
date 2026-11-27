// SPDX-License-Identifier: MIT
// Thread Stand — a weighted stand for spools and cones of thread, with an
// adjustable guide that leads the thread up and off the top.
// Copyright (c) 2026 Robert Drzyzgula
// All dimensions in mm.
//
// Thread pulled off the top of a spool doesn't need the spool to turn, so
// the spool sits still on a post that tapers, in a smooth concave curve,
// from 20 mm at the base to a 5 mm tip: anything with a core from 5 to
// 20 mm drops down until it wedges. A sleeve over the post's lower part
// (the adapter) takes cores from 20 to 40 mm. The base is hollow, for
// ballast, behind a threaded cap underneath. The guide is a printed arm
// with a rounded eye, on a collar that slides on a bought steel rod and
// locks with a hand knob.
//
// Parts: base, cap, post, adapter, guide, knob (two), rod_cap.
// Bought: a 1/4" (or 6 mm) steel rod about 400 mm long, two M5 x 20 hex
// bolts and two M5 hex nuts, and ballast.
//
// Designed, and written, by Claude (Anthropic) at Robert Drzyzgula's
// direction. Requires BOSL2 (for the threads).

include <BOSL2/std.scad>
include <BOSL2/threading.scad>

/* [Output] */
// What to render: one part, all parts laid out, or the assembled stand
part = "assembly"; // [assembly, cutaway, all, base, cap, post, adapter, guide, knob, rod_cap]
// Height of the guide's collar foot in the assembly views, above the table
show_guide_z = 230; // [36 : 5 : 420]
// Show a ghost spool in the assembly views
show_spool = true;
// Show the adapter in the assembly views
show_adapter = true;

/* [Spools] */
// Largest spool or cone to stand on the base (diameter at its foot)
max_spool_d = 110; // [60 : 1 : 160]
// Clearance between that spool and the rod
spool_rod_clear = 6; // [2 : 0.5 : 20]

/* [Post] */
// Post height above the base
post_h = 100; // [60 : 1 : 180]
// Diameter at the foot of the post
post_bot_d = 20; // [10 : 0.5 : 30]
// Diameter of the straight tip
post_top_d = 5; // [3 : 0.1 : 10]
// Length of the straight tip (a couple of inches)
post_tip_len = 50; // [10 : 1 : 120]
// Shape of the taper: 1 is a straight cone, 2 and up a concave flare that widens fastest at the foot
post_flare = 2; // [1 : 0.1 : 4]
// Optional steel pin down the post's middle (e.g. a cut nail or 3/32" rod), 0 for none
post_pin_d = 0; // [0 : 0.1 : 3]

/* [Adapter (20-40 mm cores)] */
// Height of the adapter sleeve
adapter_h = 70; // [30 : 1 : 150]
// Diameter at its foot
adapter_bot_d = 40; // [25 : 0.5 : 60]
// Diameter at its top
adapter_top_d = 20; // [10 : 0.5 : 40]
// Shape of its taper (as post_flare)
adapter_flare = 2; // [1 : 0.1 : 4]
// Radial clearance between adapter and post
adapter_clear = 0.4; // [0.1 : 0.05 : 1]

/* [Base] */
// Diameter of the base
base_d = 140; // [100 : 1 : 220]
// Height of the base
base_h = 40; // [25 : 0.5 : 60]
// Outer wall
base_wall = 3; // [2 : 0.25 : 6]
// Top
base_top = 4; // [2.5 : 0.25 : 8]
// Ribs inside the ballast chamber, from the post socket to the wall
ribs = 6; // [0 : 1 : 12]
// Rib thickness
rib_t = 2.4; // [1.2 : 0.2 : 4]
// Chamfer on the top and bottom outer edges
base_chamfer = 2; // [0 : 0.25 : 5]
// Recesses under the base for stick-on feet: diameter (0 for none)
foot_d = 10; // [0 : 0.5 : 20]
// Their depth
foot_depth = 1.5; // [0.5 : 0.25 : 4]

/* [Ballast cap] */
// Thread diameter of the cap (the filling hole)
cap_d = 90; // [40 : 1 : 150]
// Cap thread length
cap_len = 8; // [5 : 0.5 : 15]
// Cap thread pitch
cap_pitch = 3; // [1.5 : 0.25 : 5]
// Width of the cap's rim, seated flush in a counterbore
cap_lip = 2; // [1 : 0.25 : 5]
// Rim thickness
cap_lip_t = 1.6; // [1 : 0.2 : 3]
// Coin slot in the cap: width (0 for none)
cap_slot_w = 3; // [0 : 0.25 : 6]

/* [Post thread] */
// Thread diameter of the post's stub
post_thread_d = 14; // [8 : 0.5 : 20]
// Its length
post_thread_len = 12; // [6 : 0.5 : 20]
// Its pitch
post_thread_pitch = 2.5; // [1 : 0.25 : 4]
// Thread clearance (BOSL2 $slop)
thread_slop = 0.15; // [0 : 0.01 : 0.5]

/* [Rod and guide] */
// Steel rod diameter (1/4" = 6.35)
rod_d = 6.35; // [4 : 0.05 : 10]
// Rod length
rod_len = 400; // [200 : 5 : 1000]
// Clearance in the base socket (snug)
rod_clear_base = 0.2; // [0 : 0.05 : 1]
// Clearance in the sliding collar
rod_clear_collar = 0.4; // [0.1 : 0.05 : 1]
// Depth of the rod's socket in the base
rod_socket = 30; // [10 : 1 : 55]
// Collar height
collar_h = 30; // [15 : 1 : 60]
// Collar diameter
collar_d = 26; // [18 : 0.5 : 40]
// Guide arm width
arm_w = 12; // [6 : 0.5 : 20]
// Guide arm thickness (also the eye's)
arm_t = 8; // [4 : 0.5 : 15]
// Diameter of the pad around the eye
eye_pad_d = 20; // [10 : 0.5 : 30]
// Narrowest diameter of the eye
eye_d = 3.5; // [2 : 0.25 : 8]
// A slot to slip the thread into the eye from the side
eye_slot = true;
// Slot width
eye_slot_w = 1.2; // [0.6 : 0.1 : 2.5]

/* [Hardware] */
// Bolt (M5): clearance hole diameter
bolt_d = 5.4; // [3 : 0.1 : 8]
// Nut across the flats (M5 = 8), plus clearance
nut_af = 8.3; // [5 : 0.1 : 13]
// Nut thickness, plus clearance
nut_t = 4.4; // [2 : 0.1 : 8]
// Bolt head across the flats (M5 hex = 8), plus clearance
head_af = 8.2; // [5 : 0.1 : 13]
// Bolt head height
head_t = 3.5; // [2 : 0.1 : 6]
// Knob diameter
knob_d = 26; // [14 : 0.5 : 40]
// Knob height
knob_h = 12; // [6 : 0.5 : 20]

/* [Hidden] */
$fn = 96;
eps = 0.01;

// ------------------------------------------------------------------ derived
rod_r   = rod_d / 2;
mast_x  = max_spool_d / 2 + spool_rod_clear + rod_r;      // rod axis from the post's
boss_r  = rod_r + rod_clear_base / 2 + 1 + nut_t + 3.5;   // rod, gap, nut slot, wall
R       = base_d / 2;
r_in    = R - base_wall;
cap_r   = cap_d / 2;
cap_dep = 0.3 * cap_pitch;                                  // thread depth (45° flanks)
pt_dep  = 0.3 * post_thread_pitch;
col_r   = post_thread_d / 2 + 4;                            // column round the post socket
z_cone  = cap_len + 1;                                      // top of the cap's zone
z_cham  = base_h - base_top;                                // chamber roof
cone_top = z_cone + (r_in - cap_r);                         // the 45° funnel reaches the wall

function post_r(z) =
    z >= post_h - post_tip_len ? post_top_d / 2
  : let(t = z / (post_h - post_tip_len))
    post_top_d / 2 + (post_bot_d - post_top_d) / 2 * pow(1 - t, post_flare);
function adapter_r(z) =
    let(t = z / adapter_h) adapter_top_d / 2 + (adapter_bot_d - adapter_top_d) / 2 * pow(1 - t, adapter_flare);
// steepest slope (dr/dz) of a flare, to check against 45°
function flare_slope(dr, len, p) = dr * p / len;

// ballast volume (cm^3), roughly: cylinder and funnel, less the column, boss and ribs
v_cyl   = PI * r_in * r_in * max(0, z_cham - cone_top);
v_cone  = PI * (cone_top - z_cone) / 3 * (r_in * r_in + r_in * cap_r + cap_r * cap_r);
v_out   = PI * col_r * col_r * (z_cham - z_cone) + PI * boss_r * boss_r * (z_cham - z_cone) * 0.5
        + ribs * rib_t * (r_in - col_r) * (z_cham - z_cone) * 0.85;
v_ball  = (v_cyl + v_cone - v_out) / 1000;

eye_lo  = base_h + collar_h - arm_t / 2;                    // eye at the collar's top...
eye_hi  = base_h + rod_len - rod_socket - 10 - arm_t / 2;   // ...collar just under the rod cap
bolt_len_base = (boss_r - rod_r - rod_clear_base / 2) + (knob_h - head_t);

// ------------------------------------------------------------------ checks
assert(mast_x + boss_r > R - 1, "the rod's boss must reach the base's edge; raise max_spool_d or lower base_d");
assert(cone_top <= z_cham, str("the ballast funnel doesn't fit; raise base_h to ", ceil(cone_top + base_top)));
assert(cap_r + cap_lip + 3 < r_in, "the cap is too large for the base");
assert(rod_socket <= base_h - 4, "rod_socket leaves under 4 mm under the rod");
assert(post_thread_len + 2 <= z_cham - z_cone + base_top, "the post thread is longer than the base allows");
assert(post_top_d > post_pin_d + 1.6, "post_pin_d leaves too thin a tip");
assert(adapter_bot_d > post_bot_d + 2 * adapter_clear + 4, "the adapter's foot is too thin over the post");

echo(str("=== Thread stand ==="));
echo(str("Base: ", base_d, " mm across (", round((R + mast_x + boss_r) * 10) / 10, " with the rod's boss), ",
         base_h, " mm tall; spools up to ", max_spool_d, " mm across stand clear of the rod"));
echo(str("Ballast: about ", round(v_ball), " cm^3, about ", round(v_ball * 1.6 / 10) / 100, " kg of dry sand, ",
         round(v_ball * 4.6 / 10) / 100, " kg of steel shot or BBs"));
echo(str("Post: ", post_h, " mm, ", post_bot_d, " mm at the foot to ", post_top_d, " mm; cores ",
         post_top_d, "-", post_bot_d, " mm"));
echo(str("Adapter: ", adapter_h, " mm, ", adapter_bot_d, " to ", adapter_top_d, " mm; cores ",
         adapter_top_d, "-", adapter_bot_d, " mm"));
echo(str("Guide eye: about ", round(eye_lo), " to ", round(eye_hi), " mm above the table, on a ",
         rod_d, " mm rod ", rod_len, " mm long (", rod_len - rod_socket, " mm above the base's socket)"));
echo(str("Hardware: two M5 hex bolts, at least ", ceil(bolt_len_base) + 2, " mm long (20 suits the defaults), two M5 hex nuts"));
if (flare_slope((post_bot_d - post_top_d) / 2, post_h - post_tip_len, post_flare) > 1)
    echo("WARNING: the post's flare is flatter than 45 degrees at its foot");
if (flare_slope((adapter_bot_d - adapter_top_d) / 2, adapter_h, adapter_flare) > 1)
    echo("WARNING: the adapter's flare is flatter than 45 degrees at its foot");
if (adapter_top_d > post_r(adapter_h) * 2 + 2 * adapter_clear && adapter_top_d < post_r(adapter_h) * 2 + 2 * adapter_clear + 2.4)
    echo("WARNING: the adapter's top is thin over the post");
if (R + mast_x + boss_r > 250) echo("WARNING: the base may not fit a 256 mm bed");
echo("====================");

// ------------------------------------------------------------------ base
// 2D outline: the base's circle and the rod's boss
module base_outline(inset = 0) {
    hull() {
        circle(r = R - inset);
        translate([mast_x, 0]) circle(r = boss_r - inset);
    }
}

module base_shell() {
    c = base_chamfer;
    hull() {
        translate([0, 0, c]) linear_extrude(base_h - 2 * c) base_outline();
        linear_extrude(eps) base_outline(c);
        translate([0, 0, base_h - eps]) linear_extrude(eps) base_outline(c);
    }
}

// Ballast chamber: a 45° funnel up from the cap's hole to the wall, then a
// cylinder to the roof, so every ceiling prints upside down without support
module chamber() {
    rotate_extrude()
        polygon([[0, z_cone - eps], [cap_r, z_cone - eps], [r_in, cone_top],
                 [r_in, z_cham], [0, z_cham]]);
}

module base() {
    difference() {
        union() {
            difference() {
                base_shell();
                difference() {
                    chamber();
                    // the rod's boss stays solid
                    translate([mast_x, 0, 0]) cylinder(r = boss_r, h = base_h);
                }
            }
            // column under the post socket
            translate([0, 0, z_cone]) cylinder(r = col_r, h = base_h - z_cone);
            // ribs
            if (ribs > 0)
                intersection() {
                    for (i = [0 : ribs - 1])
                        rotate(180 / ribs + i * 360 / ribs)
                            translate([0, -rib_t / 2, z_cone]) cube([R, rib_t, base_h - z_cone]);
                    chamber();
                }
        }
        // the cap's hole: thread, and a counterbore for its rim
        translate([0, 0, -eps])
            trapezoidal_threaded_rod(d = cap_d, l = cap_len + 1 + 2 * eps, pitch = cap_pitch, thread_angle = 90,
                thread_depth = cap_dep, starts = 2, internal = true, bevel1 = false, bevel2 = false,
                $slop = thread_slop, anchor = BOTTOM, $fn = 128);
        // chamfer the thread's mouth (by hand: BOSL2's own lead-in is too long for so short a thread in some versions)
        translate([0, 0, cap_lip_t + 0.2 - eps])
            cylinder(d1 = cap_d + 2 * thread_slop + 1, d2 = cap_d - 2 * cap_dep, h = cap_dep + 0.5 + eps);
        translate([0, 0, -eps]) cylinder(r = cap_r + cap_lip + 0.3, h = cap_lip_t + 0.2 + eps);
        // the post's socket
        translate([0, 0, base_h - post_thread_len - 1])
            trapezoidal_threaded_rod(d = post_thread_d, l = post_thread_len + 1 + eps, pitch = post_thread_pitch,
                thread_angle = 90, thread_depth = pt_dep, starts = 1, internal = true, bevel1 = false, bevel2 = false,
                $slop = thread_slop, anchor = BOTTOM);
        translate([0, 0, base_h - pt_dep - 0.5])
            cylinder(d1 = post_thread_d - 2 * pt_dep, d2 = post_thread_d + 2 * thread_slop + 1, h = pt_dep + 0.5 + eps);
        // the rod's socket
        translate([mast_x, 0, base_h - rod_socket]) cylinder(d = rod_d + rod_clear_base, h = rod_socket + eps);
        translate([mast_x, 0, base_h - 0.8]) cylinder(d1 = rod_d + rod_clear_base, d2 = rod_d + rod_clear_base + 1.6, h = 0.8 + eps);
        // its locking bolt: from the outside, through a nut, onto the rod
        bolt_lock(mast_x, base_h - rod_socket / 2, +1, false, 0);
        // feet
        if (foot_d > 0)
            for (a = [45 : 90 : 315])
                rotate(a) translate([(R + cap_r + cap_lip) / 2 + 1, 0, -eps]) cylinder(d = foot_d, h = foot_depth + eps);
    }
}

// A radial M5 bolt into a rod at x0, at height z: along +X (dir +1) or -Y
// (dir -1). A slot for its nut runs from the nut to a face: up (open_up,
// through `reach` mm) or down to z = 0.
module bolt_lock(x0, z, dir, open_up, reach) {
    gap = rod_d / 2 + 1.2;
    translate([x0, 0, z]) rotate(dir > 0 ? 0 : -90) {
        // bolt hole, pointed (teardrop) both ways so it prints either way up
        rotate([0, 90, 0]) linear_extrude(boss_r + 20) teardrop2d(bolt_d / 2);
        if (open_up) translate([gap, -nut_af / 2, -nut_af / 2]) cube([nut_t, nut_af, reach]);
        else translate([gap, -nut_af / 2, -z - eps]) cube([nut_t, nut_af, z + nut_af / 2]);
    }
}
module teardrop2d(r) {
    hull() {
        circle(r = r);
        for (s = [-1, 1]) translate([s * r * sqrt(2), 0]) square(0.01, center = true);
    }
}

// ------------------------------------------------------------------ cap
module cap() {
    difference() {
        union() {
            cylinder(r = cap_r + cap_lip, h = cap_lip_t);
            intersection() {
                translate([0, 0, cap_lip_t - eps])
                    trapezoidal_threaded_rod(d = cap_d, l = cap_len - cap_lip_t + 0.5, pitch = cap_pitch, thread_angle = 90,
                        thread_depth = cap_dep, starts = 2, bevel1 = false, bevel2 = false, anchor = BOTTOM, $fn = 128);
                // chamfer the top end
                cylinder(r1 = cap_r - cap_dep + cap_len + 0.5, r2 = cap_r - cap_dep, h = cap_len + 0.5);
            }
        }
        // hollow, to save plastic, leaving a 3 mm floor and wall
        translate([0, 0, 3]) cylinder(r = cap_r - cap_dep - 3, h = cap_len);
        // coin slot underneath
        if (cap_slot_w > 0)
            translate([-cap_r * 0.45, -cap_slot_w / 2, -eps]) cube([cap_r * 0.9, cap_slot_w, 1.8]);
    }
}

// ------------------------------------------------------------------ post
module post() {
    n = 60;
    zs = [for (i = [0 : n]) i * (post_h - post_tip_len) / n];
    tip_r = post_top_d / 2;
    difference() {
        union() {
            rotate_extrude($fn = 64)
                polygon(concat([[0, 0]], [for (z = zs) [post_r(z), z]],
                               [[tip_r, post_h - tip_r]],
                               [for (a = [10 : 10 : 90]) [tip_r * cos(a), post_h - tip_r + tip_r * sin(a)]],
                               [[0, post_h]]));
            intersection() {
                translate([0, 0, -post_thread_len])
                    trapezoidal_threaded_rod(d = post_thread_d, l = post_thread_len + eps, pitch = post_thread_pitch,
                        thread_angle = 90, thread_depth = pt_dep, starts = 1, bevel1 = false, bevel2 = false, anchor = BOTTOM);
                // chamfer the bottom end
                translate([0, 0, -post_thread_len])
                    cylinder(d1 = post_thread_d - 2 * pt_dep - 1, d2 = post_thread_d + 2 * (post_thread_len + 1), h = post_thread_len + 1);
            }
        }
        if (post_pin_d > 0)
            translate([0, 0, -post_thread_len - eps]) cylinder(d = post_pin_d, h = post_h + post_thread_len - 3);
    }
}

// ------------------------------------------------------------------ adapter
module adapter() {
    n = 60;
    zs = [for (i = [0 : n]) i * adapter_h / n];
    rotate_extrude($fn = 96)
        polygon(concat([for (z = zs) [post_r(z) + adapter_clear, z]],
                       [[adapter_r(adapter_h) - 0.8, adapter_h], [adapter_r(adapter_h), adapter_h - 0.8]],
                       [for (i = [n - 1 : -1 : 0]) [adapter_r(zs[i]), zs[i]]]));
}

// ------------------------------------------------------------------ guide
// Collar on the rod at the origin; arm along -X to the eye, over the post.
// Printed arm-down as drawn; turned either way up on the rod.
module eye_hole() {
    t = arm_t;
    r0 = eye_d / 2;
    // throat, then an arc turning to 45°, then a 45° flare to each face
    rf = 2;                       // radius of the arc
    za = rf * sin(45);            // height the arc takes
    ra = r0 + rf * (1 - cos(45));
    zt = 0.6;                     // straight throat, half-length
    prof = concat(
        [[0, -t / 2 - eps]],
        [[ra + (t / 2 - zt - za) + eps, -t / 2 - eps]],
        [for (a = [45 : -9 : 0]) [r0 + rf * (1 - cos(a)), -zt - rf * sin(a)]],
        [for (a = [0 : 9 : 45]) [r0 + rf * (1 - cos(a)), zt + rf * sin(a)]],
        [[ra + (t / 2 - zt - za) + eps, t / 2 + eps]],
        [[0, t / 2 + eps]]);
    rotate_extrude($fn = 64) polygon(prof);
}

module guide() {
    L = mast_x;
    difference() {
        union() {
            cylinder(d = collar_d, h = collar_h);
            // arm and eye pad
            hull() {
                translate([0, -arm_w / 2, 0]) cube([eps, arm_w, arm_t]);
                translate([-L, -arm_w / 2, 0]) cube([eps, arm_w, arm_t]);
            }
            translate([-L, 0, 0]) cylinder(d = eye_pad_d, h = arm_t);
            translate([-collar_d / 2 + eps, -arm_w / 2, 0]) cube([collar_d / 2, arm_w, arm_t]);
            // gusset: 45° from the arm up the collar
            hull() {
                translate([-collar_d / 2 + 4, -arm_w / 2 + 1, arm_t - 1]) cube([0.1, arm_w - 2, 0.1]);
                translate([-collar_d / 2 - 12, -arm_w / 2 + 1, arm_t - 1]) cube([0.1, arm_w - 2, 0.1]);
                translate([-collar_d / 2 + 4, -arm_w / 2 + 1, arm_t + 12]) cube([0.1, arm_w - 2, 0.1]);
            }
        }
        // rod bore, eased at both ends
        translate([0, 0, -eps]) cylinder(d = rod_d + rod_clear_collar, h = collar_h + 2 * eps);
        for (z = [0, collar_h]) translate([0, 0, z]) mirror([0, 0, z > 0 ? 1 : 0])
            translate([0, 0, -eps]) cylinder(d1 = rod_d + rod_clear_collar + 1.6, d2 = rod_d + rod_clear_collar, h = 0.8);
        // locking bolt, across the collar (along -Y), nut slot from the top
        bolt_lock(0, collar_h / 2 + arm_t / 2, -1, true, collar_h);
        // the eye
        translate([-L, 0, arm_t / 2]) eye_hole();
        // slot to slip the thread in: from the pad's edge, at 45° to the arm
        if (eye_slot)
            translate([-L, 0, -eps]) rotate(135)
                translate([0, -eye_slot_w / 2, 0]) cube([eye_pad_d, eye_slot_w, arm_t + 2 * eps]);
    }
}

// ------------------------------------------------------------------ small parts
// Knob for an M5 hex bolt: the head presses into the hex pocket
module knob() {
    n = 10;
    difference() {
        union() {
            cylinder(d = knob_d - 3, h = knob_h);
            for (i = [0 : n - 1]) rotate(i * 360 / n) translate([knob_d / 2 - 1.5, 0, 0]) cylinder(d = 3, h = knob_h, $fn = 24);
        }
        translate([0, 0, knob_h - head_t]) cylinder(d = head_af / cos(30), h = head_t + eps, $fn = 6);
        translate([0, 0, -eps]) cylinder(d = bolt_d, h = knob_h);
        translate([0, 0, -eps]) cylinder(d1 = knob_d - 3, d2 = knob_d - 6, h = 1.5);
    }
}

// Domed cap for the rod's top end
module rod_cap() {
    d = rod_d + 5;
    difference() {
        union() {
            cylinder(d = d, h = 12);
            translate([0, 0, 12]) scale([1, 1, 0.6]) sphere(d = d);
        }
        translate([0, 0, -eps]) cylinder(d = rod_d + 0.25, h = 10);
    }
}

// ------------------------------------------------------------------ views
module ghost_spool() {
    // a large spool, as on the adapter: 80 mm across, 145 tall, 30 mm core
    color("OrangeRed", 0.35) translate([0, 0, base_h + 20])
        difference() { cylinder(d = 80, h = 145); translate([0, 0, -1]) cylinder(d = 30, h = 147); }
}

module assembly(cut = false) {
    module maybe_cut() {
        if (cut) difference() { children(); translate([-500, -1000, -100]) cube([1000, 1000, 1000]); }
        else children();
    }
    maybe_cut() {
        color("SlateGray") base();
        color("DimGray") cap();
        color("LightSteelBlue") translate([0, 0, base_h]) post();
        if (show_adapter) color("SteelBlue") translate([0, 0, base_h]) adapter();
        color("Silver") translate([mast_x, 0, base_h - rod_socket]) cylinder(d = rod_d, h = rod_len);
        color("LightSteelBlue") translate([mast_x, 0, base_h - rod_socket + rod_len - 10]) rod_cap();
        color("SteelBlue") translate([mast_x, 0, show_guide_z + collar_h]) mirror([0, 0, 1]) guide();
    }
    if (show_spool && !cut) ghost_spool();
}

module layout() {
    translate([0, 0, base_h]) mirror([0, 0, 1]) base();        // upside down
    translate([0, R + cap_r + 12, 0]) cap();
    translate([R + 30, 30, post_thread_len]) post();
    translate([R + 30, -30, 0]) adapter();
    translate([-R - 30, 0, 0]) rotate(90) guide();
    translate([R + 70, 30, 0]) knob();
    translate([R + 70, 0, 0]) knob();
    translate([R + 70, -30, 0]) rod_cap();
}

// ------------------------------------------------------------------ output
if (part == "assembly") assembly();
else if (part == "cutaway") assembly(true);
else if (part == "all") layout();
else if (part == "base") translate([0, 0, base_h]) mirror([0, 0, 1]) base();   // prints top-down
else if (part == "cap") cap();
else if (part == "post") translate([0, 0, post_thread_len]) post();
else if (part == "adapter") adapter();
else if (part == "guide") guide();
else if (part == "knob") knob();
else if (part == "rod_cap") rod_cap();
