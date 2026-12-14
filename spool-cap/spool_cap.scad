// SPDX-License-Identifier: MIT
// Spool Cap — a cap that slides onto a horizontal or tilted spool pin
// and keeps a spool, or a stack of bobbins, from walking off its end.
// Copyright (c) 2026 Robert Drzyzgula
// All dimensions in mm.
//
// A flat flange presses on the end of the spool; a collar on its outer
// face carries the bore. The bore runs right through, so the cap slides
// along the pin to wherever the spool ends and grips there, by friction.
// It grips with a slotted collar whose fingers spring onto the pin (the
// default), with small ribs inside the bore (for a short collar), or with
// a plain bore sized to the pin.
//
// The default, for the Thread Stand's 3/16" pegs, takes 12 mm of the pin.
// A shorter collar takes less, gripping with ribs; a longer one holds
// more firmly and squarer, where the pin is long enough to spare.
//
// Printing: flange down, collar up, as exported. The face that meets the
// spool is the face on the bed, so it comes out flat and smooth. No
// supports.
//
// Designed, and written, by Claude (Anthropic) at Robert Drzyzgula's
// direction. No libraries needed.

/* [Pin] */
// The pin's diameter (4.76 = 3/16", the Thread Stand's pegs)
pin_d = 4.76; // [2 : 0.01 : 12]
// How the cap grips the pin: a slotted collar whose fingers spring onto
// the pin (needs a collar of 8 mm or more), ribs inside the bore (for a
// shorter collar), or a plain bore
grip = "slots"; // [slots, ribs, plain]
// How tight. For ribs and slots: how far inside the pin's surface they
// reach, on the diameter. For a plain bore: its clearance on the pin,
// on the diameter (below 0 is a press fit). More grips harder
grip_fit = 0.2; // [-0.4 : 0.05 : 1]

/* [Cap] */
// Flange diameter: wider than the spool's core, or the bobbins
flange_d = 28; // [8 : 1 : 80]
// Flange thickness
flange_t = 2; // [0.8 : 0.2 : 6]
// The collar's length, beyond the flange (0: no collar, just the flange)
collar_len = 10; // [0 : 0.5 : 40]
// The collar's wall, round the bore (slotted fingers need 3 or so)
collar_wall = 3; // [1.2 : 0.2 : 6]

/* [Grip details] */
// Clearance of the bore round the pin, between the ribs, on the diameter
bore_clear = 0.4; // [0 : 0.05 : 1]
// Number of ribs, or of slots
grip_n = 4; // [3 : 1 : 8]
// Width of each slot
slot_w = 1; // [0.6 : 0.1 : 2]
// Slotted collar: a thicker band round its root, which the slots stop at,
// so the fingers don't snap off at the flange: its height above the
// flange, and how much thicker it is than the collar (it tapers into the
// collar at 45° above that)
root_h = 3; // [0 : 0.5 : 8]
root_w = 1.5; // [0 : 0.5 : 4]
// Slotted collar: a cowl, a plain ring round it, standing up from the
// flange to the collar's tip, so you hold the cowl, not the fingers,
// when you pull the cap off (squeezing the fingers breaks them)
cowl = true;
// The cowl's wall
cowl_wall = 2; // [1.2 : 0.2 : 4]
// Its clearance round the fingers, at least (it stands against the root
// band, so root_w sets the clearance when it's larger)
cowl_gap = 1; // [0.5 : 0.25 : 3]

/* [Hidden] */
part = "cap";
$fn = 96;
eps = 0.01;

r_pin   = pin_d / 2;
r_bore  = r_pin + bore_clear / 2;              // the bore, between the ribs
r_grip  = r_pin - grip_fit / 2;                // the ribs' and fingers' inner reach
rib_r   = 0.6;                                 // each rib's rounded crest
collar_d = pin_d + bore_clear + 2 * collar_wall;
len_tot = flange_t + collar_len;               // the cap's length on the pin
ch      = 0.5;                                 // edge chamfers
lead    = 0.5;                                 // lead-in at each end of the bore
rh      = grip == "slots" ? root_h : 0;          // the root band, if any
rw      = grip == "slots" ? root_w : 0;
has_cowl = grip == "slots" && cowl && collar_len > 0;
cw_in   = collar_d / 2 + max(rw, cowl_gap);        // the cowl, inside and out
cw_out  = cw_in + cowl_wall;
cw_fil  = 1;
slot_r  = has_cowl ? cw_in - eps : collar_d;          // how far out the slots cut
fil     = collar_len > 0 ? min(1.5, collar_len / 2, (flange_d - collar_d) / 4) : 0;

