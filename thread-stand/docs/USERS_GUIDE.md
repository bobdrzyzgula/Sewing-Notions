# Thread Stand — User's Guide

Version 3.1 (tested: see the README)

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
serger, and leads the thread up through a ring above it. At the default
settings it takes anything from an ordinary stack-wound spool to a
half-pound (8 oz) cone; set larger, it takes a 16 oz cone (see "A larger
stand" below).

- The **base** is hollow and filled with ballast through a threaded
  **cap** underneath.
- The **post** screws into the base. A spool drops onto it and wedges.
- The **mast** stands in a socket at the base's edge and carries an arm
  with the **ring** at its end, reaching out past the post. There are two
  kinds, chosen
  with `mast`:
  - **printed** (the default): an **outer tube** standing in the base, and
    an **inner tube** that slides and turns inside it, with the arm and
    ring at its top.
  - **rod**: a bought steel rod. The arm and ring are on a **guide**, a
    collar that slides on the rod, and a **rod cap** covers the rod's cut
    end.
- The **lower eye**, a horizontal eye between the spool and the ring, is on
  a collar on the mast, at a fixed height, and swings aside.
- The **peg cap** goes over the post in place of a spool, with steel pegs
  for spools and bobbins that must turn as they unwind.
- Three **knobs** on hex bolts (M5 by default) lock the mast in the base, the inner tube or
  the guide, and the lower eye's collar.

At the default settings the base is 120 mm across and 40 mm tall, 150 mm
long including the printed mast's boss (132 with the rod's). Spools up to
95 mm across stand clear of the mast.

### A larger stand

The defaults make a compact stand, which suits most machines and prints
easily: both tubes lie straight across a 256 mm bed. The first stand was
larger, for cones up to 16 oz. These settings make it again:

| Setting | Default | Larger |
|---|---|---|
| `base_d` | 120 | 140 |
| `max_spool_d` | 95 | 110 |
| `cap_d` | 80 | 90 |
| `tube_len`, `tube_od` | 220, 25 | 300, 30 |
| `inner_len`, `inner_d` | 210, 17 | 245, 22 |
| `low_eye_h` | 160 | 229 (9", clear of an 8" cone) |

The 300 mm outer tube fits only across a 256 mm bed's diagonal.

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
supports. The hole takes an 80 mm cap on a two-start thread. The cap seats
flush in a counterbore, and has a coin slot. OPEN and CLOSE arrows are
engraved on its face, the right way round for its thread (`cap_hand`);
they read from outside, with the stand on its back.

At the default size the chamber holds about 180 cm³. That's about 0.3 kg
of dry sand, or about 0.8 kg of steel shot or BBs (the console report
gives the figures for your settings). Use something dry and
inert: sand, steel shot or BBs. Rice and beans attract insects, and lead
shot is a hazard to handle.

The mast stands in a 30 mm socket in a boss at the base's edge. It's held
by a bolt in a hand knob, which runs through a nut trapped in the boss
and presses on the mast.

### The printed mast

![The printed parts](../images/render_parts.png)

Two printed tubes, one sliding inside the other. The **outer tube**, 25 mm
across and 220 mm long, stands in the base. The **inner tube**, solid,
17 mm across and 210 mm long, slides inside it, and carries the arm and
ring at its top. Because both are round, the inner tube turns as well as
slides: loosen the knob at the outer tube's top, and you can set the
ring's height and aim it toward the machine in one go. Leave the knob just
snug and the tube holds its weight but still turns and slides by hand.

The knob drives a bolt, through a nut trapped in a boss at the outer
tube's top, onto the inner tube. The outer tube's bore stops partway down,
where the inner tube comes to rest with its arm's gusset just clear of the
outer tube's top. At the other end, a line round the inner tube, 60 mm
from its foot (`min_overlap`), marks how far it may come out: keep the
line inside the outer tube.

The ring's center sets anywhere from about 250 mm (inner tube resting) to
375 mm (at the line) above the table.

