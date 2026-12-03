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
// closed ring, standing upright at the end of an arm over the post. The arm
// is on a mast of two printed sections that slide along a dovetail (the
// default), or on a collar that slides on a bought steel rod. Each locks
// with a hand knob. On the printed mast the arm swivels on top of the upper
// pole, held down by a spring under a third knob (or, as an option, is part
// of the upper pole).
//
// Parts: base, cap, post, knob (two); and pole_lower, pole_upper,
// swivel_arm and a third knob, or guide and rod_cap for the rod.
// Bought: two M5 x 20 hex bolts and two M5 hex nuts, ballast; for the
// swivel an M5 x 45 hex bolt, an M5 nylon-insert lock nut and a compression
// spring; and for the rod mast a 1/4" (or 6 mm) steel rod.
//
// Designed, and written, by Claude (Anthropic) at Robert Drzyzgula's
// direction. Requires BOSL2 (for the threads).

include <BOSL2/std.scad>
include <BOSL2/threading.scad>

/* [Output] */
// What to render: one part, all parts laid out, or the assembled stand
part = "assembly"; // [assembly, cutaway, all, base, cap, post, pole_lower, pole_upper, swivel_arm, lower_eye, peg_cap, guide, knob, rod_cap]
// Height of the upper pole's foot (printed mast) or the guide's collar (rod) in the assembly views
show_guide_z = 150; // [36 : 5 : 420]
// Show a ghost spool in the assembly views
show_spool = true;
// Show the peg cap on the post in the assembly views, with spools on its pegs, instead of a spool on the post
show_pegs = false;
// Swivel arm's angle in the assembly views (0 = the ring over the post)
show_swivel = 0; // [-180 : 5 : 180]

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
// The mast that carries the thread guide: two printed poles sliding on a dovetail, or a bought steel rod
mast = "printed"; // [printed, rod]
// Depth of the mast's socket in the base
mast_socket = 30; // [10 : 1 : 55]

/* [Printed mast] */
// Length of each pole
pole_len = 250; // [120 : 1 : 255]
// Least overlap of the two poles (the lower pole is marked there)
pole_min_overlap = 60; // [30 : 1 : 150]
// Pole size: along the arm (X)
pole_d = 20; // [12 : 0.5 : 30]
// Pole size: across the arm (Y); the two poles side by side are twice this
pole_t = 14; // [10 : 0.5 : 25]
// Dovetail: width at its root
dove_w = 8; // [4 : 0.5 : 14]
// Dovetail: depth
dove_dt = 4; // [2 : 0.25 : 7]
// Dovetail: flank angle from the pole's face (60 prints well)
dove_ang = 60; // [45 : 1 : 75]
// Dovetail: clearance at each flank
dove_clear = 0.25; // [0.05 : 0.05 : 0.6]
// Clearance of the lower pole in the base's socket
pole_clear = 0.3; // [0.1 : 0.05 : 0.8]

/* [Swivel arm] */
// Printed mast: the arm and ring are a separate part that swivels on top of the upper pole, held by a bolt and a spring
swivel = true;
// Height of the swivel's hub
hub_h = 16; // [12 : 0.5 : 30]
// Compression spring on the bolt: outside diameter (its inside must clear an M5 bolt)
spring_d = 8; // [6 : 0.5 : 12]
// Its length as set (squeezed between the knob and the hub)
spring_work = 10; // [5 : 0.5 : 20]
// Nylon-insert lock nut (M5) in the pole's top: thickness, plus clearance
lock_nut_t = 5.4; // [4 : 0.1 : 8]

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
eye_d = 10; // [4 : 0.5 : 20]
// Width of the ring round it
ring_w = 4; // [2.5 : 0.25 : 8]
// Gusset under the arm, where it meets the mast
gusset = 15; // [0 : 1 : 30]
// Line the eyes (the ring and the lower eye) with a bought part: none, a #00 brass grommet, or a ceramic eyelet
eye_liner = "none"; // [none, grommet, ceramic]

/* [Lower eye] */
// A second, horizontal eye on a drop under the arm, between the spool and the ring
lower_eye = true;
// From the ring's center down to the lower eye's
drop = 45; // [25 : 1 : 120]
// The lower eye's inside diameter, unlined (narrower than the ring, to keep the thread from twisting)
low_eye_d = 5; // [3 : 0.25 : 10]
// Thickness of the tab that carries it
low_tab_t = 5; // [3 : 0.5 : 10]
// The drop's thickness along the arm (it holds an M5 nut)
drop_w = 12; // [11 : 0.5 : 18]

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
// How far the rods stand out (cut them to this)
peg_len = 75; // [30 : 1 : 150]
// The cap: outside diameter, and how far down the post it reaches
peg_cap_d = 30; // [20 : 1 : 50]
peg_cap_len = 75; // [40 : 1 : 100]

