# Thread Stand — User's Guide

Version 1.0 (untested)

The Thread Stand was made at the request of Bob Drzyzgula. The design, the
OpenSCAD model and this guide were written by Claude (Anthropic) at his
direction.

## Contents

1. [What it is](#1-what-it-is)
2. [How it works](#2-how-it-works)
3. [Printing](#3-printing)
4. [Assembly](#4-assembly)
5. [Using it](#5-using-it)
6. [The console report](#6-the-console-report)
7. [Settings reference](#7-settings-reference)
8. [Troubleshooting](#8-troubleshooting)
9. [Version history](#9-version-history)
10. [Credits and license](#10-credits-and-license)

## 1. What it is

A stand that holds a spool or cone of thread beside a sewing machine or
serger, and leads the thread up through a guide above it. It takes anything
from an ordinary stack-wound spool to a 16 oz cone.

- The **base** is hollow and filled with ballast through a threaded
  **cap** underneath.
- The **post** screws into the base. A spool drops onto it and wedges.
- The **adapter** is a sleeve over the post's lower part, for large cores.
- The **guide** is an arm with a rounded eye, on a collar that slides on a
  bought steel rod and locks with a **knob**.
- A **rod cap** covers the rod's cut end.

At the default settings the base is 140 mm across (146 mm including the
rod's boss) and 40 mm tall. Spools up to 110 mm across stand clear of the
rod, and the eye can be set from about 70 to 390 mm above the table.

## 2. How it works

![Cutaway](../images/render_cutaway.png)

### Why the spool doesn't turn

Thread drawn off the top of a spool, over its end, unwinds without the
spool turning. This is how cones are made to feed, and how sergers and
industrial machines feed from them. A spool that's free to spin would
overrun and tangle when the machine stops. So the post is made to grip:
it narrows upward in a smooth concave curve, and a spool drops until its
core wedges.

### The post

The post is 100 mm tall. Its top 50 mm (about 2") is a straight 5 mm tip.
Below that it widens to 20 mm at its foot, slowly at first and faster near
the bottom (`post_flare` sets the curve; 1 would be a straight cone). Any
core from 5 to 20 mm finds a place where it fits. A stack-wound spool,
with a 6–9 mm hole, sits on the tip, and a cone with a 15 mm core sits
near the foot.

The tip is printed plastic, 5 mm across. For extra strength, `post_pin_d`
leaves a hole down its middle for a steel pin, such as a cut nail or a
3/32" rod.

### The adapter

Cores from 20 to 40 mm, like the 30 mm core of a 2500 yd spool of bonded
thread, go on the adapter. It's a sleeve that drops over the post and sits
on the base. It's 70 mm tall, curving from 40 mm across at its foot to
20 mm at its top. Its bore follows the post's curve, with 0.4 mm of
clearance all round.

### The base and its ballast

![The parts](../images/render_parts.png)

The base is a shell with a 3 mm wall and a 4 mm top. Six ribs run from the
post's socket to the wall, both to stiffen it and to stop the ballast from
surging when the stand is bumped. The ballast chamber narrows at 45° toward
the filling hole underneath, so the whole base prints upside down without
supports. The hole takes a 90 mm cap on a two-start thread. The cap seats
flush in a counterbore, and has a coin slot.

At the default size the chamber holds about 250 cm³. That's about 0.4 kg
of dry sand, or about 1.2 kg of steel shot or BBs. Use something dry and
inert: sand, steel shot or BBs. Rice and beans attract insects, and lead
shot is a hazard to handle.

### The rod and the guide

The rod stands in a 30 mm socket in a boss on the base's edge. It's held
by an M5 bolt in a hand knob, which runs through a nut trapped in the boss
and presses on the rod.

The guide's collar slides on the rod and locks the same way. Its arm
reaches back over the post, so the eye sits directly above the spool. The
arm is printed at one end of the collar. The collar can go on the rod
either way up, but with the arm at its top, the eye can be set higher.

The eye is a printed hole with a 3.5 mm throat. Each face flares out in a
smooth arc that turns into a 45° bevel, so it prints either way up and the
thread never runs over a sharp edge. A 1.2 mm slot, cut at an angle from
the side of the eye's pad, lets you slip the thread in without threading
the end through.

A printed eye will wear, slowly, with heavy use. Polyester thread pulled
fast over plastic can cut a groove in time. If it does, the guide is a
small part to reprint.

## 3. Printing

PETG is recommended throughout: it's tougher than PLA if the stand takes a
tumble.

| Part | Orientation | Notes |
|---|---|---|
| Base | Upside down, as exported | No supports. 4 walls and 25% or more infill, for strength in a fall. The nut slot opens underneath. |
| Cap | Rim down, as exported | No supports. |
| Post | Upright, thread down, as exported | No supports. Use 5 or more walls so the 5 mm tip is solid plastic. Print slowly near the tip, or print two at once, so each layer has time to cool. |
| Adapter | Upright, as exported | No supports. |
| Guide | Arm down, as exported | No supports. |
| Knob (×2) | Pocket up, as exported | No supports. |
| Rod cap | Open end down, as exported | No supports. |

The base is the largest part: 146 × 140 × 40 mm at the default size.

## 4. Assembly

1. **Knobs.** Press an M5 hex bolt's head into each knob's hexagonal
   pocket. A vise helps. If one is loose, a drop of superglue will fix it.
2. **Nuts.** Push an M5 nut into the slot in the base's boss (from
   underneath) and into the slot in the guide's collar (from its top end),
   until each nut lines up with its bolt hole.
3. **Ballast.** Turn the base over. Pour the ballast in through the filling
   hole, using a funnel. Fill to just below the threads, and screw in the
   cap with a coin.
4. **Feet.** If you're using them, stick felt or rubber feet in the four
   recesses.
5. **Post.** Screw the post into the base, hand-tight.
6. **Rod.** Cut the rod to length. File the cut end smooth, and round its
   edge. Push the rod into the base's socket, and tighten its knob.
7. **Guide.** Slide the collar onto the rod, arm up, and tighten its knob
   with the eye over the post.
8. **Rod cap.** Press the rod cap onto the top of the rod.

## 5. Using it

- **Spools and cones with cores of 5 to 20 mm** go straight onto the post,
  and settle where they fit.
- **Cores of 20 to 40 mm**: drop the adapter over the post first. To take
  the adapter off, lift it straight up.
- **The guide.** Set the eye well above the top of the spool: at least
  the spool's height above it, more for a tall cone. Thread unwinding off
  the top balloons out in a loop as it goes. If the eye is too low, the
  loop catches on the spool's rim and the thread snatches. Bring the thread
  up through the eye, either by threading the end through or by slipping it
  in through the slot, then on to the machine's first thread guide.
- **Position.** Stand the stand behind or beside the machine, with the
  eye roughly in line with the machine's first guide, so the thread runs
  clear.

## 6. The console report

Rendering prints a short report:

- the base's size, and the largest spool that stands clear of the rod;
- the ballast volume, and its mass in dry sand and in steel shot;
- the post's and the adapter's core ranges;
- the range of eye heights, for the rod length set;
- the bolt length the knobs need;
- warnings: a flare flatter than 45°, a thin adapter top, or a base too
  big for a 256 mm bed.

## 7. Settings reference

### Output

| Setting | Default | Meaning |
|---|---|---|
| `part` | assembly | *assembly* and *cutaway* are previews; *all* lays out every part; the rest are single parts for printing. |
| `show_guide_z` | 230 | In the assembly views, how high the collar's foot sits above the table |
| `show_spool`, `show_adapter` | true | Show a ghost spool and the adapter in the assembly views |

### Spools

| Setting | Default | Meaning |
|---|---|---|
| `max_spool_d` | 110 | Largest spool or cone, across its foot, that stands clear of the rod. Sets how far the rod stands from the post. |
| `spool_rod_clear` | 6 | Clearance between that spool and the rod |

### Post

| Setting | Default | Meaning |
|---|---|---|
| `post_h` | 100 | Height above the base |
| `post_bot_d` | 20 | Diameter at the foot |
| `post_top_d` | 5 | Diameter of the straight tip |
| `post_tip_len` | 50 | Length of the straight tip |
| `post_flare` | 2 | Shape of the taper: 1 is a straight cone; 2 and up, a concave flare |
| `post_pin_d` | 0 | Hole for a steel pin down the middle (0 for none) |

### Adapter

| Setting | Default | Meaning |
|---|---|---|
| `adapter_h` | 70 | Height |
| `adapter_bot_d`, `adapter_top_d` | 40, 20 | Diameters at foot and top: the range of cores it takes |
| `adapter_flare` | 2 | Shape of its taper |
| `adapter_clear` | 0.4 | Radial clearance over the post |

### Base

| Setting | Default | Meaning |
|---|---|---|
| `base_d`, `base_h` | 140, 40 | Diameter and height |
| `base_wall`, `base_top` | 3, 4 | Wall and top thickness |
| `ribs`, `rib_t` | 6, 2.4 | Ribs inside the chamber |
| `base_chamfer` | 2 | Chamfer on the outer edges |
| `foot_d`, `foot_depth` | 10, 1.5 | Recesses for stick-on feet (0 for none) |

### Ballast cap

| Setting | Default | Meaning |
|---|---|---|
| `cap_d`, `cap_len`, `cap_pitch` | 90, 8, 3 | Thread diameter (the filling hole), length and pitch; two starts |
| `cap_lip`, `cap_lip_t` | 2, 1.6 | The rim that seats flush in a counterbore |
| `cap_slot_w` | 3 | Coin slot width (0 for none) |

### Post thread

| Setting | Default | Meaning |
|---|---|---|
| `post_thread_d`, `post_thread_len`, `post_thread_pitch` | 14, 12, 2.5 | The post's threaded stub |
| `thread_slop` | 0.15 | Thread clearance, for the cap and the post (BOSL2 `$slop`) |

### Rod and guide

| Setting | Default | Meaning |
|---|---|---|
| `rod_d`, `rod_len` | 6.35, 400 | Rod diameter (1/4") and length |
| `rod_clear_base`, `rod_clear_collar` | 0.2, 0.4 | Clearance in the base's socket (snug) and in the collar (sliding) |
| `rod_socket` | 30 | Depth of the socket in the base |
| `collar_h`, `collar_d` | 30, 26 | The collar |
| `arm_w`, `arm_t` | 12, 8 | The arm's width and thickness (also the eye's) |
| `eye_pad_d`, `eye_d` | 20, 3.5 | The pad round the eye, and the eye's throat |
| `eye_slot`, `eye_slot_w` | true, 1.2 | The side slot for slipping the thread in |

### Hardware

| Setting | Default | Meaning |
|---|---|---|
| `bolt_d` | 5.4 | Bolt clearance hole |
| `nut_af`, `nut_t` | 8.3, 4.4 | Nut slot: across the flats, and thickness, with clearance |
| `head_af`, `head_t` | 8.2, 3.5 | Bolt head pocket in the knob |
| `knob_d`, `knob_h` | 26, 12 | The knob |

## 8. Troubleshooting

- **The cap or post is too tight, or too loose.** Adjust `thread_slop`:
  up for tight, down for loose. Reprint the cap or the post: changing the
  slop changes the internal threads in the base too, so a test print of the
  cap alone is cheaper than reprinting the base.
- **The collar won't slide, or wobbles.** Adjust `rod_clear_collar`. Rod
  sold as 1/4" is often a little under size.
- **The rod is loose in the base.** Tighten the knob. If it's still loose,
  lower `rod_clear_base`.
- **A spool turns on the post.** Its core is a loose fit at every height,
  which can happen with a parallel-sided core near 20 mm. Use the adapter.
  Or wrap a turn of masking tape round the post where the spool sits.
- **The thread snatches.** Raise the eye.
- **The stand tips.** Add more ballast, or a denser one, or make the base
  larger (`base_d`).

## 9. Version history

- **1.0** (untested): base with a ballast chamber and threaded cap, post,
  adapter, guide on a steel rod, knobs and rod cap.

## 10. Credits and license

Made at the request of Bob Drzyzgula, who set out what it should do: hold
everything from a spool to a 16 oz cone, keep the spool from turning on a
filleted post, take large cores on an adapter, and carry ballast behind a
threaded cover. He chose the steel rod and the printed eye. The design, the
OpenSCAD model and this guide were written by Claude (Anthropic) at his
direction.

Released under the [MIT License](../LICENSE).
