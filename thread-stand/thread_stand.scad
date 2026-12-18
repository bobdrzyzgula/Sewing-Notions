// SPDX-License-Identifier: MIT
// Thread Stand — a weighted stand for spools and cones of thread, with an
// adjustable guide that leads the thread up and off the top.
// Copyright (c) 2026 Robert Drzyzgula
// All dimensions in mm.
//
// Thread pulled off the top of a spool doesn't need the spool to turn, so
// the spool sits still on a post that tapers, in a smooth concave curve,
// from 20 mm at the base to a 5 mm tip: anything with a core from 5 to
// 20 mm drops down until it wedges. A larger cone stands on the base's flat
// top, the post keeping it in place. The base is hollow, for
// ballast, behind a threaded cap underneath. The thread runs up through a
// closed ring, standing upright at the end of an arm over the post, and a
// narrower horizontal eye below it. The mast is two printed tubes, one
// sliding inside the other (the default), or a bought steel rod. The ring
// is on the inner tube, which turns as well as slides, to aim the ring; the
// lower eye is on a collar on the outer tube, which swings aside for a cone
// change. Each locks with a hand knob. A peg cap over the post holds spools
// and bobbins that must turn as they unwind.
//
// Parts: base, cap, post, knobs; tube_outer, tube_inner and lower_eye, or
// guide, lower_eye and rod_cap for the rod; and peg_cap.
// Bought: hex bolts and nuts, M5 x 20 by default (one of each per knob),
// ballast; for the rod mast a 1/4" (or 6 mm) steel rod; for the peg cap
// 3/16" steel rod.
//
// Designed, and written, by Claude (Anthropic) at Robert Drzyzgula's
// direction. Requires BOSL2 (for the threads).

include <BOSL2/std.scad>
include <BOSL2/threading.scad>

/* [Output] */
// What to render: one part, all parts laid out, or the assembled stand
part = "assembly"; // [assembly, cutaway, all, base, cap, post, tube_outer, tube_inner, lower_eye, peg_cap, guide, knob, rod_cap]
// Height of the ring's center above the table in the assembly views (kept within its range)
show_ring_z = 400; // [60 : 5 : 600]
// Show a ghost spool in the assembly views
show_spool = true;
// Show the peg cap on the post in the assembly views, with spools on its pegs, instead of a spool on the post
show_pegs = false;
// The ring's and the lower eye's angles in the assembly views (0 = over the post)
show_ring_a = 0; // [-180 : 5 : 180]
show_low_a = 0; // [-180 : 5 : 180]

/* [Spools] */
// Largest spool or cone to stand on the base (diameter at its foot)
max_spool_d = 95; // [60 : 1 : 160]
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


/* [Base] */
// Diameter of the base
base_d = 120; // [100 : 1 : 220]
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
cap_d = 80; // [40 : 1 : 150]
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
// The cap's thread: right-hand, or left-hand (base and cap must match)
cap_hand = "right"; // [right, left]
// Engrave OPEN and CLOSE arrows on the cap's face, to suit its hand
cap_arrows = true;
// Their depth
cap_mark_depth = 0.6; // [0.2 : 0.1 : 1.2]

/* [Post thread] */
// Thread diameter of the post's stub
post_thread_d = 14; // [8 : 0.5 : 20]
// Its length
post_thread_len = 12; // [6 : 0.5 : 20]
// Its pitch
post_thread_pitch = 2.5; // [1 : 0.25 : 4]
// Its hand: right-hand, or left-hand (base and post must match)
post_hand = "right"; // [right, left]
// Thread clearance (BOSL2 $slop)
thread_slop = 0.15; // [0 : 0.01 : 0.5]
// A groove in the base's top round the post's socket, under the overhang of
// the post's foot, so any droop there doesn't hold the post up: depth (0 for none)
post_seat_relief = 0.6; // [0 : 0.1 : 1.5]

/* [Mast] */
// The mast that carries the thread guides: two printed tubes, one sliding inside the other, or a bought steel rod
mast = "printed"; // [printed, rod]
// Depth of the mast's socket in the base
mast_socket = 30; // [10 : 1 : 55]

/* [Printed mast] */
// The outer tube, standing in the base: length (220 lies straight across a 256 mm bed; 300 fits only across its diagonal)
tube_len = 220; // [150 : 1 : 340]
// Its outside diameter
tube_od = 25; // [22 : 0.5 : 45]
// The inner tube (solid), sliding and turning inside: length (it carries the arm, so about 245 is the most a 256 mm bed takes)
inner_len = 210; // [150 : 1 : 340]
// Its diameter
inner_d = 17; // [14 : 0.5 : 36]
// Clearance round it in the outer tube, each side
tube_clear = 0.3; // [0.1 : 0.05 : 0.8]
// Least overlap of the tubes (the inner tube is marked there)
min_overlap = 60; // [30 : 1 : 150]
// Each tube prints lying down with a flat this deep along its underside
tube_flat = 1; // [0 : 0.25 : 3]
// Clearance of the outer tube in the base's socket (diametral)
socket_clear = 0.3; // [0.1 : 0.05 : 0.8]

/* [Steel rod] */
// Rod diameter (1/4" = 6.35)
rod_d = 6.35; // [4 : 0.05 : 10]
// Rod length
rod_len = 400; // [150 : 5 : 1000]
// Clearance in the base socket (snug)
rod_clear_base = 0.2; // [0 : 0.05 : 1]
// Clearance in the sliding collar
rod_clear_collar = 0.4; // [0.1 : 0.05 : 1]
// Collar height
collar_h = 30; // [15 : 1 : 60]

/* [Guide arm and ring] */
// Arm thickness, across (Y): also the ring's
arm_t = 8; // [4 : 0.5 : 15]
// Arm depth, top to bottom
arm_h = 10; // [6 : 0.5 : 20]
// Inside diameter of the ring, at its narrowest
eye_d = 20; // [4 : 0.5 : 30]
// Width of the ring round it
ring_w = 4; // [2.5 : 0.25 : 8]
// How far the ring's center reaches past the post's axis, away from the
// mast, so the thread comes off the spool at a steeper angle (-1: the
// ring's outer edge over the base's edge; 0: the ring over the post)
ring_reach = -1; // [-1 : 1 : 150]
// Gusset under the arm, where it meets the mast
gusset = 15; // [0 : 1 : 30]
// The ring (upper eye): printed closed; a brass grommet; a round ceramic eyelet; or a screw-on ceramic slip-in guide
ring_style = "closed"; // [closed, grommet, eyelet, guide]

/* [Lower eye] */
// A second, horizontal eye on a collar on the mast, between the spool and the ring
lower_eye = true;
// Its height above the base's top (160 mm clears a half-pound cone; 229 mm, 9", clears an 8" cone)
low_eye_h = 160; // [60 : 1 : 400]
// Its inside diameter, unlined (narrower than the ring, to keep the thread from twisting)
low_eye_d = 5; // [3 : 0.25 : 10]
// Its style: the same choices as the ring's
low_style = "grommet"; // [closed, grommet, eyelet, guide]
// Thickness of its arm and of the tab round the eye
low_tab_t = 6; // [3 : 0.5 : 12]
// Width of its arm
low_arm_w = 12; // [6 : 0.5 : 20]
// Height of its collar
low_col_h = 22; // [14 : 1 : 50]
// Clearance of the collar on the mast (diametral)
low_col_clear = 0.4; // [0.1 : 0.05 : 1]