/* [Eye liners] */
// Grommet (#00, 3/16" ID): hole for its barrel
grommet_hole = 5.8; // [4.5 : 0.1 : 7.5]
// The plastic it's set through (a #00 takes up to 1.6 mm)
grommet_web = 1.5; // [0.8 : 0.1 : 1.6]
// Counterbore on the washer side, for the washer and the setting tool
grommet_cb_d = 13; // [10 : 0.5 : 18]
// Ceramic eyelet: shank diameter (default: Eldon B-051-AW, 4.8 mm bore)
cer_shank_d = 9.5; // [3 : 0.1 : 16]
// Its flange's diameter
cer_flange_d = 12.7; // [4 : 0.1 : 20]
// Its flange's thickness (overall length less shank length)
cer_flange_t = 1.5; // [0.5 : 0.1 : 5]
// Diametral clearance for the shank (0 or less for a press fit; or glue it)
cer_fit = 0.1; // [-0.2 : 0.05 : 0.5]

/* [Hardware] */
// Bolt (M5): clearance hole diameter
bolt_d = 5.4; // [3 : 0.1 : 8]
// Nut across the flats (M5 = 8), plus clearance
nut_af = 8.3; // [5 : 0.1 : 13]
// Plastic between the base's lock nut and the outside of the mast's boss
// (the nut's slot runs the base's full height behind it)
boss_wall = 6; // [3 : 0.5 : 12]
// Nut thickness, plus clearance
nut_t = 4.4; // [2 : 0.1 : 8]
// Bolt head across the flats (M5 hex = 8), plus clearance
head_af = 8.2; // [5 : 0.1 : 13]
// Bolt head height
head_t = 3.5; // [2 : 0.1 : 6]
// Knob diameter
knob_d = 26; // [14 : 0.5 : 40]
// Knob height
knob_h = 10; // [6 : 0.5 : 20]

/* [Hidden] */
$fn = 96;
eps = 0.01;

// ------------------------------------------------------------------ derived
printed = mast == "printed";
rod_r   = rod_d / 2;
mh      = printed ? pole_d / 2 : rod_r;                      // the mast's half-size along X
mast_x  = max_spool_d / 2 + spool_rod_clear + mh;           // mast axis from the post's
nut_gap = 1.2;                                              // from the mast's face to the nut
lock_out = mh + nut_gap + nut_t + boss_wall;                // mast axis to the boss's outer face
// Printed mast, across (Y): the ring centered on the post, flush with the
// upper pole's outer face; the lower pole beside it
sw      = printed && swivel;
sp_d    = min(pole_d, pole_t) - 2;                          // spigot on the pole's top, the swivel's pivot
sp_h    = 2;
hub_x   = max(pole_d, sp_d + 6);                            // hub: along the arm
hh      = max(pole_t, sp_d + 6) / 2;                        // hub: half its width across
sw_wall = 4;                                                // pole's top over the lock nut
head_h  = sw_wall + lock_nut_t + 13;                         // solid top of the upper pole, above its groove
spr_pk  = 2.5;                                              // spring's pocket in the hub's top
yu1     = arm_t / 2;
yu0     = yu1 - pole_t;
yl0     = yu0 - pole_t;
// the swivel's pivot is the upper pole's center; its arm lies flush with the
// hub's bed face, so the ring is a little off the post's center line
// (2 mm at the defaults), and the poles and base are as with the fixed arm
yc_sw   = (yu0 + yu1) / 2;
// Rod: the collar block round the rod, and the rod placed so the ring is centered
cb      = rod_r + 5;                                        // collar half-width (X)
cy0     = -(rod_r + rod_clear_collar / 2 + nut_gap + nut_t + 2.5);   // knob face
cy1     = rod_r + rod_clear_collar / 2 + 3;                 // bed face, with the arm
y_rod   = -(cy1 - arm_t / 2);
mast_y  = printed ? (yu0 + yl0) / 2 : y_rod;                // the socket's center
boss_r  = rod_r + rod_clear_base / 2 + nut_gap + nut_t + boss_wall;
// a liner's outside: what the plastic round it has to clear
liner_od = eye_liner == "grommet" ? grommet_cb_d : eye_liner == "ceramic" ? max(cer_shank_d + cer_fit, cer_flange_d + 0.3) : 0;
ring_or = max(eye_d / 2 + ring_w, liner_od / 2 + 2);
low_r   = max(low_eye_d / 2 + 3, liner_od / 2 + 2);             // the lower eye's tab, round the eye
drop_x  = ring_or + 2 + drop_w / 2;                         // the drop, inboard of the ring
drop_y  = max(arm_t + 3.4, nut_af + 3.2);                  // the drop's thickness across
drop_ch = 3;                                                // the channel in its top that the arm sits in
drop_nz = 6;                                                // its nut, this far below its top
R       = base_d / 2;
r_in    = R - base_wall;
cap_r   = cap_d / 2;
cap_dep = 0.3 * cap_pitch;                                  // thread depth (45° flanks)
pt_dep  = 0.3 * post_thread_pitch;
// The post's foot overhangs its thread as it prints. A 45° collar under the
// foot, from the thread out to pc_r, carries part of that, and sits in a
// 45° countersink at the socket's mouth (pc_r + 0.3 across its top); a
// groove round the countersink, to pr_r, takes any droop from the rest,
// and the foot seats outside it.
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
// The peg cap's bore is the post's profile with 0.3 mm clearance, taken from
// high enough up the post that the cap comes to rest with its foot at pc_z
// (it slides down until its foot meets the flare)
pc_top  = 4;                                                // its roof over the post's tip
pc_z    = post_h + pc_top - peg_cap_len;                    // its foot, on the post
pc_cl   = 0.3;
pc_z0   = let(lf = post_h - post_tip_len,
              q = (post_r(pc_z) - pc_cl - post_top_d / 2) / ((post_bot_d - post_top_d) / 2))
          q <= 0 ? lf : lf * (1 - pow(q, 1 / post_flare));