**How they print.** Both tubes print lying down. A tube printed upright is
weak across its layers, which is just how a tumble loads it, and couldn't
be longer than the printer is tall. Lying down, each has a flat 1 mm deep
along its underside (`tube_flat`), so it sits on the bed; that's well
inside the round, so the inner tube still turns. The outer tube's bore is
a teardrop pointed up, its point cut off, so its ceiling needs no support;
the inner tube rides on the round part. The inner tube's arm lies flush
with its flat, so the ring lies flat on the bed and comes out round, and
a web fills between the arm and the flat, so the arm's whole side, gusset
and all, lies on the bed with it. That
puts the ring off the inner tube's axis, across the arm (3.5 mm at the
defaults), so the mast stands as far off the post's line the other way,
which brings the ring in line with the post.

At the defaults both lie straight across a 256 mm bed: the outer tube is
220 mm long, and the inner tube, with its arm, is an L about 220 by
135 mm. The console report warns if either is set too long.

### The steel-rod mast

![The stand with a steel rod](../images/render_assembly_rod.png)

A rod can be cut to whatever height suits your machine. The guide is a
block that slides on the rod, with the arm and ring at its top, and a knob
that locks it through a trapped nut. It prints lying on its side, its bore
a teardrop pointed upward so the bore prints without support. The rod rides
on the round part of the teardrop. Loosen its knob and it turns on the rod
too.

On a 400 mm rod the ring's center sets from about 230 to 395 mm above the
table, above the lower eye's collar (without the lower eye, from 65 mm).

### The ring

The ring is a closed circle, 20 mm across inside, standing upright at the
end of the arm. The arm reaches out past the post, away from the mast: by
default, the ring's outer edge is over the base's edge. `ring_reach` sets
how far the ring's center is past the post's axis (0 puts it right over
the post). Its axis runs across the arm. The thread
comes up from the spool, turns through the ring, and leaves across the arm
toward the machine. Pulled from below and from the side, it rides at the
bottom of the ring, which keeps it centered.

The ring's bore has a short straight throat; then on each face, an arc
that turns into a 45° flare. So it prints without supports, and the thread
never runs over a sharp edge. Because the ring's parts print lying down,
it lies flat on the bed and comes out round.

The arm turns about the mast, not about the ring, so turning it to aim the
ring moves the ring off the post's center: at 30° it's about 60 mm off. A
little of that does no harm; keep the ring near the post for sewing.

A printed ring will wear, slowly, with heavy use. Polyester thread pulled
fast over plastic can cut a groove in time. If it does, reprint it, or
line it (see "Eye styles" below).

### The lower eye

A second eye, horizontal and narrower (5 mm), sits between the spool and
the ring, at a fixed height: 160 mm above the base's top by default
(`low_eye_h`), clear of a half-pound cone standing on the base (229 mm,
9", clears an 8" cone). The thread
comes up off the spool, through the lower eye, and up to the ring. The
lower eye keeps the thread from twisting and ballooning on its way to the
ring, which matters most for fine work such as topstitching.

It's on its own collar, on the outer tube (or the rod), with an arm across
its top out to the eye over the post. A knob locks it through a trapped
nut. Leave the knob just snug and the collar swings by hand: swing it
aside to lift a cone off over the post, and back. It sits below the inner
tube's lock, so the two never meet. It prints upside down, the arm on the
bed, so the eye and the collar's bore come out round.

### Eye styles

Each eye has four styles, set separately: `ring_style` for the ring and
`low_style` for the lower eye.

