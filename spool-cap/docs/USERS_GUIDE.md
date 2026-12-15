# Spool Cap — User's Guide

Version 1.3

The Spool Cap was made at the request of Bob Drzyzgula. The design, the
OpenSCAD model and this guide were written by Claude (Anthropic) at his
direction.

## Contents

1. [What it is](#1-what-it-is)
2. [How it grips](#2-how-it-grips)
3. [Sizing it](#3-sizing-it)
4. [Printing](#4-printing)
5. [Using it](#5-using-it)
6. [Settings reference](#6-settings-reference)
7. [Troubleshooting](#7-troubleshooting)
8. [Version history](#8-version-history)
9. [Credits and license](#9-credits-and-license)

## 1. What it is

A spool that turns on a horizontal or tilted pin, as a stack-wound spool
must when its thread comes off the side, tends to walk toward the end of
the pin as it turns, and a stack of bobbins does the same. A spool cap
stops it: a disc slid onto the pin against the end of the spool.

This one has two parts in one print:

- **The flange**, a flat disc that presses on the end of the spool. Its
  spool face is the face that prints on the bed, so it's flat and smooth,
  and both its edges are chamfered so they don't catch the thread.
- **The collar**, a sleeve on the flange's outer face, filleted into it.
  It lengthens the bore, so the cap sits square on the pin and grips it
  over more length. By default it's split into sprung fingers that grip
  the pin, and a **cowl**, a plain ring standing up from the flange,
  surrounds it, so you hold the cowl rather than the fingers.

The bore runs right through both, with a lead-in at each end. So the cap
slides along the pin to wherever the spool ends, whatever the spool's
length, and grips there.

![A section through the cap](../images/render_cutaway.png)

## 2. How it grips

The cap holds its place on the pin by friction alone. `grip` chooses how:

- **slots** (the default). The collar is split by slots (four by
  default) into fingers, each with a bead inside its tip that reaches
  `grip_fit` inside the pin's surface. The fingers spring outward over
  the pin, so the cap slides on and off easily and holds firmly. The
  fingers need length to flex and wall to be strong: a collar of at least
  `root_h` + 5 mm (the model stops with a message if it's shorter) and a
  wall of about 3 mm. With a 2 mm wall the fingers broke at once, and the
  model warns below 2.5 mm.

  A finger bends most at its root, so that's where it breaks. The slots
  stop at a thicker band round the collar's root, `root_h` (3 mm) high
  and `root_w` (1.5 mm) thicker than the collar, which tapers into the
  collar at 45°; and each slot ends in a rounded bottom, not a sharp
  corner for a crack to start from. The fingers flex above the band.

  What breaks them in practice, though, isn't pushing the cap on: it's
  pinching the fingers to pull the cap off, which bends them across their
  layer lines.

  ![An early slotted cap, before the cowl, holding a spool](../images/photo_no_cowl.jpg)

  So a cowl surrounds them (`cowl`): a ring 2 mm thick
  (`cowl_wall`) standing up from the flange as high as the fingers, with
  1.5 mm of clearance round them. It joins the root band, so the fingers
  are free above it. Pull the cap off by the cowl, which, being a whole
  ring, doesn't mind being squeezed.
- **ribs**. The bore is 0.4 mm larger than the pin, with
  small rounded ribs along it (four by default), which reach `grip_fit`
  inside the pin's surface. The ribs press on the pin and give a little;
  the rest of the bore stays clear. This grips however short the collar
  is, so it's the choice for a thin cap with a short collar, where the
  pin can't spare 12 mm. On 3/16" brass it printed too tight at the
  default `grip_fit` of 0.2 and worked at 0.05; start there, and tune it
  for your printer and filament.
- **plain**. A round bore, `grip_fit` larger than the pin (or smaller, for
  a press fit, with a negative `grip_fit`). Simple, but it depends more
  on how exactly your printer makes holes: a few hundredths of a
  millimeter decides between loose and stuck.

![A thin cap with a short, ribbed collar](../images/render_ribs.png)

`grip_fit` is the setting to tune. Holes and small features print a
little differently on every printer and filament, and pins vary too: rod
sold as 3/16" may be a few hundredths over or under, and an old rod that
has been sanded or polished clean will be smaller still. So measure your
own pin with calipers and set `pin_d` to what you measure, not its
nominal size; then print one cap, try it, and adjust: raise `grip_fit` if it slides too freely, lower it if it's
hard to push on. Steps of 0.05 mm make a difference.

## 3. Sizing it

- **`pin_d`**: the pin's diameter. Measure it with calipers. The default,
  4.76 mm, is 3/16", the Thread Stand's pegs.
- **`flange_d`**: wider than whatever it holds back. For a stack-wound
  spool, wider than its core, and better still close to the spool's
  flange, so the thread can't slip past the cap. For bobbins, about as
  wide as the bobbins. The default 28 mm suits both on the Thread Stand.
- **`flange_t`**: the flange's thickness. 2 mm is stiff at the default
  size; make it thicker for a much larger flange, or as thin as 1.2 to
  1.6 mm for a ribbed cap where every millimeter of pin counts.
- **`collar_len`**: how far the collar stands beyond the flange. The cap
  takes `flange_t + collar_len` of the pin, which the console reports.
  The default takes 12 mm. A short collar saves pin (use ribs below
  8 mm); a long one holds more firmly and keeps the cap square. 0 leaves
  just the flange, gripping through its own thickness with ribs.
- **`collar_wall`**: the collar's wall round the bore. Keep it at 3 mm
  or so for slotted fingers; a ribbed collar can be thinner.

## 4. Printing

- Print it flange down, collar up, as exported. No supports.
- PETG or PLA. PETG is tougher and its ribs or fingers spring back better.
- The bore is small, so print it slowly enough for the walls round it to
  come out clean; a minimum layer time of 8 to 10 s, or several caps on
  the plate at once, helps the collar's top layers.
- Print the collar solid: sparse infill inside thin fingers weakens
  them. Use enough walls to fill the collar's wall (about seven for 3 mm
  at 0.45 mm line width), or 100% infill.

## 5. Using it

Load the spool or bobbins on the pin, then slide the cap on, flange
first, until the flange meets the end of the spool. Leave the spool free
to turn: the cap only needs to stop it from walking off, not press on it.
To change the spool, pull the cap off by its cowl (or, on a ribbed cap,
its collar). Don't pinch a slotted collar's fingers.

On the Thread Stand's peg cap, pegs cut 70 mm long (60 mm out of the
cap) hold any stack-wound spool and the default cap with room to spare.

## 6. Settings reference

All dimensions are in millimeters.

| Setting | Default | What it does |
|---|---|---|
| `pin_d` | 4.76 | The pin's diameter (4.76 = 3/16") |
| `grip` | slots | How it grips: `slots`, `ribs` or `plain` |
| `grip_fit` | 0.2 | Ribs and slots: how far inside the pin's surface they reach, on the diameter. Plain: the bore's clearance on the pin, on the diameter (below 0 is a press fit) |
| `flange_d` | 28 | The flange's diameter |
| `flange_t` | 2 | The flange's thickness |
| `collar_len` | 10 | The collar's length beyond the flange (0: no collar) |
| `collar_wall` | 3 | The collar's wall round the bore |
| `bore_clear` | 0.4 | Clearance of the bore round the pin, between the ribs, on the diameter (ribs and slots) |
| `grip_n` | 4 | The number of ribs, or of slots |
| `slot_w` | 1 | The width of each slot |
| `root_h` | 3 | Slotted collar: the height of the thicker band round its root, where the slots stop |
| `root_w` | 1.5 | Slotted collar: how much thicker that band is than the collar |
| `cowl` | true | Slotted collar: a ring round it, to hold instead of the fingers |
| `cowl_wall` | 2 | The cowl's wall |
| `cowl_gap` | 1 | The cowl's least clearance round the fingers (it stands against the root band, so `root_w` sets the clearance when it's larger) |

## 7. Troubleshooting

- **It slides along the pin, or falls off a tilted pin.** Raise
  `grip_fit` by 0.05 to 0.1 mm.
- **It's hard to push on, or splits.** Lower `grip_fit`. With ribs, also
  check the bore's lead-in isn't closed up by a blob or string.
- **A finger breaks.** Hold the cap by its cowl, not the fingers. Print
  the collar solid, thicken `collar_wall`, or raise `root_h` or `root_w`.
- **It won't sit square on the pin.** Lengthen the collar, if the pin
  allows.
- **The thread catches between the cap and the spool.** Make the flange
  wider, closer to the spool's own flange.

## 8. Version history

- **1.3**: a cowl round the slotted collar (`cowl`, `cowl_wall`,
  `cowl_gap`). The fingers broke when pinched to pull the cap off, across
  their layer lines, not when the cap was pushed on; the cowl gives you
  something else to hold. Printed: it goes on and comes off snugly on
  3/16" brass, and wobbling it on the rod doesn't come near breaking it.
  A short ribbed cap worked at a `grip_fit` of 0.05.
- **1.2**: the slotted collar has a thicker band round its root, which
  the slots stop at (`root_h`, `root_w`), and the slots have rounded
  ends, because a 3 mm finger still snapped off at its root when bent.
  The fingers are shorter and stiffer for it, so the cap may grip harder:
  lower `grip_fit` if it does.
- **1.1**: the default is now the slotted collar, which printed and
  works well on 3/16" brass rod: a 10 mm collar with a 3 mm wall, and a
  2 mm flange. Slotted fingers with a 2 mm wall broke, so the model warns
  below 2.5 mm. The ribbed bore printed too tight at `grip_fit` 0.2.
- **1.0**: first version.

## 9. Credits and license

Made at the request of Bob Drzyzgula, who set out what it should do:
retain stack-wound spools and bobbins on the Thread Stand's pegs, with a
thin flange and a short collar, and be configurable for the pin, the
flange and the collar's length. The design, the OpenSCAD model and this
guide were written by Claude (Anthropic) at his direction.

Released under the [MIT License](../LICENSE).