pc_pz   = peg_cap_len - pc_top - peg_d - 3;                 // the pegs' height on the cap

// ballast volume (cm^3), roughly: cylinder and funnel, less the column, boss and ribs
v_cyl   = PI * r_in * r_in * max(0, z_cham - cone_top);
v_cone  = PI * (cone_top - z_cone) / 3 * (r_in * r_in + r_in * cap_r + cap_r * cap_r);
v_out   = PI * col_r * col_r * (z_cham - z_cone) + PI * boss_r * boss_r * (z_cham - z_cone) * 0.5
        + ribs * rib_t * (r_in - col_r) * (z_cham - z_cone) * 0.85;
v_ball  = (v_cyl + v_cone - v_out) / 1000;

lower_top = base_h - mast_socket + pole_len;
upper_lo  = base_h;                                         // upper pole resting on the base
upper_hi  = lower_top - pole_min_overlap;
eye_up  = sw ? hub_h : 0;                                   // the swivel's hub raises the ring
eye_lo  = printed ? upper_lo + pole_len + eye_up - arm_h / 2 : base_h + collar_h - arm_h / 2;
eye_hi  = printed ? upper_hi + pole_len + eye_up - arm_h / 2 : base_h - mast_socket + rod_len - 10 - arm_h / 2;
// swivel bolt: through the knob, the spring, the hub and the pole's top, through the lock nut and 1.5 mm out
sw_bolt = knob_h - head_t + spring_work - spr_pk + hub_h + sw_wall + lock_nut_t + 1.5;
sw_stock = [for (l = [20 : 5 : 80]) if (l >= sw_bolt) l][0];   // next stock length
// drop bolt: through its knob and the arm, into the drop's nut and 1.5 mm out
dr_bolt = knob_h - head_t + arm_h + drop_nz + nut_t + 1.5;
dr_stock = [for (l = [20 : 5 : 80]) if (l >= dr_bolt) l][0];
// bolt length: through the knob below its head, then to the mast (each lock)
bolt_path = max(lock_out - mh,
                printed ? pole_t - dove_dt + 0.3 : -cy0 - rod_r - rod_clear_collar / 2);
bolt_len_base = bolt_path + knob_h - head_t;
lock_stock = [for (l = [16 : 2 : 30]) if (l >= bolt_len_base + 1.5 && (l <= 20 || l % 5 == 0)) l][0];   // stock: 16, 18, 20, 25, 30