/* [Peg cap] */
// Pegs for spools and bobbins that must turn as they unwind (stack-wound spools, bobbins), on a cap over the post
pegs = 3; // [1 : 1 : 6]
// The angle the pegs spread over (turn the cap so none points at the mast)
peg_spread = 180; // [0 : 5 : 300]
// Their tilt up from level, so spools stay on
peg_tilt = 10; // [0 : 1 : 30]
// Peg diameter: 3/16" (4.76 mm) steel rod, like a machine's spool pin
peg_d = 4.76; // [3 : 0.01 : 8]
// Diametral fit of the rod in its socket (less than 0 to press it in)
peg_fit = -0.05; // [-0.3 : 0.05 : 0.5]
// How deep the rods go into the cap
peg_socket = 10; // [6 : 0.5 : 16]
// How far the rods stand out of the cap; cut them to this plus peg_socket
// (60 + 10 = 70 mm holds any stack-wound spool and a Spool Cap)
peg_len = 60; // [30 : 1 : 150]
// The cap's outside diameter. It covers the whole post and stands on the base
peg_cap_d = 30; // [20 : 1 : 50]
// It grips the post's straight tip, near its root, so it won't turn:
// that band's length, and its diametral clearance there (less to grip harder)
peg_cap_grip_len = 20; // [5 : 1 : 40]
peg_cap_grip = 0.2; // [-0.2 : 0.05 : 0.6]

/* [Eye styles] */
// Grommet: its trade size (#00 is 3/16" ID, #0 1/4", #1 9/32", #2 3/8"),
// or custom, to set the three sizes below yourself
grommet_size = "#00"; // [#00, #0, #1, #2, custom]
// Custom grommet: hole for its barrel (the barrel's outside diameter, plus 0.5 or so)
grommet_hole = 5.8; // [4 : 0.1 : 14]
// Custom grommet: the plastic it's set through (no more than the grommet's rated material thickness)
grommet_web = 1.5; // [0.8 : 0.1 : 4]
// Custom grommet: counterbore on the washer side, for the washer and the setting tool (the washer's diameter, plus 2 or so)
grommet_cb_d = 13; // [8 : 0.5 : 30]
// Ceramic eyelet: shank diameter (default: Eldon B-051-AW, 4.8 mm bore)
cer_shank_d = 9.5; // [3 : 0.1 : 16]
// Its flange's diameter
cer_flange_d = 12.7; // [4 : 0.1 : 20]
// Its flange's thickness (overall length less shank length)
cer_flange_t = 1.5; // [0.5 : 0.1 : 5]
// Diametral clearance for the shank (0 or less for a press fit; or glue it)
cer_fit = 0.1; // [-0.2 : 0.05 : 0.5]
// Ceramic slip-in guide (default: the 16.3 mm "No. 5-1" lock-type wire guide; measure yours): width of the face the aperture goes through
gd_w = 16.3; // [8 : 0.1 : 30]
// Its height, from the face with the mounting hole to the opposite face
gd_h = 12.3; // [6 : 0.1 : 30]
// Its depth, along the aperture
gd_d = 8.4; // [4 : 0.1 : 20]
// The mounting hole: diameter, and its center from the guide's nearer end
gd_hole_d = 5; // [2 : 0.1 : 10]
gd_hole_x = 4; // [2 : 0.1 : 15]
// The aperture: its diameter, and its center from that same end, and from the mounting-hole face
gd_ap_d = 4.3; // [2 : 0.1 : 10]
gd_ap_x = 9.5; // [3 : 0.1 : 25]
gd_ap_z = 6.5; // [3 : 0.1 : 25]
// How deep the guide sits in its pocket
gd_pocket = 1.5; // [0.5 : 0.25 : 4]
// Its screw (M4): clearance hole, and the nut's slot across the flats and thickness
gd_screw_d = 4.4; // [2.5 : 0.1 : 6.5]
gd_nut_af = 7.2; // [5 : 0.1 : 11]
gd_nut_t = 3.4; // [2 : 0.1 : 6]

/* [Hardware] */
// The knobs' bolts and nuts: M5 (x 20), or #10-24 (x 1") as sold in
// Harbor Freight's SAE assortment (#10-24 HF) or with a standard 5/16"
// head; or #8-32, or 1/4-20 (the easiest to find in stainless); or custom,
// set by the five sizes marked "custom" below
hardware = "M5"; // [M5, #10-24 HF, #10-24, #8-32, 1/4-20, custom]
// Custom: bolt clearance hole diameter
bolt_d = 5.4; // [3 : 0.1 : 8]
// Custom: nut across the flats, plus clearance
nut_af = 8.3; // [5 : 0.1 : 13]
// Plastic between the base's lock nut and the outside of the mast's boss
// (the nut's slot runs the base's full height behind it)
boss_wall = 6; // [3 : 0.5 : 12]
// Custom: nut thickness, plus clearance
nut_t = 4.4; // [2 : 0.1 : 8]
// Extra room in the outer tube's nut slot, on its width and thickness.
// That slot prints lying on its side, so its roof is a bridge, and a
// sagging bridge eats the thickness clearance; the base's and the lower
// eye's slots stand upright and don't need it.
tube_nut_slack = 0.4; // [0 : 0.1 : 1.5]
// Custom: bolt head across the flats, plus clearance
head_af = 8.2; // [5 : 0.1 : 13]
// Custom: bolt head height
head_t = 3.5; // [2 : 0.1 : 6]
// Knob diameter
knob_d = 26; // [14 : 0.5 : 40]
// Knob height
knob_h = 10; // [6 : 0.5 : 20]

/* [Hidden] */
// The knobs' hardware: [name, clearance hole, nut across flats, nut
// thickness, head across flats, head height, inch?]. M5: an ISO 4017 bolt
// (8 mm head) and ISO 4032 nut (8 x 4 mm). #10-24: a hex-head machine
// screw (5/16" head, 0.12" tall) and machine-screw nut (3/8" x 1/8").
// #10-24 HF: the #10-24 x 1" machine bolts and nuts in Harbor Freight's
// 240-piece SAE assortment (item 67532), as measured: a stamped head
// about 9.33 mm (3/8") across the flats and 2.8 mm tall; nut 9.3 x 3.25.
// #8-32: a hex-head machine screw (1/4" head, 0.093" tall) and nut
// (11/32" x 1/8").
// 1/4-20: a hex cap screw (7/16" head, 5/32" tall) and finished hex nut
// (7/16" x 7/32"). Each with clearance.
hw_table = [["M5", 5.4, 8.3, 4.4, 8.2, 3.5, false],
            ["#10-24 HF", 5.3, 9.6, 3.65, 9.55, 3.0, true],
            ["#10-24", 5.3, 9.8, 3.6, 8.15, 3.2, true],
            ["#8-32", 4.6, 9.0, 3.6, 6.55, 2.6, true],
            ["1/4-20", 6.8, 11.4, 6.0, 11.35, 4.2, true]];
hw_row  = [for (r = hw_table) if (r[0] == hardware) r];
hw      = len(hw_row) ? hw_row[0] : ["custom", bolt_d, nut_af, nut_t, head_af, head_t, false];
b_d     = hw[1];
n_af    = hw[2];
n_t     = hw[3];
h_af    = hw[4];
h_t     = hw[5];
hw_inch = hw[6];
hw_name = hardware == "#10-24 HF" ? "#10-24" : hardware;

$fn = 96;
eps = 0.01;