od_hub  = has_cowl ? 2 * cw_out : collar_d + 2 * rw;
assert(flange_d >= od_hub + 4, str("flange_d must be at least ", od_hub + 4, " mm, 4 more than the ", has_cowl ? "cowl" : "collar"));
assert(grip != "slots" || collar_len >= rh + 5, str("slots need a collar of at least ", rh + 5, " mm (root_h + 5): use ribs for a short collar"));
if (grip == "slots" && collar_wall < 2.5)
    echo("WARNING: slotted fingers this thin break easily: a collar_wall of 3 is tested");
assert(grip == "plain" || grip_fit > 0, "for ribs or slots, grip_fit must be above 0");

echo(str("Spool cap: ", flange_d, " mm flange, ", collar_d, " mm collar",
         has_cowl ? str(", ", 2 * cw_out, " mm cowl") : "", "; it takes ",
         len_tot, " mm of a ", pin_d, " mm pin"));

// the bore's cross-section
module bore2d() {
    if (grip == "plain")
        circle(r = r_pin + grip_fit / 2);
    else if (grip == "ribs")
        difference() {
            circle(r = r_bore);
            for (i = [0 : grip_n - 1])
                rotate(i * 360 / grip_n + 180 / grip_n)
                    translate([r_grip + rib_r, 0]) circle(r = rib_r, $fn = 24);
        }
    else
        circle(r = r_bore);
}

module spool_cap() {
    difference() {
        union() {
            // the flange, its edges chamfered
            rotate_extrude() polygon([
                [0, 0], [flange_d / 2 - ch, 0], [flange_d / 2, ch],
                [flange_d / 2, flange_t - ch], [flange_d / 2 - ch, flange_t], [0, flange_t]]);
            // the collar, filleted into the flange, its end chamfered; a
            // slotted collar has a thicker band round its root, tapering
            // into the collar at 45°
            if (collar_len > 0)
                rotate_extrude() polygon(concat(
                    [[0, flange_t - eps], [collar_d / 2 + rw + fil, flange_t - eps], [collar_d / 2 + rw, flange_t + fil]],
                    rw > 0 ? concat(rh > fil ? [[collar_d / 2 + rw, flange_t + rh]] : [],
                                    [[collar_d / 2, flange_t + max(rh, fil) + rw]]) : [],
                    [[collar_d / 2, len_tot - ch], [collar_d / 2 - ch, len_tot], [0, len_tot]]));
            // the cowl round a slotted collar, filleted into the flange
            if (has_cowl)
                rotate_extrude() polygon([
                    [cw_in - eps, flange_t - eps], [cw_out + cw_fil, flange_t - eps], [cw_out, flange_t + cw_fil],
                    [cw_out, len_tot - ch], [cw_out - ch, len_tot], [cw_in + ch, len_tot], [cw_in, len_tot - ch]]);
        }
        // the bore, right through
        translate([0, 0, -eps]) linear_extrude(len_tot + 2 * eps) bore2d();
        // lead-ins at both ends
        translate([0, 0, -eps]) cylinder(r1 = r_bore + lead, r2 = r_bore - eps, h = lead + eps);
        translate([0, 0, len_tot - lead]) cylinder(r1 = r_bore - eps, r2 = r_bore + lead, h = lead + eps);
        // slotted collar: the fingers, with a bead at their tips. The
        // slots stop at the root band, with rounded ends, so the fingers
        // have no sharp corner at their roots to crack from
        if (grip == "slots")
            for (i = [0 : grip_n - 1])
                rotate(i * 360 / grip_n) hull() {
                    translate([0, 0, flange_t + max(rh, 1) + slot_w / 2]) rotate([0, 90, 0])
                        cylinder(d = slot_w, h = slot_r, $fn = 16);
                    translate([0, -slot_w / 2, len_tot]) cube([slot_r, slot_w, 1]);
                }
    }
    // the beads at the fingers' tips, which do the gripping
    if (grip == "slots")
        intersection() {
            translate([0, 0, len_tot - 3]) difference() {
                cylinder(r = r_bore + eps, h = 2);
                translate([0, 0, -eps]) cylinder(r1 = r_bore, r2 = r_grip, h = 1 + eps);
                translate([0, 0, 1]) cylinder(r1 = r_grip, r2 = r_bore, h = 1 + eps);
                cylinder(r = r_grip, h = 2);
            }
            // only on the fingers, not in the slots
            difference() {
                cylinder(r = collar_d, h = len_tot);
                for (i = [0 : grip_n - 1])
                    rotate(i * 360 / grip_n) translate([0, -slot_w / 2, 0]) cube([collar_d, slot_w, len_tot + 1]);
            }
        }
}

if (part == "cap") spool_cap();