// ------------------------------------------------------------------ checks
assert(mast_x + lock_out > R - 1, "the mast's boss must reach the base's edge; raise max_spool_d or lower base_d");
assert(!printed || pole_t >= dove_dt + nut_t + 5, "pole_t is too thin for the dovetail and the lock nut");
assert(!printed || dove_w + 2 * dove_dt / tan(dove_ang) + 2 * dove_clear <= pole_d - 5, "the dovetail is too wide for pole_d: keep 2.5 mm of wall each side");
assert(!printed || pole_min_overlap > 25, "pole_min_overlap must cover the lock bolt");
assert(!sw || head_h <= mast_socket, "the swivel's solid pole top is longer than mast_socket; raise mast_socket");
assert(!sw || hub_h >= arm_h + 1, "hub_h must exceed arm_h");
assert(!sw || spring_d + 1 <= 2 * hh - 3, "the spring is too wide for the hub");
assert(!sw || pole_t >= nut_af + 4, "pole_t is too thin for the swivel's lock nut");
assert(eye_liner != "grommet" || low_tab_t >= grommet_web, "low_tab_t must be at least grommet_web");
assert(peg_cap_d / 2 - peg_socket > post_top_d / 2 + pc_cl + 1.2, "peg_socket is too deep for peg_cap_d");
assert(peg_cap_len > peg_d + pc_top + 10, "peg_cap_len is too short for its pegs");
assert(pc_z < post_h - post_tip_len - 10, "the peg cap must reach at least 10 mm down the post's flare: raise peg_cap_len");
assert(eye_liner != "grommet" || grommet_cb_d > grommet_hole + 3, "grommet_cb_d must clear the grommet");
assert(!lower_eye || drop - arm_h / 2 > low_tab_t / 2 + drop_nz + nut_af, "drop is too short for its nut");
assert(!lower_eye || drop > ring_or + low_tab_t / 2 + 2, "drop must take the lower eye below the ring");
assert(!lower_eye || drop_w >= nut_af / cos(30) + 2.4, "drop_w is too narrow for the drop's nut");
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
echo(str("Post: ", post_h, " mm, ", post_bot_d, " mm at the foot to ", post_top_d, " mm; cores ",
         post_top_d, "-", post_bot_d, " mm"));
if (printed)
    echo(str("Ring: its center about ", round(eye_lo), " to ", round(eye_hi), " mm above the table, on two ",
             pole_len, " mm poles overlapping at least ", pole_min_overlap, " mm"));
else
    echo(str("Ring: its center about ", round(eye_lo), " to ", round(eye_hi), " mm above the table, on a ",
             rod_d, " mm rod ", rod_len, " mm long"));
echo(str("Hardware: two M5 x ", lock_stock, " hex bolts (at least ", ceil(bolt_len_base + 1.5), " mm), two M5 hex nuts"));
if (lower_eye)
    echo(str("Lower eye: ", drop, " mm under the ring, so about ", round(eye_lo - drop), " to ", round(eye_hi - drop),
             " mm above the table; it clears a spool or cone up to ",
             floor((printed ? eye_lo : eye_hi) - drop - low_tab_t / 2 - 3 - base_h),
             " mm tall standing on the base, with the ", printed ? "ring at its lowest" : "guide at its highest"));
if (lower_eye)
    echo(str("Lower eye: one M5 x ", dr_stock, " hex bolt (at least ", ceil(dr_bolt), " mm) and an M5 hex nut, and a knob"));
echo(str("Peg cap: ", pegs, " pegs of ", peg_d, " mm steel rod (3/16\" at the default), each cut ",
         peg_len + peg_socket, " mm long; they stand ", round(base_h + pc_z + pc_pz), " mm above the table"));
if (eye_liner == "grommet")
    echo(str("Eye liners: two #00 brass grommets with washers (3/16\" ID), set through ", grommet_web, " mm"));
if (eye_liner == "ceramic")
    echo(str("Eye liners: two ceramic eyelets, ", cer_shank_d, " mm shank, ", cer_flange_d, " mm flange"));
if (sw)
    echo(str("Swivel: one M5 x ", sw_stock, " hex bolt (at least ", ceil(sw_bolt),
             " mm), an M5 nylon-insert lock nut, and a compression spring about ",
             spring_d, " mm across (at least 5.5 mm inside) that squeezes to ", spring_work, " mm"));
if (flare_slope((post_bot_d - post_top_d) / 2, post_h - post_tip_len, post_flare) > 1)
    echo("WARNING: the post's flare is flatter than 45 degrees at its foot");
if (R + mast_x + lock_out > 250) echo("WARNING: the base may not fit a 256 mm bed");
echo("====================");