// ------------------------------------------------------------------ derived
printed = mast == "printed";
rod_r   = rod_d / 2;
to_r    = tube_od / 2;
in_r    = inner_d / 2;
bore_r  = in_r + tube_clear;                                // the outer tube's bore
mh      = printed ? to_r : rod_r;                           // the mast's radius
mast_x  = max_spool_d / 2 + spool_rod_clear + mh;           // mast axis from the post's
nut_gap = 1.2;                                              // from the mast's face to the nut
lock_out = mh + nut_gap + n_t + boss_wall;                // mast axis to the boss's outer face
// Printed mast: the inner tube prints lying down with its flat underneath
// and its arm flush with that, so the ring is off the tube's axis by
// in_r - tube_flat - arm_t / 2 across the arm; the mast stands off the
// post's line by as much, the other way, to put the ring over the post.
// Rod: the guide's collar block round the rod, and the rod placed likewise.
cb      = rod_r + 5;                                        // collar half-width (X)
cy0     = -(rod_r + rod_clear_collar / 2 + nut_gap + n_t + 2.5);   // knob face
cy1     = rod_r + rod_clear_collar / 2 + 3;                 // bed face, with the arm
y_rod   = -(cy1 - arm_t / 2);
ring_dy = -(in_r - tube_flat) + arm_t / 2;                  // the ring's offset from the inner tube's axis
mast_y  = printed ? -ring_dy : y_rod;                       // the socket's center
boss_r  = mh + (printed ? socket_clear : rod_clear_base) / 2 + nut_gap + n_t + boss_wall;
// the inner tube's lock, at the outer tube's top: a boss on its +X side
il_z    = 12;                                               // the bolt, below the outer tube's top
il_len  = 2 * il_z;                                         // the boss's length
il_x    = bore_r + nut_gap + n_t + tube_nut_slack + 3;      // the boss's outer face, from the axis
il_w    = n_af + tube_nut_slack + 5;                        // its width
// the inner tube stops with its arm's gusset clear of the outer tube's top
g_clear = arm_h + gusset + 2;
bore_len = inner_len - g_clear;                             // the outer tube's bore, from its top
// a liner's outside: what the plastic round it has to clear
// Grommets by trade size: [hole for the barrel, plastic set through,
// washer-side counterbore]. The hole is the size's punch (3/16", 1/4",
// 9/32", 3/8") plus 1 mm, about 0.5 mm over the barrel; the web is about
// three-quarters of the size's rated material thickness; the counterbore
// is the flange's diameter (0.425", 0.545", 0.682", 0.815") plus 2.2 mm.
grommet_table = [["#00", 5.8, 1.5, 13], ["#0", 7.4, 2.0, 16], ["#1", 8.2, 2.2, 19.5], ["#2", 10.5, 2.5, 23]];
g_row   = [for (r = grommet_table) if (r[0] == grommet_size) r];
g_hole  = len(g_row) ? g_row[0][1] : grommet_hole;
g_web   = len(g_row) ? g_row[0][2] : grommet_web;
g_cb    = len(g_row) ? g_row[0][3] : grommet_cb_d;
g_id    = grommet_size == "#00" ? "3/16\"" : grommet_size == "#0" ? "1/4\"" : grommet_size == "#1" ? "9/32\"" : grommet_size == "#2" ? "3/8\"" : "custom";
function liner_od(st) = st == "grommet" ? g_cb : st == "eyelet" ? max(cer_shank_d + cer_fit, cer_flange_d + 0.3) : 0;
ring_or = max(eye_d / 2 + ring_w, liner_od(ring_style) / 2 + 2);
low_r   = max(low_eye_d / 2 + 3, liner_od(low_style) / 2 + 2);  // the lower eye's tab, round the eye
gd_pad  = gd_d + 4;                                         // the guide's pad: across the guide
gd_blk  = gd_nut_t + 4;                                     // the lower eye's end block: thickness behind the guide
// the guide's screw: through the guide and the pad or block, and its nut, 1 mm out
gd_screw = gd_h - gd_pocket + max(arm_h, gd_blk) + 1;
gd_stock = [for (l = [10 : 2 : 40]) if (l >= gd_screw && (l <= 20 || l % 5 == 0)) l][0];
// the lower eye's collar: its bore, and the wall that holds its nut
lc_r    = mh + low_col_clear / 2;
lc_x    = lc_r + nut_gap + n_t + 3;
lc_z    = base_h + low_eye_h + low_tab_t / 2 - low_col_h;   // its foot, above the table
R       = base_d / 2;
ring_x  = ring_reach < 0 ? max(0, R - ring_or) : ring_reach;   // the ring's center, past the post's axis
arm_L   = mast_x + ring_x;                                  // mast axis to the ring's center
r_in    = R - base_wall;
cap_r   = cap_d / 2;
cap_dep = 0.3 * cap_pitch;                                  // thread depth (45° flanks)
pt_dep  = 0.3 * post_thread_pitch;
// The post's foot overhangs its thread as it prints. A 45° collar under the
// foot, from the thread out to pc_r, carries part of that, and sits in a
// 45° countersink at the socket's mouth; a groove round it, to pr_r,
// takes any droop from the rest, and the foot seats outside it. The
// countersink starts at the groove's full width, below it.
pc_r    = post_thread_d / 2 + 1.2;
pr_r    = min(post_bot_d / 2 - 0.8, pc_r + 1.2);
col_r   = post_thread_d / 2 + 4;                            // column round the post socket
z_cone  = cap_len + 1;                                      // top of the cap's zone
z_cham  = base_h - base_top;                                // chamber roof
cone_top = z_cone + (r_in - cap_r);                         // the 45° funnel reaches the wall

function post_r(z) =
    z >= post_h - post_tip_len ? post_top_d / 2
  : let(t = z / (post_h - post_tip_len))
    post_top_d / 2 + (post_bot_d - post_top_d) / 2 * pow(1 - t, post_flare);
// steepest slope (dr/dz) of a flare, to check against 45°
function flare_slope(dr, len, p) = dr * p / len;
// The peg cap covers the whole post and stands on the base, which carries
// it. Its bore is the post's profile with 0.3 mm clearance, except a band
// on the post's straight tip, at its root, that grips it. The tip is
// straight, so the grip doesn't change where the cap comes to rest.
pc_top  = 4;                                                // its roof over the post's tip
peg_cap_len = post_h + pc_top;
pc_z    = 0;                                                // its foot, on the base
pc_cl   = 0.3;
pc_g0   = post_h - post_tip_len + 2;                        // the grip band, from here up
pc_g1   = min(pc_g0 + peg_cap_grip_len, post_h - post_top_d);
pc_pz   = peg_cap_len - pc_top - peg_d - 3;                 // the pegs' height on the cap

// ballast volume (cm^3), roughly: cylinder and funnel, less the column, boss and ribs
v_cyl   = PI * r_in * r_in * max(0, z_cham - cone_top);
v_cone  = PI * (cone_top - z_cone) / 3 * (r_in * r_in + r_in * cap_r + cap_r * cap_r);
v_out   = PI * col_r * col_r * (z_cham - z_cone) + PI * boss_r * boss_r * (z_cham - z_cone) * 0.5
        + ribs * rib_t * (r_in - col_r) * (z_cham - z_cone) * 0.85;
v_ball  = (v_cyl + v_cone - v_out) / 1000;

outer_top = base_h - mast_socket + tube_len;                // the outer tube's top, above the table
inner_lo  = outer_top + g_clear;                            // the inner tube's top, lowest
inner_hi  = outer_top + inner_len - min_overlap;            //   and highest
eye_lo  = printed ? inner_lo - arm_h / 2 : max(base_h, lower_eye ? lc_z + low_col_h + 1 : 0) + collar_h - arm_h / 2;
eye_hi  = printed ? inner_hi - arm_h / 2 : base_h - mast_socket + rod_len - 10 - arm_h / 2;
// bolt length: through the knob below its head, then to the mast (each lock)
bolt_path = max(lock_out - mh, lc_x - mh,
                printed ? il_x - in_r : -cy0 - rod_r - rod_clear_collar / 2);
bolt_len_base = bolt_path + knob_h - h_t;
lock_stock = [for (l = [16 : 2 : 30]) if (l >= bolt_len_base + 1.5 && (l <= 20 || l % 5 == 0)) l][0];   // stock: 16, 18, 20, 25, 30
inch_stock = [[0.5, "1/2\""], [0.625, "5/8\""], [0.75, "3/4\""], [1, "1\""], [1.25, "1 1/4\""], [1.5, "1 1/2\""]];
lock_inch  = [for (r = inch_stock) if (r[0] * 25.4 >= bolt_len_base + 1.5) r[1]][0];