- **closed** (the ring's default): the printed eye, a closed circle. You thread
  it by passing the thread's end through.
- **grommet** (the lower eye's default): a brass grommet, set with its
  washer as in canvas. Its rolled edges give the thread a smooth path.
  Choose its trade size with `grommet_size`: #00 (3/16" bore, the
  default), #0 (1/4"), #1 (9/32") or #2 (3/8"). For each, the eye has a
  hole for the grommet's barrel, is thinned where the grommet goes
  through to about three-quarters of the thickness that size is rated
  to grip, and has a counterbore on the top side, as printed, for the
  washer and the setting tool:

  | Size | Bore | Hole | Thinned to | Counterbore |
  |---|---|---|---|---|
  | #00 | 3/16" | 5.8 | 1.5 | 13 |
  | #0 | 1/4" | 7.4 | 2.0 | 16 |
  | #1 | 9/32" | 8.2 | 2.2 | 19.5 |
  | #2 | 3/8" | 10.5 | 2.5 | 23 |

  The hole is the size's standard punch plus 1 mm, about 0.5 mm over the
  barrel; the counterbore is the flange's diameter plus 2.2 mm. Grommets
  sold by a nominal size rather than a trade number vary: a "1/4"" grommet
  from Walmart measured 7 mm bore, 7.6 mm barrel and 14 mm flange, close
  to a #1. For those, set `grommet_size` to *custom* and set the hole
  (`grommet_hole`, the barrel plus 0.5 mm or so), the thickness
  (`grommet_web`) and the counterbore (`grommet_cb_d`, the washer plus
  2 mm or so) from your own grommet. The flange goes on the flat face,
  the one that was on the bed.
- **eyelet**: a round ceramic eyelet of the kind textile machinery uses,
  made for exactly this. They come in many sizes, so the socket is set by
  the eyelet's dimensions (see "Eye styles" in the settings). The defaults
  were drawn from an Eldon Specialties B-051-AW: 4.8 mm (3/16") bore,
  9.5 mm shank, 12.7 mm flange. They've been tested with an alumina
  eyelet sold on AliExpress in packs of 30 as "High Wear-Resistant Alumina
  Ceramic Eyelets Textile Weaving Machines", in the size listed as
  9.8 × 11 × 6.7 mm: measured, a 9.70 mm shank, a 12.92 mm flange, 11.07 mm
  long, with a 6.24 mm bore. At the default settings it pressed in snugly
  and needed no glue. The flange sits in a counterbore on the top side as
  printed. Press it in, or glue it if it's loose.
- **guide**: a ceramic slip-in guide, the "lock-type wire guide" of
  spinning machinery: a ceramic block with an aperture the thread slips
  into through a hooked slot, and a mounting hole. It screws to the arm
  with an M4 screw and nut, through its mounting hole, and sits in a
  shallow pocket that keeps it from turning. On the ring it stands on top
  of the arm's end, its mounting face down, so its slot opens upward and
  its aperture runs across the arm, like the ring's. On the lower eye it
  stands against a block at the arm's end, its aperture upright. The
  defaults are for the smaller "No. 5-1" guide sold on AliExpress:
  16.3 mm wide, 12.3 mm tall, 8.4 mm deep, a 5 mm mounting hole and a
  4.3 mm aperture. The listing doesn't give where the aperture and the
  hole sit, so the defaults are estimates from its pictures: measure yours
  and set `gd_hole_x`, `gd_ap_x` and `gd_ap_z` before you print.

The grommet and the eyelet wear far better than plastic, and so does the
guide. The ring and the lower eye's tab grow to keep at least 2 mm of
plastic round a grommet or eyelet.

### The peg cap

Thread pulled off the top of a spool lets the spool sit still, which suits
cross-wound spools and cones. A stack-wound spool, or a bobbin, should
turn as it unwinds instead, as it does on a machine's spool pin: pulled
off the end, its thread twists, and can catch on the spool's notch.

The peg cap holds them. It drops over the whole post in place of a spool
and stands on the base, which carries its weight. Its bore follows the
post with clearance, except for a band 20 mm long at the root of the
post's straight tip, which grips the tip snugly so the cap doesn't turn
(`peg_cap_grip`: less clearance grips harder). The tip is straight, so the
grip doesn't change where the cap comes to rest. Steel pegs stand out from it, 3/16"
(4.76 mm) like most machines' spool pins, tilted 10° up so spools stay
on. Each takes a spool, or a few bobbins (whose holes are a little over
6 mm), each free to turn. With several pegs you can feed several threads
at once, as for a multi-thread foot. The pegs spread over half a circle;
turn the cap so none points at the mast. The thread goes up from each
spool to the lower eye.

The pegs are cut from 3/16" steel or brass rod and pressed into teardrop sockets;
printed pegs that thin would be weak, and the steel is smooth. Round and
smooth their cut ends.

A spool or bobbins turning on a peg tend to walk toward its end. A
[Spool Cap](../../spool-cap/) stops them: a thin flange that slides onto
the peg against the end of the spool and grips there. Its default STL is
made for these 3/16" pegs, and takes 12 mm of the peg.

## 3. Printing

PETG is recommended throughout: it's tougher than PLA if the stand takes a
tumble.

| Part | Orientation | Notes |
|---|---|---|
| Base | Upside down, as exported | No supports. 5 or 6 walls, and 25 to 40% gyroid or cubic infill, for strength in a fall. A base dropped onto concrete, warm from the printer, broke at the mast boss's outer corner, over the nut's slot, which runs the full height; version 1.5 doubled the wall there (`boss_wall`, 6 mm). The printed-mast base and the rod base differ only in their socket. |
| Cap | Rim down, as exported | No supports. |
| Post | Upright, thread down, as exported | No supports. A 45° collar under the foot carries most of its overhang beyond the thread; the base has a shallow groove under the rest, so a little droop there doesn't hold the post up. Use 5 or more walls so the 5 mm tip is solid plastic. Print slowly near the tip, or print two at once, so each layer has time to cool. |
| Outer tube | Lying down, its lock's boss up, as exported | No supports. At the default 220 mm it lies straight across the bed; a 300 mm tube must go across the diagonal. 4 walls. Turn it so the lock end's open bore faces the part-cooling fan, which helps the nut slot's bridged roof. Its nut slot lies on its side, with a bridged roof, so it gets extra room (`tube_nut_slack`); if a nut still won't go in, raise that rather than filing the nut. |
| Inner tube | Lying down, the ring flat on the bed, as exported | No supports. About 220 by 135 mm. 4 walls. |
| Guide (rod) | On its side, knob face up, as exported | No supports. |
| Lower eye | Upside down, its arm on the bed, as exported | No supports. The eye and the collar's bore come out round. |
| Peg cap | Upright, as exported | No supports. The pegs' sockets are teardrops, pointed up. |
| Knob (×3) | Pocket up, flat face on the bed, as exported | No supports. Print solid (100% infill): it's small, and stronger so. Small parts like the knobs and the post's tip need time to cool between layers: set a minimum layer time of 8 to 10 s, or print several at once. You can also print it turned over, pocket down, so the bed's texture is on the knob's outer face: the pocket's ceiling, round the bolt hole, then bridges, so clean it up before pressing the bolt in. |
| Rod cap (rod) | Open end down, as exported | No supports. |

Check that the tubes slide before printing them full length: print a
short pair (set `tube_len` and `inner_len` to about 100; the console warns
if the lower eye then won't fit, which doesn't matter for the test) and
adjust `tube_clear` until the inner tube slides and turns freely without
rocking.

## 4. Assembly

1. **Knobs.** Press a hex bolt's head into each knob's hexagonal pocket.
   A vise helps. A little gel superglue in the pocket first holds it for
   good.
2. **Nuts.** Push a nut into the slot in the base's boss, from
   underneath, until it lines up with its bolt hole. Push one into the
   slot at the outer tube's top (or, for the rod, into the guide from the
   collar's foot), and one into the lower eye's collar, from its foot.
3. **Eyes**, if you're using bought parts. *Grommets:* put the grommet
   through the eye from its flat face (the face that was on the bed), the
   washer over it in the counterbore, and set it with a setting tool of
   the same size,
   backing the flat face on the tool's anvil. Tap gently: it's plastic,
   not canvas. *Eyelets:* press the eyelet in from the counterbore side,
   flange down into it, with a drop of glue if it's loose. *Guides:* push
   an M4 nut into its slot, set the guide in its pocket, slot outward
   (upward on the ring), and screw it down through its mounting hole.
4. **Ballast.** Turn the base over. Pour the ballast in through the filling
   hole, using a funnel. Fill to just below the threads, and screw in the
   cap with a coin.
5. **Feet.** If you're using them, stick felt or rubber feet in the four
   recesses.
6. **Post.** Screw the post into the base, hand-tight.
7. **Mast.**
   - **Printed:** slide the lower eye's collar onto the outer tube from its
     foot, arm up. Push the outer tube into the base's socket, its lock's
     boss facing away from the post, and tighten the base's knob. Slide
     the inner tube into the outer one, thread in the outer tube's knob,
     and turn the inner tube so its arm points straight out over the post.
   - **Rod:** cut the rod to length. File the cut end smooth, and round its
     edge. Push it into the base's socket and tighten the base's knob.
     Slide the lower eye's collar on, arm up, then the guide, ring over
     the post. Thread in their knobs, and press the rod cap onto the top.
8. **Lower eye.** Set its collar at its height, the eye over the post,
   and thread in its knob, just snug.
9. **Peg cap**, if you're using it. Cut the pegs from 3/16" steel or brass rod, at
   70 mm each, so 60 mm stands out of the cap (the console report gives
   the length for your settings). That holds any stack-wound spool and a
   [Spool Cap](../../spool-cap/) with room to spare.
   Round and smooth their ends. Press each into a socket, tapping it home.
   Print a Spool Cap for each peg.
10. **Height.** Set the ring's height and tighten the knob.

## 5. Using it

- **Spools and cones with cores of 5 to 20 mm** go straight onto the post,
  and settle where they fit.
- **Larger cones** stand on the base, over the post.
- **The ring's height.** Set it well above the top of the spool: at least
  the spool's height above it, more for a tall cone. Thread unwinding off
  the top balloons out in a loop as it goes. If the ring is too low, the
  loop catches on the spool's rim and the thread snatches. On the printed
  mast, keep the line round the inner tube inside the outer tube.
- **Threading.** Bring the thread up from the spool, through the lower
  eye from below, then through the ring, and on to the machine's first
  thread guide.
- **Changing a cone.** Swing the lower eye aside, and lift the cone off
  over the post. If the ring is low, raise it or swing it aside too.
- **Spools and bobbins that must turn.** Take any spool off the post, drop
  the peg cap over the post, and turn it so no peg points at the mast. Put
  a spool, or a few bobbins, on each peg, and lead each thread up through
  the lower eye.
- **Position.** The thread leaves the ring across the arm. So stand the
  stand with the arm running across the line to the machine, the ring
  facing the machine's first thread guide. Turning the inner tube (or the
  guide) a little fine-tunes that; keep the ring near the post.

## 6. The console report

Rendering prints a short report:

- the base's size, and the largest spool that stands clear of the mast;
- the ballast volume, and its mass in dry sand and in steel shot;
- the post's core range;
- the range of heights for the ring's center, for the mast chosen;
- the bolts the knobs need;
- the lower eye's height, and the tallest spool or cone it clears;
- the peg cap's rods: how many, how long to cut them, and their height;
- the grommets, eyelets or guides to buy, if any, and the guides' screws;
- warnings: a flare flatter than 45°, or a base or tube too big for a
  256 mm bed.

## 7. Settings reference

### Output

| Setting | Default | Meaning |
|---|---|---|
| `part` | assembly | *assembly* and *cutaway* are previews; *all* lays out every part for the mast chosen; the rest are single parts for printing. |
| `show_ring_z` | 400 | In the assembly views, the ring's height above the table (kept within its range) |
| `show_spool` | true | Show a ghost spool in the assembly views |
| `show_ring_a`, `show_low_a` | 0, 0 | The ring's and the lower eye's angles in the assembly views (0: the arm points out over the post) |
| `show_pegs` | false | Show the peg cap, with spools and bobbins, instead of a spool on the post |

### Spools

| Setting | Default | Meaning |
|---|---|---|
| `max_spool_d` | 95 | Largest spool or cone, across its foot, that stands clear of the mast. Sets how far the mast stands from the post. |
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
| `base_d`, `base_h` | 120, 40 | Diameter and height |
| `base_wall`, `base_top` | 3, 4 | Wall and top thickness |
| `ribs`, `rib_t` | 6, 2.4 | Ribs inside the chamber |
| `base_chamfer` | 2 | Chamfer on the outer edges |
| `foot_d`, `foot_depth` | 10, 1.5 | Recesses for stick-on feet (0 for none) |

### Ballast cap

| Setting | Default | Meaning |
|---|---|---|
| `cap_d`, `cap_len`, `cap_pitch` | 80, 8, 3 | Thread diameter (the filling hole), length and pitch; two starts |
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
| `mast` | printed | *printed*: two tubes, one sliding and turning inside the other; *rod*: a bought steel rod |
| `mast_socket` | 30 | Depth of the mast's socket in the base |

### Printed mast

| Setting | Default | Meaning |
|---|---|---|
| `tube_len`, `tube_od` | 220, 25 | The outer tube: length and diameter |
| `inner_len`, `inner_d` | 210, 17 | The inner tube (solid): length and diameter |
| `tube_clear` | 0.3 | Clearance round the inner tube, each side |
| `min_overlap` | 60 | Least overlap of the tubes; the inner tube is marked there |
| `tube_flat` | 1 | Depth of the flat along each tube's underside, as it prints |
| `socket_clear` | 0.3 | Clearance of the outer tube in the base's socket |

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
| `eye_d` | 20 | Inside diameter of the ring, at its narrowest |
| `ring_w` | 4 | Width of the ring round it |
| `ring_reach` | -1 | How far the ring's center is past the post's axis, away from the mast, in mm. -1 puts its outer edge over the base's edge; 0 puts it over the post. A long arm warns if it may not fit the bed |
| `gusset` | 15 | Gusset under the arm where it meets the mast |
| `ring_style` | closed | The ring's style: *closed*, *grommet*, *eyelet* or *guide* |

### Lower eye

| Setting | Default | Meaning |
|---|---|---|
| `lower_eye` | true | A second, horizontal eye on a collar on the mast |
| `low_eye_h` | 160 | Its height above the base's top (160 clears a half-pound cone; 229, 9", an 8" cone) |
| `low_eye_d` | 5 | Its inside diameter, unlined |
| `low_style` | grommet | Its style: the same choices as the ring's |
| `low_tab_t`, `low_arm_w` | 6, 12 | Its arm's thickness and width |
| `low_col_h`, `low_col_clear` | 22, 0.4 | Its collar's height, and clearance on the mast |

### Eye styles

| Setting | Default | Meaning |
|---|---|---|
| `grommet_size` | #00 | The grommet's trade size: #00, #0, #1, #2, or custom |
| `grommet_hole` | 5.8 | Custom grommet: hole for its barrel |
| `grommet_web` | 1.5 | Custom grommet: the plastic it's set through |
| `grommet_cb_d` | 13 | Custom grommet: counterbore for the washer and the setting tool |
| `cer_shank_d`, `cer_flange_d`, `cer_flange_t` | 9.5, 12.7, 1.5 | A ceramic eyelet's shank and flange (drawn from an Eldon B-051-AW; a 9.8 × 11 × 6.7 mm AliExpress eyelet fits snugly as they are) |
| `cer_fit` | 0.1 | Diametral clearance for its shank (0 or less to press it in) |
| `gd_w`, `gd_h`, `gd_d` | 16.3, 12.3, 8.4 | A ceramic guide: width across the aperture's face, height from the mounting-hole face, depth along the aperture |
| `gd_hole_d`, `gd_hole_x` | 5, 4 | Its mounting hole: diameter, and center from the guide's nearer end |
| `gd_ap_d`, `gd_ap_x`, `gd_ap_z` | 4.3, 9.5, 6.5 | Its aperture: diameter, and center from that end and from the mounting-hole face |
| `gd_pocket` | 1.5 | How deep it sits in its pocket |
| `gd_screw_d`, `gd_nut_af`, `gd_nut_t` | 4.4, 7.2, 3.4 | Its M4 screw's clearance hole, and the nut's slot |

### Peg cap

| Setting | Default | Meaning |
|---|---|---|
| `pegs` | 3 | How many pegs |
| `peg_spread` | 180 | The angle they spread over |
| `peg_tilt` | 10 | Their tilt up from level |
| `peg_d` | 4.76 | Peg diameter: 3/16" steel rod |
| `peg_fit` | -0.05 | Diametral fit of a rod in its socket (less than 0 presses it in) |
| `peg_socket`, `peg_len` | 10, 60 | How deep the rods go in, and how far they stand out |
| `peg_cap_d` | 30 | The cap's diameter; it covers the whole post and stands on the base |
| `peg_cap_grip_len`, `peg_cap_grip` | 20, 0.2 | The band that grips the post's tip, near its root: its length, and its diametral clearance there (less grips harder; below 0 is a press fit) |

### Hardware

The knobs' bolts and nuts are M5 by default. The best choices are an
**M5 × 20** or a **#10-24 × 1"** hex bolt, whichever you can find. M5 hex
bolts can be hard to find in American hardware stores, and harder still in
stainless steel, and hex-head #10 and #8 screws are scarce on store
shelves too, though they come in SAE bolt assortments (as "machine
bolts"). A #10 is better than a #8 here: its broader tip spreads the
pressure on the plastic tube. `hardware` offers:

- **M5**: an ISO hex bolt, 8 mm head, and an 8 × 4 mm nut.
- **#10-24 HF**: the #10-24 × 1" machine bolts and nuts in Harbor
  Freight's 240-piece SAE nut and bolt assortment (item 67532), widely
  available in the US and already in many shops. Measured: a stamped
  head about 9.33 mm (3/8") across the flats and 2.8 mm tall, 27.7 mm
  long overall; nuts 9.3 mm across the flats and 3.25 mm thick.
- **#10-24**: a standard hex-head machine screw, 5/16" head, and a
  machine-screw nut, 3/8" by 1/8".
- **#8-32**: a hex-head machine screw, 1/4" head, and a nut, 11/32" by
  1/8".
- **1/4-20**: larger, but the easiest to find, in stainless too: a hex cap
  screw, 7/16" head, and a finished hex nut, 7/16" by 7/32".

Heads and nuts vary, so measure yours. Some #10s have a 3/8" head, or a
washer face under it; Harbor Freight's M5 nuts (in its 460-piece metric
assortment, item 67624) measure about 9.9 mm across the flats and 4.7 mm
thick, not 8 by 4, and won't go into the M5 slots. If yours don't match a
choice, pick *custom* and set the five sizes below from them: the head and
nut across their flats plus 0.2 to 0.3 mm, the nut's thickness plus 0.4.

The model sizes the knobs' pockets, the bolt holes and the nut slots to
suit, and the console report gives the bolt length: 20 mm for M5, 1" for
the inch sizes. A 3/4" bolt reaches the mast too, but with less than a
millimeter to spare in the base's lock. A longer bolt works (Harbor
Freight's M5 × 30 does), but leaves the knob standing off the boss; cut
it down if you like.

| Setting | Default | Meaning |
|---|---|---|
| `hardware` | M5 | The bolts and nuts: *M5*, *#10-24 HF* (Harbor Freight's), *#10-24*, *#8-32*, *1/4-20* or *custom* |
| `bolt_d` | 5.4 | Custom: bolt clearance hole |
| `nut_af`, `nut_t` | 8.3, 4.4 | Custom: nut slot, across the flats and thickness, with clearance |
| `tube_nut_slack` | 0.4 | Extra width and thickness for the outer tube's nut slot only, which prints on its side under a bridge |
| `boss_wall` | 6 | Plastic between the base's nut and the outside of the mast's boss |
| `head_af`, `head_t` | 8.2, 3.5 | Custom: bolt head pocket in the knob |
| `knob_d`, `knob_h` | 26, 10 | The knob |

## 8. Troubleshooting

- **The cap or post is too tight, or too loose.** Adjust `thread_slop`:
  up for tight, down for loose. Changing the slop changes the internal
  threads in the base too, so test with a cap before reprinting the base.
- **The cap or post won't start in the base at all.** Check that their
  threads turn the same way. A base printed from version 1.2 or earlier
  has left-hand threads (see the version history): print the cap and
  post with `cap_hand` and `post_hand` set to `left`, or reprint the base.
- **The inner tube binds, or rocks.** Adjust `tube_clear`. A long print
  can bow slightly; if it binds only in places, print with more walls.
- **The inner tube slips under load.** Tighten its knob. If the bolt has
  dented the tube, turn it a little so the bolt bears on fresh plastic.
- **The guide won't slide on the rod, or wobbles.** Adjust
  `rod_clear_collar`. Rod sold as 1/4" is often a little under size.
- **The mast is loose in the base.** Tighten the base's knob. If it's still
  loose, lower `socket_clear` or `rod_clear_base`.
- **A spool turns on the post.** Its core is a loose fit at every height,
  which can happen with a parallel-sided core near 20 mm. Wrap a turn of
  masking tape round the post where the spool sits.
- **The thread snatches.** Raise the ring, and check that the arm points
  straight out over the post and the lower eye is over the post.
- **The lower eye is in the way of a cone.** Swing it aside to change the
  cone. If a tall cone won't clear it, raise `low_eye_h`.
- **A grommet or eyelet is loose.** Set the grommet a little harder, or
  glue it. For a ceramic eyelet, lower `cer_fit` and reprint, or glue it.
- **A ceramic guide doesn't fit its pocket, or its aperture isn't over the
  post.** Measure it and set `gd_w`, `gd_d`, `gd_hole_x`, `gd_ap_x` and
  `gd_ap_z`.
- **A peg is loose in the cap.** Lower `peg_fit`, or glue it.
- **The stand tips.** Add more ballast, or a denser one, or make the base
  larger (`base_d`).

## 9. Version history

- **3.1**: the printed slip-in eye (*slip*) is gone: it would have caused
  more trouble than it saved. The knobs' hardware is a choice
  (`hardware`): M5, #10-24 as in Harbor Freight's SAE assortment or
  with a standard head, #8-32, 1/4-20 (the easiest to find in stainless
  steel), or custom. The knob can be printed turned over, for the bed's
  texture on its face.

- **3.0**: new defaults, from the stand built for Danielle, which prints
  more easily and suits most machines better than the first: a 120 mm
  base for spools and cones up to 95 mm across (a half-pound cone), an
  80 mm cap, a 25 mm outer tube 220 mm long and a 17 mm inner tube 210 mm
  long (both lie straight across a 256 mm bed), a 20 mm ring, and the
  lower eye 160 mm above the base with a #00 grommet. "A larger stand"
  gives the old settings, for 16 oz cones. The grommet's size is now a
  choice (`grommet_size`: #00, #0, #1, #2 or custom), with wider ranges
  for a custom grommet's hole, thickness and counterbore.

- **2.8**: the pegs stand 60 mm out of the cap (`peg_len`), so they're
  cut 70 mm long. Pegs that length, in brass, hold every stack-wound spool
  tried and a Spool Cap with room to spare.

- **2.7**: the ring's arm reaches past the post, by default until the
  ring's outer edge is over the base's edge (`ring_reach`; 0 gives the
  old ring over the post). Both the inner tube's arm and the rod guide's
  follow it.

- **2.6**: the post socket's mouth in the base no longer has a flat step.
  The base prints top-down, and the floor of the relief groove round the
  socket was a flat overhang 1.3 mm wide, which pulled the socket's first
  wall loops in across the hole. The countersink now starts at the
  groove's full width, so the hole narrows at 45° all the way to the
  thread. It removes about 1.3 mm of the socket's 12 mm of thread.

- **2.5**: the peg cap covers the whole post and stands on the base,
  which carries it, instead of hanging on the post's flare; a band at the
  root of the post's straight tip grips it so it won't turn
  (`peg_cap_grip_len`, `peg_cap_grip`; `peg_cap_len` is gone). The inner
  tube's arm is filled in to the tube's flat, so its whole side lies on
  the bed.

- **2.4**: the outer tube's nut slot is 0.4 mm wider and thicker
  (`tube_nut_slack`), with a lead-in at its mouth, and the boss grows to
  match. That slot prints lying on its side, under a bridged roof, and
  printed too tight for an M5 nut that fit the base's and the lower eye's
  upright slots.

- **2.3**: the knob's face is flat on the bed. A chamfer meant for its
  bottom edge had cut a shallow cone out of the whole face, so only the
  ribs touched the bed, and knobs let go of it as they printed.

- **2.2**: the printed slip-in eye (*slip*, was *zigzag*) is now one slot
  right through the eye, slanted 45°, as on the ceramic guides. The 2.1
  zigzag's two half-depth notches didn't line up, so a thread couldn't
  simply slip in.
- **2.1** (partly tested): five styles for each eye, set separately
  (`ring_style`, `low_style`): the printed closed eye, a printed zigzag
  that the thread slips into, a brass grommet, a round ceramic eyelet, or
  a screw-on ceramic slip-in guide. `eye_liner` is replaced; its
  *ceramic* is now *eyelet*.

- **2.0** (partly tested: the mast is new): the printed mast is now two
  printed tubes, one sliding and turning inside the other, in place of the
  dovetail poles and the swivel arm. Loosening one knob lets the ring be
  raised and aimed at once. Both tubes print lying down, strong along
  their length, with a shallow flat underneath. The lower eye moves to a
  collar of its own on the outer tube (or the rod), at a fixed height,
  229 mm (9") above the base by default, clear of an 8" cone, which swings
  aside for a cone change; the drop under the arm is gone. Every lock
  nut's slot now allows for the nut standing on a point (it was 0.65 mm
  short).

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