// ------------------------------------------------------------------ base
// 2D: the boss that holds the mast. For the printed mast it also carries
// the upper pole, which rests on it at its lowest.
module boss2d(inset = 0) {
    if (printed)
        offset(r = 6 - inset) offset(delta = -6)
            translate([mast_x - mh - 5, yl0 - 5]) square([mh + 5 + lock_out, yu1 + 3 - yl0 + 5]);
    else translate([mast_x, y_rod]) circle(r = boss_r - inset);
}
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
        // its mouth: a 45° countersink for the post's collar, and the relief groove
        translate([0, 0, base_h - (pc_r + 0.3 - (post_thread_d / 2 - pt_dep))])
            cylinder(r1 = post_thread_d / 2 - pt_dep, r2 = pc_r + 0.3 + eps, h = pc_r + 0.3 - (post_thread_d / 2 - pt_dep) + eps);
        if (post_seat_relief > 0)
            translate([0, 0, base_h - post_seat_relief]) cylinder(r = pr_r, h = post_seat_relief + eps);
        // the mast's socket, with an eased mouth
        translate([mast_x, mast_y, base_h - mast_socket]) {
            if (printed) {
                sx = pole_d + pole_clear; sy = pole_t + pole_clear;
                translate([-sx / 2, -sy / 2, 0]) cube([sx, sy, mast_socket + eps]);
                translate([0, 0, mast_socket - 0.8])
                    hull() {
                        translate([-sx / 2, -sy / 2, 0]) cube([sx, sy, eps]);
                        translate([-sx / 2 - 0.8, -sy / 2 - 0.8, 0.8]) cube([sx + 1.6, sy + 1.6, eps]);
                    }
            } else {
                cylinder(d = rod_d + rod_clear_base, h = mast_socket + eps);
                translate([0, 0, mast_socket - 0.8]) cylinder(d1 = rod_d + rod_clear_base, d2 = rod_d + rod_clear_base + 1.6, h = 0.8 + eps);
            }
        }
        // its locking bolt: from the outside, through a nut, onto the mast
        translate([0, mast_y, 0]) bolt_lock(mast_x, base_h - mast_socket / 2, +1, false, 0);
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
    gap = mh + nut_gap;
    translate([x0, 0, z]) rotate(dir > 0 ? 0 : -90) {
        // bolt hole, pointed (teardrop) both ways so it prints either way up
        rotate([0, 90, 0]) linear_extrude(lock_out + 20) teardrop2d(bolt_d / 2);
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
module arm_ring(L, xf, zt, y0, g = gusset) {
    zr = zt - arm_h / 2;
    difference() {
        translate([0, y0 + arm_t, 0]) rotate([90, 0, 0]) linear_extrude(arm_t)
            union() {
                translate([-L, zt - arm_h]) square([L + xf + 1, arm_h]);
                translate([-L, zr]) circle(r = ring_or);
                if (g > 0)
                    polygon([[xf + 1, zt - arm_h + eps], [xf - g, zt - arm_h + eps], [xf + 1, zt - arm_h - g - 1]]);
            }
        translate([-L, y0 + arm_t / 2, zr]) rotate([90, 0, 0]) eye_bore(arm_t, eye_d);
        // the lower eye's bolt (pointed up, -Y, as the arm prints)
        if (lower_eye)
            translate([-L + drop_x, y0 + arm_t / 2, zt - arm_h - eps]) linear_extrude(arm_h + 2 * eps) tear_y(bolt_d / 2);
    }
}

// An eye's bore through a plate from z = -t/2 to t/2, lined or not. The
// liner goes in from +z (its counterbore), which is up as the plate prints:
// a grommet's flange against the -z face, its washer in the counterbore; a
// ceramic eyelet's flange in the counterbore, its shank through the plate.
module eye_bore(t, d) {
    if (eye_liner == "grommet") {
        translate([0, 0, -t / 2 - eps]) cylinder(d = grommet_hole, h = t + 2 * eps);
        translate([0, 0, -t / 2 + grommet_web]) cylinder(d = grommet_cb_d, h = t - grommet_web + eps);
    } else if (eye_liner == "ceramic") {
        translate([0, 0, -t / 2 - eps]) cylinder(d = cer_shank_d + cer_fit, h = t + 2 * eps);
        translate([0, 0, t / 2 - cer_flange_t]) cylinder(d = cer_flange_d + 0.3, h = cer_flange_t + eps);
    } else eye_hole(t, d);
}

// The lower eye: a drop that hangs from the arm, near the ring, and a tab at
// its foot carrying a horizontal eye right under the ring's. The eye's
// center is the origin. The arm sits in a channel across the drop's top,
// which keeps it from turning, held by an M5 bolt down through the arm into
// a nut in the drop. It prints standing on the tab, so the eye comes out
// round.
module drop_eye() {
    ht = drop - arm_h / 2;                      // eye center to the arm's underside
    t  = low_tab_t;
    x0 = drop_x - drop_w / 2;
    difference() {
        union() {
            // tab
            translate([0, 0, -t / 2]) linear_extrude(t)
                hull() { circle(r = low_r); translate([x0, -drop_y / 2]) square([drop_w, drop_y]); }
            // drop, with a fillet at its foot on the eye's side
            translate([x0, -drop_y / 2, -t / 2]) cube([drop_w, drop_y, ht + drop_ch + t / 2]);
            translate([x0, drop_y / 2, t / 2 - eps]) rotate([90, 0, 0])
                linear_extrude(drop_y) polygon([[0, 0], [-4, 0], [0, 4]]);
        }
        eye_bore(t, low_eye_d);
        // the channel for the arm
        translate([x0 - eps, -(arm_t + 0.4) / 2, ht]) cube([drop_w + 2 * eps, arm_t + 0.4, drop_ch + eps]);
        // bolt, and its nut's slot (open to +X, away from the eye)
        translate([drop_x, 0, ht - drop_nz - 8]) cylinder(d = bolt_d, h = drop_nz + 8 + eps, $fn = 32);
        translate([drop_x - nut_af / 2 / cos(30), -nut_af / 2, ht - drop_nz - nut_t]) cube([drop_w, nut_af, nut_t]);
    }
}
module drop_print() translate([0, 0, low_tab_t / 2]) drop_eye();
// Where the drop goes on an arm made by arm_ring(L, .., zt, y0)
module arm_drop(L, zt, y0) translate([-L, y0 + arm_t / 2, zt - arm_h / 2 - drop]) drop_eye();

// The dovetail's section in X-Y: root width w at y = 0, widening to depth h
module dovetail2d(w, h) {
    e = h / tan(dove_ang);
    polygon([[-w / 2, 0], [w / 2, 0], [w / 2 + e, h], [-w / 2 - e, h]]);
}

// Lower pole: stands in the base's socket; a dovetail tongue on its +Y face
// from the base up; a line round it where the upper pole's foot may rise to
module pole_lower() {
    th = dove_dt - 0.3;                         // tongue height, clear of the groove's floor
    difference() {
        union() {
            translate([-pole_d / 2, yl0, 0]) cube([pole_d, pole_t, pole_len]);
            // tongue, its top end chamfered for a lead-in
            intersection() {
                translate([0, yu0 - eps, mast_socket]) linear_extrude(pole_len - mast_socket) dovetail2d(dove_w, th + eps);
                translate([0, 0, mast_socket]) hull() {
                    translate([-pole_d, yu0 - 1, 0]) cube([2 * pole_d, th + 2, pole_len - mast_socket - th - 1]);
                    translate([-pole_d, yu0 - 1, 0]) cube([2 * pole_d, 1, pole_len - mast_socket]);
                }
            }
        }
        // the limit line, 0.6 deep, round the three plain faces
        zl = pole_len - pole_min_overlap;
        translate([-pole_d / 2 - eps, yl0 - eps, zl - 0.5]) cube([0.6 + eps, pole_t + 2 * eps, 1]);
        translate([pole_d / 2 - 0.6, yl0 - eps, zl - 0.5]) cube([0.6 + eps, pole_t + 2 * eps, 1]);
        translate([-pole_d / 2 - eps, yl0 - eps, zl - 0.5]) cube([pole_d + 2 * eps, 0.6 + eps, 1]);
    }
}

// Upper pole: a dovetail groove up its -Y face, closed at the top; the arm
// and ring at its top (or, with the swivel, a spigot and a lock nut for the
// swivel arm); a lock bolt near its foot, through a nut, onto the lower
// pole's tongue
module pole_upper() {
    yc = (yu0 + yu1) / 2;
    zn = pole_len - sw_wall - lock_nut_t;       // swivel: the lock nut's foot
    w0 = dove_w + 2 * dove_clear;
    zb = 15;                                    // lock bolt, above the foot
    yn = yu0 + dove_dt + 1.5;                   // nut, between the groove and the outer face
    difference() {
        union() {
            translate([-pole_d / 2, yu0, 0]) cube([pole_d, pole_t, pole_len]);
            if (sw)
                translate([0, yc, pole_len - eps]) {
                    cylinder(d = sp_d, h = sp_h - 0.5 + eps);
                    translate([0, 0, sp_h - 0.5]) cylinder(d1 = sp_d, d2 = sp_d - 1, h = 0.5);
                }
            else arm_ring(mast_x, -pole_d / 2, pole_len, yu1 - arm_t);
        }
        translate([0, yu0 - eps, -eps]) linear_extrude(pole_len - (sw ? head_h : 5) + eps) dovetail2d(w0, dove_dt + eps);
        if (sw) {
            // swivel bolt, pointed up as printed, and the lock nut's slot (open to +X)
            translate([0, yc, zn - 12]) linear_extrude(pole_len + sp_h - zn + 12 + eps) tear_y(bolt_d / 2);
            translate([-nut_af / 2 / cos(30), yc - nut_af / 2, zn]) cube([pole_d, nut_af, lock_nut_t]);
        }
        // a lead-in at the groove's mouth
        translate([0, yu0 - eps, -eps]) hull() {
            linear_extrude(eps) dovetail2d(w0 + 1.6, dove_dt + eps);
            translate([0, 0, 0.8]) linear_extrude(eps) dovetail2d(w0, dove_dt + eps);
        }
        // lock bolt and nut slot (open to +X)
        translate([0, yu0 + dove_dt - eps, zb]) rotate([-90, 0, 0]) cylinder(d = bolt_d, h = pole_t);
        translate([-nut_af / 2 / cos(30), yn, zb - nut_af / 2]) cube([pole_d, nut_t, nut_af]);
    }
}

// A hole's section, pointed toward -Y (up, as the swivel parts print), the
// point cut off flat at `cap` past the circle
module tear_y(r, cap = 1.5) {
    intersection() {
        hull() { circle(r = r); translate([0, -r * sqrt(2)]) square(0.01, center = true); }
        translate([-r - 1, -r - cap]) square([2 * r + 2, 2 * r + cap + 1]);
    }
}

// Swivel arm: a hub that turns on the upper pole's spigot, with the arm and
// ring. The pivot is at the origin, the hub's foot at z = 0. A bolt comes
// down through the knob, a spring, the hub and the pole's top into a lock
// nut; the spring holds the hub down on the pole, so it stays where it is
// put and turns when pushed.
module swivel_arm() {
    c = 3;                                      // chamfer on the hub's corners
    x = hub_x / 2;
    difference() {
        union() {
            linear_extrude(hub_h)
                polygon([[-x + c, -hh], [x - c, -hh], [x, -hh + c], [x, hh - c],
                         [x - c, hh], [-x + c, hh], [-x, hh - c], [-x, -hh + c]]);
            arm_ring(mast_x, -x + c, hub_h, hh - arm_t, max(0, min(gusset, hub_h - arm_h - 1)));
        }
        // the spigot's seat, the bolt's clearance and the spring's pocket,
        // each pointed up as printed
        translate([0, 0, -eps]) linear_extrude(sp_h + 0.4 + eps) tear_y(sp_d / 2 + 0.3);
        translate([0, 0, -eps]) linear_extrude(hub_h + 2 * eps) tear_y(bolt_d / 2 + 0.2);
        translate([0, 0, hub_h - spr_pk]) linear_extrude(spr_pk + eps) tear_y(spring_d / 2 + 0.5);
    }
}

// Rod guide: a block that slides on the rod, its bore a teardrop pointing
// up as printed; the arm and ring at its top; a lock bolt through a nut
module guide() {
    zb = (collar_h - arm_h) / 2;
    yn = -(rod_r + rod_clear_collar / 2 + nut_gap + nut_t);
    difference() {
        union() {
            translate([-cb, cy0, 0]) cube([2 * cb, cy1 - cy0, collar_h]);
            arm_ring(mast_x, -cb, collar_h, cy1 - arm_t);
        }
        translate([0, 0, -eps]) linear_extrude(collar_h + 2 * eps)
            hull() { circle(d = rod_d + rod_clear_collar); translate([0, -(rod_d + rod_clear_collar) / 2 * sqrt(2)]) square(0.01, center = true); }
        // eased ends
        for (z = [0, collar_h]) translate([0, 0, z]) mirror([0, 0, z > 0 ? 1 : 0])
            translate([0, 0, -eps]) cylinder(d1 = rod_d + rod_clear_collar + 1.6, d2 = rod_d + rod_clear_collar, h = 0.8);
        // lock bolt (along -Y to the knob face) and nut slot (open at the collar's foot)
        translate([0, 0, zb]) rotate([90, 0, 0]) cylinder(d = bolt_d, h = -cy0 + eps);
        translate([-nut_af / 2, yn, -eps]) cube([nut_af, nut_t, zb + nut_af / 2 / cos(30) + eps]);
    }
}

// ------------------------------------------------------------------ peg cap
// A cap over the post's upper part, for spools that must turn as they
// unwind: stack-wound spools, and bobbins. Steel pegs stand out from it,
// tilted up so spools stay on. Its origin is the post's foot, as it sits;
// it prints upright.
module peg_cap() {
    n  = 48;
    zs = [for (i = [0 : n]) i * (peg_cap_len - pc_top) / n];
    difference() {
        translate([0, 0, pc_z]) {
            cylinder(d = peg_cap_d, h = peg_cap_len - 1.5);
            translate([0, 0, peg_cap_len - 1.5]) cylinder(d1 = peg_cap_d, d2 = peg_cap_d - 3, h = 1.5);
        }
        // the bore: the post's profile, from pc_z0 up, plus clearance
        translate([0, 0, pc_z]) rotate_extrude($fn = 64)
            polygon(concat([[0, -eps]], [for (z = zs) [post_r(z + pc_z0) + pc_cl, z]],
                           [[post_top_d / 2 + pc_cl, peg_cap_len - pc_top + 1], [0, peg_cap_len - pc_top + 1]]));
        // eased foot
        translate([0, 0, pc_z - eps]) cylinder(d1 = 2 * (post_r(pc_z0) + pc_cl) + 2, d2 = 2 * (post_r(pc_z0) + pc_cl), h = 1);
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
    // a large spool standing on the base: 80 mm across, 145 tall, 30 mm core
    color("OrangeRed", 0.35) translate([0, 0, base_h])
        difference() { cylinder(d = 80, h = 145); translate([0, 0, -1]) cylinder(d = 30, h = 147); }
}

// Printing orientations: the poles and the guide lie on their sides, the
// ring flat on the bed
module pole_lower_print() translate([0, 0, -yl0]) rotate([90, 0, 0]) pole_lower();   // tongue up
module pole_upper_print() translate([0, 0, yu1]) rotate([-90, 0, 0]) pole_upper();   // groove up
module guide_print()      translate([0, 0, cy1]) rotate([-90, 0, 0]) guide();        // knob face up
module swivel_print()     translate([0, 0, hh]) rotate([-90, 0, 0]) swivel_arm();    // ring flat on the bed

module mast_parts() {
    if (printed) {
        zu = min(max(show_guide_z, upper_lo), upper_hi);
        color("SteelBlue") translate([mast_x, 0, base_h - mast_socket]) pole_lower();
        color("LightSteelBlue") translate([mast_x, 0, zu]) pole_upper();
        if (!sw && lower_eye) translate([mast_x, 0, zu]) {
            color("SteelBlue") arm_drop(mast_x, pole_len, yu1 - arm_t);
            color("DimGray") translate([-mast_x + drop_x, yu1 - arm_t / 2, pole_len]) knob();
        }
        if (sw) {
            zt = zu + pole_len;
            color("SteelBlue") translate([mast_x, yc_sw, zt]) rotate(show_swivel) {
                swivel_arm();
                if (lower_eye) {
                    color("SteelBlue") arm_drop(mast_x, hub_h, hh - arm_t);
                    color("DimGray") translate([-mast_x + drop_x, hh - arm_t / 2, hub_h]) knob();
                }
            }
            color("DimGray") translate([mast_x, yc_sw, zt + hub_h - spr_pk + spring_work]) knob();
            color("Silver") translate([mast_x, yc_sw, zt + hub_h - spr_pk])
                difference() { cylinder(d = spring_d, h = spring_work); translate([0, 0, -1]) cylinder(d = spring_d - 1.6, h = spring_work + 2); }
        }
    } else {
        zc = min(max(show_guide_z, base_h), base_h - mast_socket + rod_len - 10 - collar_h);
        color("Silver") translate([mast_x, y_rod, base_h - mast_socket]) cylinder(d = rod_d, h = rod_len);
        color("LightSteelBlue") translate([mast_x, y_rod, base_h - mast_socket + rod_len - 10]) rod_cap();
        color("SteelBlue") translate([mast_x, y_rod, zc]) guide();
        if (lower_eye) translate([mast_x, y_rod, zc]) {
            color("SteelBlue") arm_drop(mast_x, collar_h, cy1 - arm_t);
            color("DimGray") translate([-mast_x + drop_x, cy1 - arm_t / 2, collar_h]) knob();
        }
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
    translate([xk, -knob_d / 2 - 4, 0]) knob();
    translate([xk, knob_d / 2 + 4, 0]) knob();
    if (printed) {
        // in front of the base, however short the poles
        yp = -max(pole_len / 2, R + 20);
        translate([-R - 20, yp, 0]) rotate(90) pole_lower_print();
        translate([-R - 60, yp, 0]) rotate(90) pole_upper_print();
        if (sw) {
            translate([xk - 30, -R - 30, 0]) swivel_print();
            translate([xk, -3 * knob_d / 2 - 12, 0]) knob();
        }
    }
    if (lower_eye) {
        translate([xk, 3 * knob_d / 2 + 12 + (printed ? 0 : knob_d + 8), 0]) knob();
        translate([xk + knob_d + 4, -knob_d - 10, 0]) rotate(90) drop_print();
    }
    translate([xk + knob_d + 4 + peg_cap_d / 2, knob_d / 2 + 4 + peg_cap_d / 2, 0]) peg_cap_print();
    if (!printed) {
        translate([-R - 20, 0, 0]) guide_print();
        translate([xk, 3 * knob_d / 2 + 12, 0]) rod_cap();
    }
}

// ------------------------------------------------------------------ output
if (part == "assembly") assembly();
else if (part == "cutaway") assembly(true);
else if (part == "all") layout();
else if (part == "base") translate([0, 0, base_h]) rotate([180, 0, 0]) base();   // prints top-down (turned over: a mirror would reverse its threads)
else if (part == "cap") cap();
else if (part == "post") translate([0, 0, post_thread_len]) post();
else if (part == "pole_lower") pole_lower_print();
else if (part == "pole_upper") pole_upper_print();
else if (part == "guide") guide_print();
else if (part == "swivel_arm") swivel_print();
else if (part == "lower_eye") drop_print();
else if (part == "peg_cap") peg_cap_print();
else if (part == "knob") knob();
else if (part == "rod_cap") rod_cap();
