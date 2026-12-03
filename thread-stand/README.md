# Thread Stand

> **Partly tested.** A base, cap, post and a short test pair of poles have
> been printed in PETG, assembled and tried with spools and cones. The base
> printed cleanly; the poles slid loosely at the default dovetail clearance
> but locked firmly; the cap and post fit well. The first base's threads
> came out left-hand against the right-hand cap and post, fixed in version
> 1.3. A 1.2 upper pole and swivel arm have been printed, but not yet
> assembled with their bolt and spring. A base dropped about 30" onto
> concrete, still warm from the printer, lost a piece of the mast boss's
> outer wall over the nut's slot; version 1.5 doubles that wall. The lower
> eye, the eye liners and the peg cap (1.5) have been checked in OpenSCAD
> but not yet printed. Expect the thread, dovetail and rod clearances to
> need tuning for your printer.

A weighted stand for anything from an ordinary spool to a 16 oz cone, with
a guide that leads the thread up and off the top. Thread pulled off the top
of a spool doesn't need the spool to turn, so the spool sits still. It drops
onto a post that tapers in a smooth, concave curve from 20 mm at its foot to
a 5 mm tip, and wedges wherever its core fits.

| Printed mast (the default) | Steel-rod mast |
|---|---|
| ![The stand with its printed mast, a large spool shown as a ghost](images/render_assembly.png) | ![The stand with a steel rod](images/render_assembly_rod.png) |

- **Spools to large cones.** Spools, mini cones and anything else with a
  core from 5 to 20 mm wedge on the post. Larger cones stand on the base's
  flat top, the post keeping them from shifting.
- **A heavy base.** The base is hollow, with ribs inside, and fills through
  a threaded cap underneath with about 250 cm³ of ballast: about 0.4 kg of
  dry sand, or 1.2 kg of steel shot or BBs.
- **A ring the thread runs through.** It's a closed ring, standing upright
  at the end of an arm, over the post. The ring is rounded where
  the thread runs over it, and printed lying flat, so it comes out round.
- **A lower eye.** A second, narrower, horizontal eye hangs on a drop under
  the arm, between the spool and the ring, which keeps the thread from
  twisting as it comes off. It moves with the arm, so it swings aside with
  it when you change a cone.
- **Eyes lined with brass or ceramic, if you like.** Both eyes can be made
  to take a #00 brass grommet (3/16" bore) or a ceramic textile eyelet,
  which wear far better than plastic.
- **Pegs for spools that must turn.** Stack-wound spools and bobbins should
  turn as they unwind, not have the thread pulled off their ends. A cap
  over the post carries 3/16" steel pegs for them, like a machine's spool
  pin, tilted up so the spools stay on: one spool or a few bobbins on each,
  for one thread or several at once.
- **A mast that adjusts.**
  - **Printed:** two 250 mm poles that slide along each other on a
    dovetail, locked by a hand knob. The ring's center sets anywhere from
    about 300 to 460 mm above the table, and a line on the lower pole marks
    how far it can safely extend. The arm swivels on top of the upper pole,
    held by a spring under a knob, so it can be turned toward the machine
    or swung aside; a fixed arm, part of the upper pole, is an option.
  - **Steel rod:** a bought rod, cut to the height that suits your machine,
    with the arm on a collar that slides on it. On a 400 mm rod, the ring
    sets from about 65 to 395 mm.
- **Printed without supports.** Every part has its ceilings at 45° or
  steeper. The base prints upside down; the poles and the rod's collar print
  lying on their sides.
- **Easy on big hands.** The knobs are 26 mm across, and the hardware is
  all M5.

![The peg cap on the post, with a spool and bobbins](images/render_pegs.png)

![Cutaway](images/render_cutaway.png)

## What you need

- The printed parts: base, cap, post and two knobs; either the two poles,
  the swivel arm and a third knob, or the rod's guide and rod cap; and, if
  you want them, the lower eye and its knob, and the peg cap. PETG is
  recommended. Ready-made STLs at the default settings are in
  [`stl/`](stl/). The rod's base, guide and cap are the files named
  `thread_stand_rod_…`, and the upper pole with a fixed arm is
  `thread_stand_pole_upper_fixed.stl`. The base and lower pole are the
  same for either arm.
- Two M5 × 20 hex bolts and two M5 hex nuts.
- For the swivel arm: an M5 × 45 hex bolt, an M5 nylon-insert lock nut,
  and a compression spring about 8 mm across and 15 to 20 mm long that
  fits over an M5 bolt.
- For the lower eye: an M5 × 30 hex bolt and an M5 hex nut.
- For the peg cap: 3/16" steel rod, about 85 mm for each peg.
- To line the eyes, if you choose to: two #00 brass grommets with their
  washers and a #00 setting tool, or two ceramic eyelets.
- Ballast: dry sand, or steel shot or BBs.
- For the rod mast, a steel rod 1/4" (or 6 mm) across: a 36" rod from a
  hardware store, cut down.
- Optionally, stick-on felt or rubber feet, about 10 mm across.

![The printed parts, with the printed mast](images/render_parts.png)

See the [User's Guide](docs/USERS_GUIDE.md) for the settings, printing,
assembly and use.

## Credits and license

Made at the request of Bob Drzyzgula, who set out what it should do: hold
everything from a spool to a 16 oz cone, keep the spool from turning on a
filleted post, and carry ballast behind a
threaded cover. He chose a fully printed mast of two poles on a dovetail,
with the steel rod as an option, and a closed ring standing upright for the
guide. The lower eye, the lined eyes and the pegs for turning spools came
from a commercial stand a sewist friend uses. The design, the OpenSCAD
model, this README and the User's Guide were written by Claude
(Anthropic) at his direction.

Released under the [MIT License](LICENSE).