// ------------------------------------------------------------------ checks
assert(mast_x + lock_out > R - 1, "the mast's boss must reach the base's edge; raise max_spool_d or lower base_d");
assert(!printed || bore_r + 2.4 <= to_r - tube_flat, "the outer tube's wall is too thin: raise tube_od or lower inner_d");
assert(!printed || min_overlap > il_z + 10, "min_overlap must cover the inner tube's lock");
assert(!printed || bore_len <= tube_len - 5, "the inner tube is too long for the outer: lower inner_len or raise tube_len");
assert(!printed || !lower_eye || lc_z + low_col_h <= outer_top - il_len - 2, "the lower eye's collar reaches the inner tube's lock: lower low_eye_h, or lengthen tube_len");
assert(!printed || !lower_eye || lc_z >= base_h + 2, "low_eye_h is too low for its collar");
assert(low_style != "grommet" || low_tab_t >= g_web, "low_tab_t must be at least the grommet's web");
assert(gd_ap_x > gd_hole_x + gd_hole_d / 2 + gd_ap_d / 2 || gd_ap_z > gd_ap_d / 2, "the guide's aperture and mounting hole overlap: check gd_ap_x and gd_hole_x");
assert(gd_ap_z - gd_pocket > gd_ap_d / 2 + 0.5, "the guide's aperture would be in its pocket: raise gd_ap_z or lower gd_pocket");
assert(peg_cap_d / 2 - peg_socket > post_top_d / 2 + pc_cl + 1.2, "peg_socket is too deep for peg_cap_d");
assert(peg_cap_d / 2 > post_bot_d / 2 + pc_cl + 2, "peg_cap_d is too small over the post's foot");
assert(g_cb > g_hole + 3, "the grommet's counterbore must clear the grommet");
assert(!lower_eye || eye_lo - arm_h / 2 - ring_or > base_h + low_eye_h + low_tab_t / 2 + 5, "the ring at its lowest comes down to the lower eye");
assert(cone_top <= z_cham, str("the ballast funnel doesn't fit; raise base_h to ", ceil(cone_top + base_top)));
assert(cap_r + cap_lip + 3 < r_in, "the cap is too large for the base");
assert(mast_socket <= base_h - 4, "mast_socket leaves under 4 mm under the mast");
assert(post_thread_len + 2 <= z_cham - z_cone + base_top, "the post thread is longer than the base allows");
assert(post_top_d > post_pin_d + 1.6, "post_pin_d leaves too thin a tip");
assert(pc_r + 1 < post_bot_d / 2, "post_bot_d is too small over the post's thread for its collar");

echo(str("=== Thread stand ==="));
echo(str("Base: ", base_d, " mm across (", round((R + mast_x + lock_out) * 10) / 10, " with the mast's boss), ",
         base_h, " mm tall; spools up to ", max_spool_d, " mm across stand clear of the mast"));
echo(str("Ballast: about ", round(v_ball), " cm^3, about ", round(v_ball * 1.6 / 10) / 100, " kg of dry sand, ",
         round(v_ball * 4.6 / 10) / 100, " kg of steel shot or BBs"));
echo(str("Ring arm: the ring's center ", round(ring_x * 10) / 10, " mm past the post's axis; arm ", round(arm_L * 10) / 10, " mm from the mast's axis"));
echo(str("Post: ", post_h, " mm, ", post_bot_d, " mm at the foot to ", post_top_d, " mm; cores ",
         post_top_d, "-", post_bot_d, " mm"));
if (printed)
    echo(str("Ring: its center about ", round(eye_lo), " to ", round(eye_hi), " mm above the table, on a ",
             inner_d, " mm tube ", inner_len, " mm long in a ", tube_od, " mm tube ", tube_len, " mm long, overlapping at least ", min_overlap, " mm"));
else
    echo(str("Ring: its center about ", round(eye_lo), " to ", round(eye_hi), " mm above the table, on a ",
             rod_d, " mm rod ", rod_len, " mm long"));
if (lower_eye)
    echo(str("Lower eye: ", round(base_h + low_eye_h), " mm above the table (", low_eye_h,
             " above the base); it clears a spool or cone up to ", floor(low_eye_h - low_tab_t / 2 - 3), " mm tall on the base"));
echo(str("Hardware: ", lower_eye ? 3 : 2, " knobs, each on ",
         hardware == "custom" ? "a hex bolt" : str(hardware == "M5" ? "an " : "a ", hw_name, " x ", hw_inch ? lock_inch : lock_stock, " hex bolt",
             hardware == "#10-24 HF" ? " (Harbor Freight's, 3/8\" head)" : ""),
         " (at least ", ceil(bolt_len_base + 1.5), " mm), with ", hardware == "custom" ? "its" : str(hardware == "M5" ? "an " : "a ", hw_name), " hex nut"));
echo(str("Peg cap: ", pegs, " pegs of ", peg_d, " mm steel rod (3/16\" at the default), each cut ",
         peg_len + peg_socket, " mm long; they stand ", round(base_h + pc_z + pc_pz), " mm above the table"));
for (e = [["Ring", ring_style], ["Lower eye", low_style]]) if (e[0] == "Ring" || lower_eye) {
    st = e[1];
    if (st == "grommet") echo(str(e[0], ": a ", grommet_size == "custom" ? "custom" : str(grommet_size, " (", g_id, " ID)"),
                                  " brass grommet with its washer, in a ", g_hole, " mm hole, set through ", g_web, " mm"));
    if (st == "eyelet") echo(str(e[0], ": a ceramic eyelet, ", cer_shank_d, " mm shank, ", cer_flange_d, " mm flange"));
    if (st == "guide") echo(str(e[0], ": a ceramic slip-in guide, ", gd_w, " x ", gd_h, " x ", gd_d, " mm, on an M4 x ", gd_stock,
                                " screw (at least ", ceil(gd_screw), " mm) and nut"));
}
if (flare_slope((post_bot_d - post_top_d) / 2, post_h - post_tip_len, post_flare) > 1)
    echo("WARNING: the post's flare is flatter than 45 degrees at its foot");
if (R + mast_x + lock_out > 250) echo("WARNING: the base may not fit a 256 mm bed");
if (printed && (tube_len + tube_od) / sqrt(2) > 250) echo("WARNING: the outer tube may not fit across a 256 mm bed's diagonal");
if (printed && inner_len > 250) echo("WARNING: the inner tube, with its arm, may not fit a 256 mm bed");
if (arm_L + ring_or + (printed ? in_r : cb) > 250) echo("WARNING: the ring's arm may be too long for a 256 mm bed: lower ring_reach");
echo("====================");

