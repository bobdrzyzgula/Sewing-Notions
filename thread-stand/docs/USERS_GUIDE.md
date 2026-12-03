# Thread Stand — User's Guide

Version 1.5 (partly tested: see the README)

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
serger, and leads the thread up through a ring above it. It takes anything
from an ordinary stack-wound spool to a 16 oz cone.

- The **base** is hollow and filled with ballast through a threaded
  **cap** underneath.
- The **post** screws into the base. A spool drops onto it and wedges.
- The **mast** stands in a socket at the base's edge and carries an arm
  with the **ring** at its end, over the post. There are two kinds, chosen
  with `mast`:
  - **printed** (the default): a **lower pole** and an **upper pole** that
    slide along each other on a dovetail. The arm and ring are a separate
    **swivel arm** that turns on top of the upper pole (or, with `swivel`
    off, part of the upper pole).
  - **rod**: a bought steel rod. The arm and ring are on a **guide**, a
    collar that slides on the rod, and a **rod cap** covers the rod's cut
    end.
- The **lower eye** hangs on a drop under the arm, a horizontal eye
  between the spool and the ring.
- The **peg cap** goes over the post in place of a spool, with steel pegs
  for spools and bobbins that must turn as they unwind.
- **Knobs** on M5 bolts lock the mast in the base, and the upper pole or
  the guide at its height. Another holds the swivel arm down, and another
  the lower eye.

At the default settings the base is 140 mm across and 40 mm tall, 163 mm
long including the printed mast's boss (149 with the rod's). Spools up to
110 mm across stand clear of the mast.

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

### Large cones

Cones with cores wider than the post's foot stand on the base's flat top,
the post inside the core keeping them from shifting. They're steady there:
a flat seat matters more for a large cone than a snug fit on the post, and
an uneven platform is what makes a large cone sit badly on many commercial
stands. Versions up to 1.3 had an adapter, a sleeve over the post for
cores of 20 to 40 mm, but in use large cones rocked on it and sat better
without it, so it was removed.

### The base and its ballast

The base is a shell with a 3 mm wall and a 4 mm top. Six ribs run from the
post's socket to the wall, both to stiffen it and to stop the ballast from
surging when the stand is bumped. The ballast chamber narrows at 45° toward
the filling hole underneath, so the whole base prints upside down without
supports. The hole takes a 90 mm cap on a two-start thread. The cap seats
flush in a counterbore, and has a coin slot. OPEN and CLOSE arrows are
engraved on its face, the right way round for its thread (`cap_hand`);
they read from outside, with the stand on its back.

At the default size the chamber holds about 250 cm³. That's about 0.4 kg
of dry sand, or about 1.2 kg of steel shot or BBs. Use something dry and
inert: sand, steel shot or BBs. Rice and beans attract insects, and lead
shot is a hazard to handle.

The mast stands in a 30 mm socket in a boss at the base's edge. It's held
by an M5 bolt in a hand knob, which runs through a nut trapped in the boss
and presses on the mast.

### The printed mast

![The printed parts](../images/render_parts.png)

The two poles are 250 mm long, 20 mm along the arm and 14 mm across it, and
stand side by side. The lower pole stands in the base. A dovetail tongue
runs up its face from the base's top to its own top. The upper pole has a
matching groove, closed at its top end. It slides along the tongue, down
until it rests on the base, and up until the two overlap by only 60 mm. A
line round the lower pole marks that limit: keep the upper pole's foot
below it.

A knob near the upper pole's foot drives an M5 bolt through a trapped nut
onto the face of the tongue. That pulls the dovetail's flanks tight and
locks the pole. The bolt is always within the overlap.

The ring's center can then be set anywhere from about 300 mm (upper pole
resting on the base) to 460 mm (at the limit line) above the table, with
the swivel arm; 16 mm lower with the fixed arm. With
shorter poles (`pole_len`) the whole range moves down.

The poles print lying on their sides, the lower with its tongue up and the
upper with its groove up. Lying down, a pole is strong along its length,
which is the way a tumble loads it, and (with the fixed arm) the ring lies
flat on the bed.

### The swivel arm

With `swivel` on (the default, for the printed mast), the arm and ring are
a separate part with a hub that sits on the upper pole's top. A short
round spigot on the pole's top fits a seat under the hub, and is the
pivot. An M5 bolt comes down through a knob, a compression spring, the hub
and the pole's top into a nylon-insert lock nut trapped in the pole. The
spring holds the hub down on the pole, so the arm stays where it's put and
turns, all the way round, when pushed. Turning the knob sets how stiffly it
turns. The lock nut's grip on the bolt is much greater than the spring's
drag, so swinging the arm doesn't wind the knob in or out.

The arm turns about the mast, not about the ring. Turned from straight
over the post, the ring moves off the post's center: at 30° it's about
37 mm off. A little of that does no harm, but keep the ring near the post
for sewing, and use the swivel to aim the ring toward the machine by a few
degrees, or to swing the arm aside, or along the base for storage.

The swivel arm prints lying on its side, like the fixed arm, so its ring
lies flat on the bed and comes out round. Its holes are pointed upward, as
printed, so they need no support. Its ring is 2 mm off the post's center
line, so that the poles and base are the same as for the fixed arm.

The rod mast has no swivel: its guide already turns on the round rod when
its knob is loosened.

### The steel-rod mast

![The stand with a steel rod](../images/render_assembly_rod.png)

A rod can be cut to whatever height suits your machine. The guide is a
block that slides on the rod, with the arm and ring at its top, and a knob
that locks it through a trapped nut. It prints lying on its side, its bore
a teardrop pointed upward so the bore prints without support. The rod rides
on the round part of the teardrop.

On a 400 mm rod the ring's center sets from about 65 to 395 mm above the
table.

### The ring

The ring is a closed circle, 10 mm across inside, standing upright at the
end of the arm and centered over the post. Its axis runs across the arm.
The thread comes up from the spool, turns through the ring, and leaves
across the arm toward the machine. Pulled from below and from the side, it
rides at the bottom of the ring, which keeps it centered.

The ring's bore has a short straight throat; then on each face, an arc
that turns into a 45° flare. So it prints without supports, and the thread
never runs over a sharp edge. Because the guide parts print lying down, the
ring lies flat on the bed and comes out round.

A printed ring will wear, slowly, with heavy use. Polyester thread pulled
fast over plastic can cut a groove in time. If it does, reprint it, or
line it (see "Lined eyes" below).

### The lower eye

A second eye, horizontal and narrower (5 mm), sits between the spool and
the ring, 45 mm below the ring's center (`drop`). The thread comes up off
the spool, through the lower eye, and up to the ring. The lower eye keeps
the thread from twisting and ballooning on its way to the ring, which
matters most for fine work such as topstitching.

It's a separate part: a drop that hangs from the arm just inboard of the
ring, with a flat tab at its foot carrying the eye right under the ring.
The arm sits in a channel across the drop's top, which keeps it from
turning, and an M5 bolt with a knob comes down through the arm into a nut
in the drop. The same part fits the swivel arm, the fixed arm and the
rod's guide. It prints standing on its tab, so the eye comes out round.