// ------------------------------------------------------------------ base
// 2D: the boss that holds the mast
module boss2d(inset = 0) translate([mast_x, mast_y]) circle(r = boss_r - inset);
// 2D outline: the base's circle and the boss
module base_outline(inset = 0) {
    hull() {
        circle(r = R - inset);
        boss2d(inset);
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
                    // the mast's boss stays solid
                    linear_extrude(base_h) boss2d();
                }
            }
            // column under the post socket
            translate([0, 0, z_cone]) cylinder(r = col_r, h = base_h - z_cone);
            // ribs
            if (ribs > 0)
                intersection() {
                    // union() matters: with lazy union (newer OpenSCAD) a bare
                    // for() hands each rib to intersection() separately
                    union() for (i = [0 : ribs - 1])
                        rotate(180 / ribs + i * 360 / ribs)
                            translate([0, -rib_t / 2, z_cone]) cube([R, rib_t, base_h - z_cone]);
                    chamber();
                }
        }
        // the cap's hole: thread, and a counterbore for its rim
        translate([0, 0, -eps])
            trapezoidal_threaded_rod(d = cap_d, l = cap_len + 1 + 2 * eps, pitch = cap_pitch, thread_angle = 90,
                thread_depth = cap_dep, starts = 2, internal = true, bevel1 = false, bevel2 = false, left_handed = cap_hand == "left",
                $slop = thread_slop, anchor = BOTTOM, $fn = 128);
        // chamfer the thread's mouth (by hand: BOSL2's own lead-in is too long for so short a thread in some versions)
        translate([0, 0, cap_lip_t + 0.2 - eps])
            cylinder(d1 = cap_d + 2 * thread_slop + 1, d2 = cap_d - 2 * cap_dep, h = cap_dep + 0.5 + eps);
        translate([0, 0, -eps]) cylinder(r = cap_r + cap_lip + 0.3, h = cap_lip_t + 0.2 + eps);
        // the post's socket
        translate([0, 0, base_h - post_thread_len - 1])
            trapezoidal_threaded_rod(d = post_thread_d, l = post_thread_len + 1 + eps, pitch = post_thread_pitch,
                thread_angle = 90, thread_depth = pt_dep, starts = 1, internal = true, bevel1 = false, bevel2 = false,
                left_handed = post_hand == "left",
                $slop = thread_slop, anchor = BOTTOM);
        // its mouth: the relief groove, and below it a 45° countersink for the
        // post's collar. The countersink starts at the groove's full width, so
        // the groove has no flat floor: the base prints top-down, and a flat
        // floor there was an overhang that pulled the socket's walls in.
        let (rm = post_thread_d / 2 - pt_dep,
             ct = post_seat_relief > 0 ? pr_r : pc_r + 0.3,
             zt = base_h - post_seat_relief) {
            translate([0, 0, zt - (ct - rm)]) cylinder(r1 = rm, r2 = ct + eps, h = ct - rm + eps);
            if (post_seat_relief > 0)
                translate([0, 0, zt - eps]) cylinder(r = pr_r, h = post_seat_relief + 2 * eps);
        }
        // the mast's socket, with an eased mouth
        translate([mast_x, mast_y, base_h - mast_socket]) {
            sd = 2 * mh + (printed ? socket_clear : rod_clear_base);
            cylinder(d = sd, h = mast_socket + eps);
            translate([0, 0, mast_socket - 0.8]) cylinder(d1 = sd, d2 = sd + 1.6, h = 0.8 + eps);
        }
        // its locking bolt: from the outside, through a nut, onto the mast
        translate([0, mast_y, 0]) bolt_lock(mast_x, base_h - mast_socket / 2, +1, false, 0);
        // feet
        if (foot_d > 0)
            for (a = [45 : 90 : 315])
                rotate(a) translate([(R + cap_r + cap_lip) / 2 + 1, 0, -eps]) cylinder(d = foot_d, h = foot_depth + eps);
    }
}

// A radial lock bolt into a rod at x0, at height z: along +X (dir +1) or -Y
// (dir -1). A slot for its nut runs from the nut to a face: up (open_up,
// through `reach` mm) or down to z = 0.
module bolt_lock(x0, z, dir, open_up, reach) {
    gap = mh + nut_gap;
    translate([x0, 0, z]) rotate(dir > 0 ? 0 : -90) {
        // bolt hole, pointed (teardrop) both ways so it prints either way up
        rotate([0, 90, 0]) linear_extrude(lock_out + 20) teardrop2d(b_d / 2);
        // (the nut stands on a point, so the slot's closed end is that far past the bolt)
        if (open_up) translate([gap, -n_af / 2, -n_af / 2 / cos(30)]) cube([n_t, n_af, reach]);
        else translate([gap, -n_af / 2, -z - eps]) cube([n_t, n_af, z + n_af / 2 / cos(30)]);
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
                        thread_depth = cap_dep, starts = 2, bevel1 = false, bevel2 = false, anchor = BOTTOM, $fn = 128,
                        left_handed = cap_hand == "left");
                // chamfer the top end
                cylinder(r1 = cap_r - cap_dep + cap_len + 0.5, r2 = cap_r - cap_dep, h = cap_len + 0.5);
            }
        }
        // hollow, to save plastic, leaving a 3 mm floor and wall
        translate([0, 0, 3]) cylinder(r = cap_r - cap_dep - 3, h = cap_len);
        // coin slot underneath
        if (cap_slot_w > 0)
            translate([-cap_r * 0.45, -cap_slot_w / 2, -eps]) cube([cap_r * 0.9, cap_slot_w, 1.8]);
        // OPEN and CLOSE arrows, drawn as seen from outside (from below, the
        // stand turned over), so mirrored into the cap's own frame
        if (cap_arrows)
            translate([0, 0, -eps]) linear_extrude(cap_mark_depth + eps) mirror([1, 0, 0]) cap_marks2d();
    }
}

// Seen from outside, a right-hand thread opens anticlockwise
module cap_marks2d() {
    ra = cap_r * 0.72;                          // the arrows' radius
    w  = max(1.6, cap_r * 0.05);                // their line width
    th = max(5, cap_r * 0.16);                  // the lettering's height
    cw = cap_hand == "left" ? -1 : 1;           // +1: OPEN runs anticlockwise
    // OPEN above the coin slot, CLOSE below; each arrow runs the way it says
    arc_arrow(ra, 90 - 40 * cw, 90 + 40 * cw, w);
    arc_arrow(ra, 270 + 40 * cw, 270 - 40 * cw, w);
    for (m = [["OPEN", 1], ["CLOSE", -1]])
        translate([0, m[1] * (cap_slot_w / 2 + th * 0.4 + th / 2)])
            text(m[0], size = th, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
}

// An arc of radius r from angle a0 to a1 (either way round), w wide, with
// an arrowhead at a1
module arc_arrow(r, a0, a1, w) {
    d  = a1 > a0 ? 1 : -1;
    hl = (2.2 * w) / (PI * r) * 180;            // the head's length, in degrees
    e  = a1 - d * hl;                           // where the line meets the head
    n  = 24;
    pts = [for (i = [0 : n]) let(a = a0 + (e - a0) * i / n) [cos(a), sin(a)]];
    polygon(concat([for (p = pts) p * (r + w / 2)], [for (i = [n : -1 : 0]) pts[i] * (r - w / 2)]));
    polygon([[cos(e), sin(e)] * (r + 1.3 * w), [cos(a1), sin(a1)] * r, [cos(e), sin(e)] * (r - 1.3 * w)]);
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
                        thread_angle = 90, thread_depth = pt_dep, starts = 1, bevel1 = false, bevel2 = false, anchor = BOTTOM,
                        left_handed = post_hand == "left");
                // chamfer the bottom end
                translate([0, 0, -post_thread_len])
                    cylinder(d1 = post_thread_d - 2 * pt_dep - 1, d2 = post_thread_d + 2 * (post_thread_len + 1), h = post_thread_len + 1);
            }
            // the 45° collar under the foot, carrying its overhang
            translate([0, 0, -(pc_r - post_thread_d / 2)])
                cylinder(r1 = post_thread_d / 2, r2 = pc_r, h = pc_r - post_thread_d / 2 + eps, $fn = 64);
        }
        if (post_pin_d > 0)
            translate([0, 0, -post_thread_len - eps]) cylinder(d = post_pin_d, h = post_h + post_thread_len - 3);
    }
}

// ------------------------------------------------------------------ guide
// All in the stand's own coordinates: X toward the mast from the post,
// Z up, the ring's axis along Y. The guide parts print lying down, the
// ring flat on the bed, so it comes out perfectly round with no supports.

// The ring's bore, its axis along Z: a straight throat, then on each face an
// arc turning into a 45° flare, so it prints either way up and the thread
// never runs over a sharp edge
module eye_hole(t, d = eye_d) {
    r0 = d / 2;
    rf = 2;                       // radius of the arc
    za = rf * sin(45);
    ra = r0 + rf * (1 - cos(45));
    zt = max(0.3, t / 2 - za - 1.2);   // straight throat, half-length
    ro = ra + (t / 2 - zt - za);
    prof = concat(
        [[0, -t / 2 - eps], [ro + eps, -t / 2 - eps]],
        [for (a = [45 : -9 : 0]) [r0 + rf * (1 - cos(a)), -zt - rf * sin(a)]],
        [for (a = [0 : 9 : 45]) [r0 + rf * (1 - cos(a)), zt + rf * sin(a)]],
        [[ro + eps, t / 2 + eps], [0, t / 2 + eps]]);
    rotate_extrude($fn = 64) polygon(prof);
}

// The arm, ring and gusset in X-Z, the mast's inner face at x = xf, the
// arm's top at z = zt; extruded across Y from y0 to y0 + arm_t
// `up` is +1 or -1: which way along Y is up as the part prints
module arm_ring(L, xf, zt, y0, g = gusset, up = -1) {
    zr = zt - arm_h / 2;
    gq = ring_style == "guide";
    // with a guide, its pad: the guide's hole end toward the mast, its aperture over the post
    xe = -L + gd_ap_x;                          // the guide's hole end
    xs = xe - gd_hole_x;                        // its screw
    yg = y0 + gd_pad / 2;                       // its center, across
    difference() {
        union() {
            translate([0, y0 + arm_t, 0]) rotate([90, 0, 0]) linear_extrude(arm_t)
                union() {
                    translate([gq ? xe - gd_w - 2 : -L, zt - arm_h]) square([L + xf + 1 + (gq ? gd_w + 2 - gd_ap_x : 0), arm_h]);
                    if (!gq) translate([-L, zr]) circle(r = ring_or);
                    if (g > 0)
                        polygon([[xf + 1, zt - arm_h + eps], [xf - g, zt - arm_h + eps], [xf + 1, zt - arm_h - g - 1]]);
                }
            if (gq) translate([xe - gd_w - 2, y0, zt - arm_h]) cube([gd_w + 4, gd_pad, arm_h]);
        }
        // (rotated, the plate's +z is -Y: a liner's counterbore must face up as it prints)
        if (!gq) translate([-L, y0 + arm_t / 2, zr]) rotate([90, 0, 0]) mirror([0, 0, up > 0 ? 1 : 0]) eye_bore(arm_t, eye_d, ring_style);
        else {
            // the pocket, the screw (pointed up, -Y, as the arm prints) and the nut's slot underneath
            translate([xe - gd_w - 0.2, yg - gd_d / 2 - 0.2, zt - gd_pocket]) cube([gd_w + 0.4, gd_d + 0.4, gd_pocket + eps]);
            translate([xs, yg, zt - arm_h - eps]) linear_extrude(arm_h + 2 * eps) rotate(90) teardrop2d(gd_screw_d / 2);
            translate([xs, yg, zt - arm_h - eps]) linear_extrude(gd_nut_t + eps) rotate(30) circle(d = gd_nut_af / cos(30), $fn = 6);
        }
    }
}

// An eye's bore through a plate from z = -t/2 to t/2, in one of the styles:
// closed (the printed eye_hole), grommet or eyelet. A liner goes in from +z (its counterbore), which is up as the
// plate prints: a grommet's flange against the -z face, its washer in the
// counterbore; a ceramic eyelet's flange in the counterbore, its shank
// through the plate.
module eye_bore(t, d, st) {
    if (st == "grommet") {
        translate([0, 0, -t / 2 - eps]) cylinder(d = g_hole, h = t + 2 * eps);
        translate([0, 0, -t / 2 + g_web]) cylinder(d = g_cb, h = t - g_web + eps);
    } else if (st == "eyelet") {
        translate([0, 0, -t / 2 - eps]) cylinder(d = cer_shank_d + cer_fit, h = t + 2 * eps);
        translate([0, 0, t / 2 - cer_flange_t]) cylinder(d = cer_flange_d + 0.3, h = cer_flange_t + eps);
    } else
        eye_hole(t, d);
}

// ------------------------------------------------------------------ printed mast
// A tube's section: round, less a flat tube_flat deep on its -X side, which
// is its underside as it prints
module tube2d(r) intersection() { circle(r = r); translate([-r + tube_flat, -r - 1]) square([2 * r + 2, 2 * r + 2]); }

// Outer tube: stands in the base's socket. Its bore, from the top, is
// pointed up (+X) as it prints, and stops where the inner tube's arm clears
// its top. A boss at its top, on +X, holds the inner tube's lock: a bolt
// through a nut onto the inner tube. Its origin is its foot, on its axis.
module tube_outer() {
    difference() {
        union() {
            linear_extrude(tube_len) tube2d(to_r);
            // the lock's boss, with a 45° foot (up, as it prints, is +X)
            translate([0, -il_w / 2, tube_len - il_len]) cube([il_x, il_w, il_len]);
            hull() {
                translate([0, -il_w / 2, tube_len - il_len]) cube([il_x, il_w, eps]);
                translate([0, -il_w / 2, tube_len - il_len - (il_x - to_r + 1)]) cube([to_r - 1, il_w, eps]);
            }
        }
        // the bore: round, pointed toward +X, its point cut off
        translate([0, 0, tube_len - bore_len]) linear_extrude(bore_len + eps)
            intersection() {
                hull() { circle(r = bore_r); translate([bore_r * sqrt(2), 0]) square(0.01, center = true); }
                translate([-bore_r - 1, -bore_r - 1]) square([2 * bore_r + 1 + 1.2, 2 * bore_r + 2]);
            }
        // an eased mouth
        translate([0, 0, tube_len - 1]) cylinder(r1 = bore_r, r2 = bore_r + 1, h = 1 + eps);
        // the lock: bolt along +X, its nut's slot open at the top
        translate([0, 0, tube_len - il_z]) {
            rotate([0, 90, 0]) cylinder(d = b_d, h = il_x + 1, $fn = 32);
            let (af = n_af + tube_nut_slack, nt = n_t + tube_nut_slack, pt = af / 2 / cos(30)) {
                translate([bore_r + nut_gap, -af / 2, -pt]) cube([nt, af, il_z + pt + eps]);
                // a lead-in at the slot's mouth
                translate([bore_r + nut_gap + nt / 2, 0, il_z - 1]) hull() {
                    cube([nt, af, eps], center = true);
                    translate([0, 0, 1 + eps]) cube([nt + 1.6, af + 1.6, eps], center = true);
                }
            }
        }
    }
}
// prints lying down, its boss up
module tube_outer_print() translate([0, 0, to_r - tube_flat]) rotate([0, -90, 0]) tube_outer();

// Inner tube: slides and turns in the outer one. The arm and ring at its
// top, flush with its flat, so the ring lies flat on the bed as it prints
// and comes out round. A line round it marks the least overlap: keep it
// inside the outer tube. Its origin is its foot, on its axis; its flat is
// on -Y here.
module tube_inner() {
    difference() {
        union() {
            rotate(90) linear_extrude(inner_len) tube2d(in_r);
            arm_ring(arm_L, -in_r, inner_len, -in_r + tube_flat, up = 1);
            // fill between the arm and the tube's flat, so the arm's whole
            // side, gusset and all, lies on the bed
            let (y0 = -in_r + tube_flat, zb = inner_len - arm_h - gusset - 1)
                translate([-in_r - 1, y0, zb]) cube([in_r + 1, arm_t, inner_len - zb]);
        }
        // a chamfer at its foot
        translate([0, 0, -eps]) difference() { cylinder(r = in_r + 1, h = 1.2); cylinder(r1 = in_r - 1.2, r2 = in_r, h = 1.2); }
        // the line
        translate([0, 0, min_overlap - 0.5]) difference() { cylinder(r = in_r + 1, h = 1); cylinder(r = in_r - 0.6, h = 1); }
    }
}
// prints lying down, flat underneath, the ring flat on the bed
module tube_inner_print() translate([0, 0, in_r - tube_flat]) rotate([90, 0, 0]) tube_inner();