A cone has to come off over the post, so anything above it has to move.
The lower eye moves with the arm: swing the swivel arm aside (or turn the
rod's guide on the rod) and lift the cone off. With the ring at its
lowest, the lower eye clears a cone up to 210 mm (8¼") tall standing on
the base; the console report gives the figure for your settings. With the
fixed arm, raise the upper pole instead.

### Lined eyes

`eye_liner` lines both eyes, the ring and the lower eye, with a bought
part, which wears far better than plastic:

- **grommet**: a #00 brass grommet, 3/16" bore, set with its washer as in
  canvas. Its rolled edges give the thread a smooth path. The eye is
  thinned to 1.5 mm where the grommet goes through (a #00 takes up to
  1.6 mm), with a counterbore on the top side, as printed, for the washer
  and the setting tool. The flange goes on the flat underside.
- **ceramic**: a ceramic eyelet of the kind textile machinery uses, made
  for exactly this. They come in many sizes, so the socket is set by the
  eyelet's dimensions (see "Eye liners" in the settings). The defaults fit
  an Eldon Specialties B-051-AW: 4.8 mm (3/16") bore, 9.5 mm shank,
  12.7 mm flange. The flange sits in a counterbore on the top side as
  printed. Press it in, or glue it.

The ring and the lower eye's tab grow to keep at least 2 mm of plastic
round a liner.

### The peg cap

Thread pulled off the top of a spool lets the spool sit still, which suits
cross-wound spools and cones. A stack-wound spool, or a bobbin, should
turn as it unwinds instead, as it does on a machine's spool pin: pulled
off the end, its thread twists, and can catch on the spool's notch.

The peg cap holds them. It drops over the post's upper part in place of a
spool and rests on the post's flare. Steel pegs stand out from it, 3/16"
(4.76 mm) like most machines' spool pins, tilted 10° up so spools stay
on. Each takes a spool, or a few bobbins (whose holes are a little over
6 mm), each free to turn. With several pegs you can feed several threads
at once, as for a multi-thread foot. The pegs spread over half a circle;
turn the cap so none points at the mast. The thread goes up from each
spool to the lower eye.

The pegs are cut from 3/16" steel rod and pressed into teardrop sockets;
printed pegs that thin would be weak, and the steel is smooth. Round and
smooth their cut ends.

## 3. Printing

PETG is recommended throughout: it's tougher than PLA if the stand takes a
tumble.

| Part | Orientation | Notes |
|---|---|---|
| Base | Upside down, as exported | No supports. 5 or 6 walls, and 25 to 40% gyroid or cubic infill, for strength in a fall. A base dropped onto concrete, warm from the printer, broke at the mast boss's outer corner, over the nut's slot, which runs the full height; version 1.5 doubles the wall there (`boss_wall`, 6 mm). The printed-mast base and the rod base differ only in their socket. |
| Cap | Rim down, as exported | No supports. |
| Post | Upright, thread down, as exported | No supports. A 45° collar under the foot carries most of its overhang beyond the thread; the base has a shallow groove under the rest, so a little droop there doesn't hold the post up. Use 5 or more walls so the 5 mm tip is solid plastic. Print slowly near the tip, or print two at once, so each layer has time to cool. |
| Lower pole | On its side, tongue up, as exported | No supports. 250 mm long: lay it along the bed's long axis, or diagonally. 4 walls. |
| Upper pole | On its side, groove up, as exported | No supports. 4 walls. With the fixed arm, the ring and arm lie flat on the bed. |
| Swivel arm | On its side, ring flat on the bed, as exported | No supports. 4 walls. |
| Guide (rod) | On its side, knob face up, as exported | No supports. |
| Lower eye | Standing on its tab, as exported | No supports. The eye comes out round. |
| Peg cap | Upright, as exported | No supports. The pegs' sockets are teardrops, pointed up. |
| Knob (one for each lock, the swivel and the lower eye) | Pocket up, as exported | No supports. |
| Rod cap (rod) | Open end down, as exported | No supports. |

Check that the poles slide before printing the base: print a short pair
(set `pole_len` to 80), and adjust `dove_clear` until the upper slides
freely and locks firmly. At 0.25 the first test pair slid loosely but
locked firmly; try 0.15 to 0.2 for a closer fit.

## 4. Assembly

1. **Knobs.** Press an M5 hex bolt's head into each knob's hexagonal
   pocket. A vise helps. If one is loose, a drop of superglue will fix it.
2. **Nuts.** Push an M5 nut into the slot in the base's boss, from
   underneath, until it lines up with its bolt hole. Push the other into
   the slot in the upper pole (from the side) or the guide (from the
   collar's foot). For the swivel arm, push the lock nut, nylon side
   down, into the slot just under the upper pole's top. For the lower eye,
   push a nut into the slot near the drop's top.
3. **Liners**, if you're using them. *Grommets:* put the grommet up
   through the eye from the flat side, the washer over it in the
   counterbore, and set it with a #00 setting tool, backing the flat side
   on the tool's anvil. Tap gently: it's plastic, not canvas. *Ceramic:*
   press the eyelet in from the counterbore side, flange down into it,
   with a drop of glue if it's loose.
4. **Ballast.** Turn the base over. Pour the ballast in through the filling
   hole, using a funnel. Fill to just below the threads, and screw in the
   cap with a coin.
5. **Feet.** If you're using them, stick felt or rubber feet in the four
   recesses.
6. **Post.** Screw the post into the base, hand-tight.
7. **Mast.**
   - **Printed:** push the lower pole into the base's socket, its tongue
     facing the empty part of the boss beside the socket (where the upper
     pole will stand), and tighten the base's knob. Slide the upper pole
     down over the tongue from the top. Thread its knob in. With the fixed
     arm, the ring goes over the post.
   - **Swivel arm:** set the hub on the upper pole's top, over the spigot.
     Put the spring over the third knob's bolt, pass the bolt down through
     the hub, and screw it into the lock nut until the spring is
     compressed to about 10 mm (it will turn stiffly once the bolt meets
     the nylon). Swing the ring over the post. If the arm turns too
     freely, or too stiffly, turn the knob in or out.
   - **Rod:** cut the rod to length. File the cut end smooth, and round its
     edge. Push it into the base's socket and tighten the base's knob.
     Slide the guide on, ring over the post, thread its knob in, and press
     the rod cap onto the top.
8. **Lower eye.** Set the drop's top channel up under the arm, near the
   ring, the eye's tab toward the ring. Pass its knob's bolt down through
   the arm into the drop's nut, and tighten.
9. **Peg cap**, if you're using it. Cut the pegs from 3/16" steel rod, at
   85 mm each (the console report gives the length for your settings).
   Round and smooth their ends. Press each into a socket, tapping it home.
10. **Height.** Set the ring's height and tighten the knob.

## 5. Using it

- **Spools and cones with cores of 5 to 20 mm** go straight onto the post,
  and settle where they fit.
- **Larger cones** stand on the base, over the post.
- **The ring's height.** Set it well above the top of the spool: at least
  the spool's height above it, more for a tall cone. Thread unwinding off
  the top balloons out in a loop as it goes. If the ring is too low, the
  loop catches on the spool's rim and the thread snatches. On the printed
  mast, keep the upper pole's foot below the line on the lower pole.
- **Threading.** Bring the thread up from the spool, through the lower
  eye from below, then through the ring, and on to the machine's first
  thread guide.
- **Changing a cone.** Swing the arm aside, with the lower eye, and lift
  the cone off over the post. On the rod mast, loosen the guide's knob and
  turn it on the rod.
- **Spools and bobbins that must turn.** Take any spool off the post, drop
  the peg cap over the post, and turn it so no peg points at the mast. Put
  a spool, or a few bobbins, on each peg, and lead each thread up through
  the lower eye.
- **Position.** The thread leaves the ring across the arm. So stand the
  stand with the arm running across the line to the machine, the ring
  facing the machine's first thread guide. With the swivel arm, a small
  turn of the arm fine-tunes that; keep the ring near the post.

## 6. The console report

Rendering prints a short report:

- the base's size, and the largest spool that stands clear of the mast;
- the ballast volume, and its mass in dry sand and in steel shot;
- the post's core range;
- the range of heights for the ring's center, for the mast chosen;
- the bolts the knobs need, and for the swivel arm its bolt, lock nut and
  spring;
- the lower eye's height, and the tallest spool or cone it clears;
- the peg cap's rods: how many, how long to cut them, and their height;
- the eye liners to buy, if any;
- warnings: a flare flatter than 45°, or a base too
  big for a 256 mm bed.

## 7. Settings reference

### Output

| Setting | Default | Meaning |
|---|---|---|
| `part` | assembly | *assembly* and *cutaway* are previews; *all* lays out every part for the mast chosen; the rest are single parts for printing. |
| `show_guide_z` | 150 | In the assembly views, how high the upper pole's foot, or the guide, sits above the table (kept within its range) |
| `show_spool` | true | Show a ghost spool in the assembly views |
| `show_swivel` | 0 | The swivel arm's angle in the assembly views (0: the ring over the post) |
| `show_pegs` | false | Show the peg cap, with spools and bobbins, instead of a spool on the post |

### Spools

| Setting | Default | Meaning |
|---|---|---|
| `max_spool_d` | 110 | Largest spool or cone, across its foot, that stands clear of the mast. Sets how far the mast stands from the post. |
| `spool_rod_clear` | 6 | Clearance between that spool and the mast |

### Post

| Setting | Default | Meaning |
|---|---|---|
| `post_h` | 100 | Height above the base |
| `post_bot_d` | 20 | Diameter at the foot |
| `post_top_d` | 5 | Diameter of the straight tip |
| `post_tip_len` | 50 | Length of the straight tip |
| `post_flare` | 2 | Shape of the taper: 1 is a straight cone; 2 and up, a concave flare |
| `post_pin_d` | 0 | Hole for a steel pin down the middle (0 for none) |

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
| `cap_hand` | right | The cap's thread, right- or left-hand; the base's hole follows it |
| `cap_arrows` | true | Engrave OPEN and CLOSE arrows on the cap's face, to suit `cap_hand` |
| `cap_mark_depth` | 0.6 | Their depth |

### Post thread

| Setting | Default | Meaning |
|---|---|---|
| `post_thread_d`, `post_thread_len`, `post_thread_pitch` | 14, 12, 2.5 | The post's threaded stub |
| `post_seat_relief` | 0.6 | Depth of a groove in the base's top round the socket, under the overhang of the post's foot (0 for none) |
| `post_hand` | right | The post's thread, right- or left-hand; the base's socket follows it |
| `thread_slop` | 0.15 | Thread clearance, for the cap and the post (BOSL2 `$slop`) |

### Mast

| Setting | Default | Meaning |
|---|---|---|
| `mast` | printed | *printed*: two poles on a dovetail; *rod*: a bought steel rod |
| `mast_socket` | 30 | Depth of the mast's socket in the base |

### Printed mast

| Setting | Default | Meaning |
|---|---|---|
| `pole_len` | 250 | Length of each pole |
| `pole_min_overlap` | 60 | Least overlap of the poles; the lower pole is marked there |
| `pole_d`, `pole_t` | 20, 14 | Pole size along the arm and across it |
| `dove_w`, `dove_dt`, `dove_ang` | 8, 4, 60 | Dovetail: root width, depth, and flank angle from the pole's face |
| `dove_clear` | 0.25 | Dovetail clearance at each flank |
| `pole_clear` | 0.3 | Clearance of the lower pole in the base's socket |

### Swivel arm

| Setting | Default | Meaning |
|---|---|---|
| `swivel` | true | Printed mast: the arm and ring are a separate part that swivels on the upper pole's top. Off: they are part of the upper pole, as in version 1.1. |
| `hub_h` | 16 | Height of the swivel's hub |
| `spring_d` | 8 | The spring's outside diameter (its inside must clear an M5 bolt) |
| `spring_work` | 10 | The spring's length as set, between the knob and the hub |
| `lock_nut_t` | 5.4 | The nylon-insert lock nut's thickness, with clearance |

### Steel rod

| Setting | Default | Meaning |
|---|---|---|
| `rod_d`, `rod_len` | 6.35, 400 | Rod diameter (1/4") and length |
| `rod_clear_base`, `rod_clear_collar` | 0.2, 0.4 | Clearance in the base's socket (snug) and in the guide (sliding) |
| `collar_h` | 30 | Height of the guide's collar |

### Guide arm and ring

| Setting | Default | Meaning |
|---|---|---|
| `arm_t`, `arm_h` | 8, 10 | The arm's thickness across (also the ring's) and its depth |
| `eye_d` | 10 | Inside diameter of the ring, at its narrowest |
| `ring_w` | 4 | Width of the ring round it |
| `gusset` | 15 | Gusset under the arm where it meets the mast |
| `eye_liner` | none | Line the eyes: *none*, *grommet* (#00 brass) or *ceramic* |

### Lower eye

| Setting | Default | Meaning |
|---|---|---|
| `lower_eye` | true | A second, horizontal eye on a drop under the arm |
| `drop` | 45 | From the ring's center down to the lower eye's |
| `low_eye_d` | 5 | The lower eye's inside diameter, unlined |
| `low_tab_t` | 5 | Thickness of the tab that carries it |
| `drop_w` | 12 | The drop's thickness along the arm (it holds an M5 nut) |

### Eye liners

| Setting | Default | Meaning |
|---|---|---|
| `grommet_hole` | 5.8 | Hole for a #00 grommet's barrel |
| `grommet_web` | 1.5 | The plastic it's set through (a #00 takes up to 1.6 mm) |
| `grommet_cb_d` | 13 | Counterbore for the washer and the setting tool |
| `cer_shank_d`, `cer_flange_d`, `cer_flange_t` | 9.5, 12.7, 1.5 | A ceramic eyelet's shank and flange (default: Eldon B-051-AW) |
| `cer_fit` | 0.1 | Diametral clearance for its shank (0 or less to press it in) |

### Peg cap

| Setting | Default | Meaning |
|---|---|---|
| `pegs` | 3 | How many pegs |
| `peg_spread` | 180 | The angle they spread over |
| `peg_tilt` | 10 | Their tilt up from level |
| `peg_d` | 4.76 | Peg diameter: 3/16" steel rod |
| `peg_fit` | -0.05 | Diametral fit of a rod in its socket (less than 0 presses it in) |
| `peg_socket`, `peg_len` | 10, 75 | How deep the rods go in, and how far they stand out |
| `peg_cap_d`, `peg_cap_len` | 30, 75 | The cap's diameter, and how far down the post it reaches |

### Hardware

| Setting | Default | Meaning |
|---|---|---|
| `bolt_d` | 5.4 | Bolt clearance hole |
| `nut_af`, `nut_t` | 8.3, 4.4 | Nut slot: across the flats, and thickness, with clearance |
| `boss_wall` | 6 | Plastic between the base's nut and the outside of the mast's boss |
| `head_af`, `head_t` | 8.2, 3.5 | Bolt head pocket in the knob |
| `knob_d`, `knob_h` | 26, 10 | The knob |

## 8. Troubleshooting

- **The cap or post is too tight, or too loose.** Adjust `thread_slop`:
  up for tight, down for loose. Changing the slop changes the internal
  threads in the base too, so test with a cap before reprinting the base.
- **The cap or post won't start in the base at all.** Check that their
  threads turn the same way. A base printed from version 1.2 or earlier
  has left-hand threads (see the version history): print the cap and
  post with `cap_hand` and `post_hand` set to `left`, or reprint the base.
- **The upper pole binds, or rattles.** Adjust `dove_clear`. A long print
  can bow slightly. If the poles bind only in places, print them with more
  walls, or lay them diagonally to keep them away from the bed's edges.
- **The upper pole slips under load.** Tighten its knob. The bolt bears on
  the tongue's face; if it has dented it, move the pole a little so it
  bears on fresh plastic.
- **The guide won't slide on the rod, or wobbles.** Adjust
  `rod_clear_collar`. Rod sold as 1/4" is often a little under size.
- **The mast is loose in the base.** Tighten the base's knob. If it's still
  loose, lower `pole_clear` or `rod_clear_base`.
- **A spool turns on the post.** Its core is a loose fit at every height,
  which can happen with a parallel-sided core near 20 mm. Wrap a turn of
  masking tape round the post where the spool sits.
- **The thread snatches.** Raise the ring. With the swivel arm, check that
  the ring is over the post.
- **The swivel arm flops, or won't turn.** Turn its knob in, or out. If the
  knob turns with the arm, the lock nut's nylon isn't gripping: use a new
  lock nut.
- **The lower eye is in the way of a cone.** Swing the arm aside to change
  it. If a tall cone won't clear it with the ring at its lowest, raise the
  ring, or shorten `drop`.
- **A grommet or eyelet is loose.** Set the grommet a little harder, or
  glue it. For a ceramic eyelet, lower `cer_fit` and reprint, or glue it.
- **A peg is loose in the cap.** Lower `peg_fit`, or glue it.
- **The stand tips.** Add more ballast, or a denser one, or make the base
  larger (`base_d`).

## 9. Version history

- **1.5** (partly tested): a lower eye, horizontal and narrower, on a drop
  under the arm, which swings aside with the arm; optional brass grommet or
  ceramic eyelet liners for both eyes (`eye_liner`); a peg cap over the
  post with 3/16" steel pegs for stack-wound spools and bobbins, which
  turn as they unwind. The ideas for all three came from a commercial
  stand a sewist friend uses. The mast boss's outer wall, over the base's
  nut slot, is 6 mm (was 3.5; `boss_wall`), after a dropped base broke
  there, and the boss's corners are rounder. The console report names the
  stock length of each bolt.

- **1.4** (partly tested): the adapter is gone: in use, large cones rocked
  on it, and stood steadily on the base's flat top without it. The cap's
  face is engraved with OPEN and CLOSE arrows, which follow `cap_hand`.
  The post's foot drooped where it overhangs the thread: it now has a 45°
  collar under the foot, seating in a countersink at the socket's mouth,
  and the base has a groove round that under the rest of the overhang
  (`post_seat_relief`), so the foot seats flat on its outer edge. A
  post from 1.3 still fits a 1.4 base, and a 1.4 post needs a 1.4 base.

- **1.3** (partly tested): the base was exported mirrored to print upside
  down, which made its threads left-hand while the cap's and post's are
  right-hand; it's now turned over instead, so all are right-hand. The cap
  and post threads can be made left-hand (`cap_hand`, `post_hand`), to
  match a base printed from an earlier version. The adapter's bore is
  taken from a little higher up the post, so it comes to rest 1 mm above
  the post's foot (`adapter_lift`) rather than below it, and its clearance
  is 0.3 mm (was 0.4).

- **1.2** (partly tested: the base and a short pair of poles from 1.1 have
  been printed): the arm and ring of the printed mast are a separate part
  that swivels on top of the upper pole, on a spigot, held down by a
  spring under a knob, and set to turn as stiffly as you like; now the
  default. The fixed arm stays an option (`swivel` off). The base and the
  lower pole are as in 1.1. The "all" layout keeps short poles clear of
  the base.

- **1.1** (untested): a fully printed mast, two 250 mm poles sliding on a
  dovetail with a limit line, now the default; the steel rod stays an
  option. The thread runs through a closed ring standing upright, with no
  slot; the guide parts print lying on their sides so the ring comes out
  round. Shorter knobs, so M5 × 20 bolts suit every lock. The threads'
  ends are chamfered by hand rather than by BOSL2, which some versions
  reject on so short a thread.
  Later fix: the base's ribs are joined before they are trimmed to the
  chamber, so newer OpenSCAD builds with lazy union turned on no longer drop
  them. The STLs were unaffected.
- **1.0** (untested): base with a ballast chamber and threaded cap, post,
  adapter, guide on a steel rod, knobs and rod cap.

## 10. Credits and license

Made at the request of Bob Drzyzgula, who set out what it should do: hold
everything from a spool to a 16 oz cone, keep the spool from turning on a
filleted post, and carry ballast behind a
threaded cover. He chose a fully printed mast of two poles on a dovetail,
with the steel rod as an option, and a closed ring standing upright for the
guide. The design, the OpenSCAD model and this guide were written by
Claude (Anthropic) at his direction.

Released under the [MIT License](../LICENSE).