// ------------------------------------------------------------------ lower eye
// A collar on the mast with an arm at its top, out to a horizontal eye over
// the post. Loosen its knob a little and it swings aside, for a cone change.
// Origin: the collar's axis, at its foot. The eye is at (ex, ey).
module lower_eye_part() {
    ex = -mast_x;
    ey = -mast_y;
    t  = low_tab_t;
    zt = low_col_h;                             // the arm's top
    gq = low_style == "guide";
    ua = atan2(ey, ex);                         // the arm's direction, out to the eye
    // with a guide: it stands against an end block, its aperture over the
    // post, upright; its mounting face at -gd_ap_z (along the arm) from the
    // aperture; it's held low enough that the block stays under the arm's top
    gzc = zt - 2 - gd_d / 2;                    // the guide's middle, in height
    bz0 = gzc - gd_d / 2 - 2;                   // the block's foot
    difference() {
        union() {
            // collar, thickened on +X for the lock's nut
            linear_extrude(low_col_h) hull() {
                circle(r = lc_r + 3);
                translate([0, -(n_af + 5) / 2]) square([lc_x, n_af + 5]);
            }
            // arm and tab (or, with a guide, the arm out to its end block)
            translate([0, 0, zt - t]) linear_extrude(t) hull() {
                if (gq) translate([ex, ey]) rotate(ua) translate([-gd_ap_z + gd_pocket - gd_blk, -low_arm_w / 2]) square([eps, low_arm_w]);
                else translate([ex, ey]) circle(r = low_r);
                circle(r = low_arm_w / 2);
            }
            if (gq) translate([ex, ey, 0]) rotate(ua)
                translate([-gd_ap_z + gd_pocket - gd_blk, -(gd_w - gd_ap_x) - 2, bz0]) cube([gd_blk, gd_w + 4, zt - bz0]);
            // gusset under the arm, down the collar
            g = min(gusset, low_col_h - t);
            hull() {
                translate([0, 0, zt - t]) linear_extrude(eps)
                    hull() { circle(r = low_arm_w / 2 - 1); translate([ex, ey] * (lc_r + 3 + g) / norm([ex, ey])) circle(r = low_arm_w / 2 - 1); }
                translate([0, 0, zt - t - g]) linear_extrude(eps) circle(r = low_arm_w / 2 - 1);
            }
        }
        // bore, eased at both ends
        translate([0, 0, -eps]) cylinder(r = lc_r, h = low_col_h + 2 * eps);
        for (z = [0, low_col_h]) translate([0, 0, z]) mirror([0, 0, z > 0 ? 1 : 0])
            translate([0, 0, -eps]) cylinder(r1 = lc_r + 0.8, r2 = lc_r, h = 0.8);
        // the eye: its liner goes in from below, which is up as it prints
        if (!gq) translate([ex, ey, zt - t / 2]) mirror([0, 0, 1]) eye_bore(t, low_eye_d, low_style);
        // the guide's pocket, its screw along the arm, and the nut's slot (open at the foot)
        else translate([ex, ey, 0]) rotate(ua) {
            translate([-gd_ap_z - eps, -(gd_w - gd_ap_x) - 0.2, gzc - gd_d / 2 - 0.2]) cube([gd_pocket + eps, gd_w + 0.4, gd_d + 0.4]);
            translate([-gd_ap_z + gd_pocket - gd_blk - 1, gd_ap_x - gd_hole_x, gzc]) rotate([0, 90, 0]) linear_extrude(gd_blk + 2) teardrop2d(gd_screw_d / 2);
            translate([-gd_ap_z + gd_pocket - gd_blk + 1.5, gd_ap_x - gd_hole_x - gd_nut_af / 2, bz0 - eps])
                cube([gd_nut_t, gd_nut_af, gzc - bz0 + gd_nut_af / 2 / cos(30) + eps]);
        }
        // the lock: bolt along +X (pointed both ways), its nut's slot open at the foot
        translate([0, 0, (low_col_h - t) / 2]) {
            rotate([0, 90, 0]) linear_extrude(lc_x + 1) teardrop2d(b_d / 2);
            translate([lc_r + nut_gap, -n_af / 2, -(low_col_h - t) / 2 - eps]) cube([n_t, n_af, (low_col_h - t) / 2 + n_af / 2 / cos(30) + eps]);
        }
    }
}
// prints upside down, arm on the bed
module lower_eye_print() translate([0, 0, low_col_h]) rotate([180, 0, 0]) lower_eye_part();

// A hole's section, pointed toward -Y (up, as some parts print), the
// point cut off flat at `cap` past the circle
module tear_y(r, cap = 1.5) {
    intersection() {
        hull() { circle(r = r); translate([0, -r * sqrt(2)]) square(0.01, center = true); }
        translate([-r - 1, -r - cap]) square([2 * r + 2, 2 * r + cap + 1]);
    }
}

// Rod guide: a block that slides on the rod, its bore a teardrop pointing
// up as printed; the arm and ring at its top; a lock bolt through a nut
module guide() {
    zb = (collar_h - arm_h) / 2;
    yn = -(rod_r + rod_clear_collar / 2 + nut_gap + n_t);
    difference() {
        union() {
            translate([-cb, cy0, 0]) cube([2 * cb, cy1 - cy0, collar_h]);
            arm_ring(arm_L, -cb, collar_h, cy1 - arm_t);
        }
        translate([0, 0, -eps]) linear_extrude(collar_h + 2 * eps)
            hull() { circle(d = rod_d + rod_clear_collar); translate([0, -(rod_d + rod_clear_collar) / 2 * sqrt(2)]) square(0.01, center = true); }
        // eased ends
        for (z = [0, collar_h]) translate([0, 0, z]) mirror([0, 0, z > 0 ? 1 : 0])
            translate([0, 0, -eps]) cylinder(d1 = rod_d + rod_clear_collar + 1.6, d2 = rod_d + rod_clear_collar, h = 0.8);
        // lock bolt (along -Y to the knob face) and nut slot (open at the collar's foot)
        translate([0, 0, zb]) rotate([90, 0, 0]) cylinder(d = b_d, h = -cy0 + eps);
        translate([-n_af / 2, yn, -eps]) cube([n_af, n_t, zb + n_af / 2 / cos(30) + eps]);
    }
}

// ------------------------------------------------------------------ peg cap
// A cap over the post, for spools that must turn as they unwind:
// stack-wound spools, and bobbins. Steel pegs stand out from it, tilted up
// so spools stay on. It stands on the base and grips the post's tip. Its
// origin is the post's foot, as it sits; it prints upright.
module peg_cap() {
    n  = 48;
    lf = post_h - post_tip_len;
    zs = [for (i = [0 : n]) i * lf / n];
    rt = post_top_d / 2;
    difference() {
        translate([0, 0, pc_z]) {
            cylinder(d = peg_cap_d, h = peg_cap_len - 1.5);
            translate([0, 0, peg_cap_len - 1.5]) cylinder(d1 = peg_cap_d, d2 = peg_cap_d - 3, h = 1.5);
        }
        // the bore: the post's profile plus clearance, and the grip band on its tip
        rotate_extrude($fn = 96)
            polygon(concat([[0, -eps], [post_r(0) + pc_cl, -eps]], [for (z = zs) [post_r(z) + pc_cl, z]],
                           [[rt + pc_cl, pc_g0 - 0.5], [rt + peg_cap_grip / 2, pc_g0],
                            [rt + peg_cap_grip / 2, pc_g1], [rt + pc_cl, pc_g1 + 0.5],
                            [rt + pc_cl, post_h + 1], [0, post_h + 1]]));
        // eased foot
        translate([0, 0, -eps]) cylinder(d1 = 2 * (post_r(0) + pc_cl) + 2, d2 = 2 * (post_r(0) + pc_cl), h = 1);
        // the pegs' sockets, pointed up as printed
        for (i = [0 : pegs - 1])
            rotate(pegs > 1 ? -peg_spread / 2 + i * peg_spread / (pegs - 1) : 0)
                translate([peg_cap_d / 2 - peg_socket, 0, pc_z + pc_pz]) rotate([0, 90 - peg_tilt, 0])
                    linear_extrude(peg_socket + 5) rotate(-90) tear_y((peg_d + peg_fit) / 2, 0.6);
    }
}
module peg_cap_print() translate([0, 0, -pc_z]) peg_cap();
// ghost spools on the pegs: a stack-wound spool, and two bobbins
module peg_spools() {
    for (i = [0 : pegs - 1])
        rotate(pegs > 1 ? -peg_spread / 2 + i * peg_spread / (pegs - 1) : 0)
            translate([0, 0, base_h]) translate([peg_cap_d / 2 - peg_socket, 0, pc_z + pc_pz]) rotate([0, 90 - peg_tilt, 0])
                color("OrangeRed", 0.45)
                    if (i % 2 == 0) translate([0, 0, peg_socket + 4]) cylinder(d = 36, h = 50);
                    else for (k = [0, 1]) translate([0, 0, peg_socket + 4 + k * 12]) cylinder(d = 21, h = 10);
}
// The pegs themselves, for the assembly views
module peg_rods() {
    for (i = [0 : pegs - 1])
        rotate(pegs > 1 ? -peg_spread / 2 + i * peg_spread / (pegs - 1) : 0)
            translate([peg_cap_d / 2 - peg_socket, 0, pc_z + pc_pz]) rotate([0, 90 - peg_tilt, 0])
                cylinder(d = peg_d, h = peg_socket + peg_len, $fn = 24);
}

// ------------------------------------------------------------------ small parts
// Knob for a hex bolt: the head presses into the hex pocket
module knob() {
    n = 10;
    difference() {
        union() {
            cylinder(d = knob_d - 3, h = knob_h);
            for (i = [0 : n - 1]) rotate(i * 360 / n) translate([knob_d / 2 - 1.5, 0, 0]) cylinder(d = 3, h = knob_h, $fn = 24);
        }
        translate([0, 0, knob_h - h_t]) cylinder(d = h_af / cos(30), h = h_t + eps, $fn = 6);
        translate([0, 0, -eps]) cylinder(d = b_d, h = knob_h);
        // a small chamfer at the bolt hole's mouth; the face stays flat on the bed
        translate([0, 0, -eps]) cylinder(d1 = b_d + 1.2, d2 = b_d, h = 0.6);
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
    // a large spool standing on the base: 80 mm across, 145 tall, 30 mm core
    color("OrangeRed", 0.35) translate([0, 0, base_h])
        difference() { cylinder(d = 80, h = 145); translate([0, 0, -1]) cylinder(d = 30, h = 147); }
}

// Printing orientation of the rod's guide: on its side, the ring flat on the bed
module guide_print() translate([0, 0, cy1]) rotate([-90, 0, 0]) guide();        // knob face up

module mast_parts() {
    if (printed) {
        zt = min(max(show_ring_z + arm_h / 2, inner_lo), inner_hi);       // the inner tube's top
        color("SteelBlue") translate([mast_x, mast_y, base_h - mast_socket]) tube_outer();
        color("DimGray") translate([mast_x + il_x, mast_y, outer_top - il_z]) rotate([0, 90, 0]) knob();
        color("LightSteelBlue") translate([mast_x, mast_y, zt - inner_len]) rotate(show_ring_a) tube_inner();
    } else {
        zc = min(max(show_ring_z + arm_h / 2 - collar_h, eye_lo + arm_h / 2 - collar_h), base_h - mast_socket + rod_len - 10 - collar_h);
        color("Silver") translate([mast_x, y_rod, base_h - mast_socket]) cylinder(d = rod_d, h = rod_len);
        color("LightSteelBlue") translate([mast_x, y_rod, base_h - mast_socket + rod_len - 10]) rod_cap();
        color("SteelBlue") translate([mast_x, y_rod, zc]) rotate(show_ring_a) guide();
    }
    if (lower_eye)
        translate([mast_x, mast_y, lc_z]) rotate(show_low_a) {
            color("SteelBlue") lower_eye_part();
            color("DimGray") translate([lc_x, 0, (low_col_h - low_tab_t) / 2]) rotate([0, 90, 0]) knob();
        }
}

module assembly(cut = false) {
    module maybe_cut() {
        if (cut) difference() { union() children(); translate([-500, -1000, -100]) cube([1000, 1000, 1000]); }
        else children();
    }
    maybe_cut() {
        color("SlateGray") base();
        color("DimGray") cap();
        color("LightSteelBlue") translate([0, 0, base_h]) post();
        if (show_pegs) translate([0, 0, base_h]) rotate(180) { color("SteelBlue") peg_cap(); color("Silver") peg_rods(); }   // pegs away from the mast
        mast_parts();
    }
    if (show_spool && !cut && !show_pegs) ghost_spool();
    if (show_pegs && !cut) rotate(180) peg_spools();
}

module layout() {
    // a column to the right of the base, clear of its boss
    a  = post_bot_d / 2;
    xk = max(R, mast_x + lock_out) + 12 + 2 * a + knob_d / 2 + 8;     // the knobs' column
    translate([0, 0, base_h]) rotate([180, 0, 0]) base();      // upside down (turned over, not mirrored, which would reverse its threads)
    translate([0, R + cap_r + cap_lip + 12, 0]) cap();
    translate([max(R, mast_x + lock_out) + 12 + a, 0, post_thread_len]) post();
    for (i = [0 : (lower_eye ? 2 : 1)]) translate([xk, (i - 1) * (knob_d + 6), 0]) knob();
    translate([xk + knob_d + 10 + peg_cap_d / 2, 0, 0]) peg_cap_print();
    if (lower_eye) translate([0, -R - 40, 0]) rotate(180) lower_eye_print();
    if (printed) {
        // in front of the base, lying along X
        translate([-R - 20, -R - 100, 0]) rotate(-90) tube_outer_print();
        translate([-R - 40 - to_r, -R - 120 - in_r, 0]) rotate(-90) tube_inner_print();
    } else {
        translate([-R - 20, 0, 0]) guide_print();
        translate([xk, 2 * (knob_d + 6), 0]) rod_cap();
    }
}

// ------------------------------------------------------------------ output
if (part == "assembly") assembly();
else if (part == "cutaway") assembly(true);
else if (part == "all") layout();
else if (part == "base") translate([0, 0, base_h]) rotate([180, 0, 0]) base();   // prints top-down (turned over: a mirror would reverse its threads)
else if (part == "cap") cap();
else if (part == "post") translate([0, 0, post_thread_len]) post();
else if (part == "tube_outer") tube_outer_print();
else if (part == "tube_inner") tube_inner_print();
else if (part == "guide") guide_print();
else if (part == "lower_eye") lower_eye_print();
else if (part == "peg_cap") peg_cap_print();
else if (part == "knob") knob();
else if (part == "rod_cap") rod_cap();
