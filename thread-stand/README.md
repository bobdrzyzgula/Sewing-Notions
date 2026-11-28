# Thread Stand

> **Partly tested.** A version 1.1 base, post and adapter and a short test
> pair of poles have been printed in PETG and assembled. The base printed
> cleanly; the poles slid loosely at the default dovetail clearance but
> locked firmly. That print found two faults, fixed in version 1.3: the
> base's threads came out left-hand, against the right-hand cap and post,
> and the adapter sat 1.5 mm below the post's foot. The fixes and the
> swivel arm (version 1.2) have been checked in OpenSCAD but not yet
> printed. Expect the thread, dovetail and rod clearances to need
> tuning for your printer.

A weighted stand for anything from an ordinary spool to a 16 oz cone, with
a guide that leads the thread up and off the top. Thread pulled off the top
of a spool doesn't need the spool to turn, so the spool sits still. It drops
onto a post that tapers in a smooth, concave curve from 20 mm at its foot to
a 5 mm tip, and wedges wherever its core fits.

| Printed mast (the default) | Steel-rod mast |
|---|---|
| ![The stand with its printed mast, a large spool shown as a ghost](images/render_assembly.png) | ![The stand with a steel rod](images/render_assembly_rod.png) |

- **Cores from 5 to 40 mm.** The post takes cores from 5 to 20 mm. A sleeve
  that drops over the post's lower part, the adapter, takes cores from 20
  to 40 mm.
- **A heavy base.** The base is hollow, with ribs inside, and fills through
  a threaded cap underneath with about 250 cm³ of ballast: about 0.4 kg of
  dry sand, or 1.2 kg of steel shot or BBs.
- **A ring the thread runs through.** It's a closed ring, standing upright
  at the end of an arm, over the post. The ring is rounded where
  the thread runs over it, and printed lying flat, so it comes out round.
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

![Cutaway](images/render_cutaway.png)

## What you need

- The printed parts: base, cap, post, adapter and two knobs; and either the
  two poles, the swivel arm and a third knob, or the rod's guide and rod
  cap. PETG is recommended. Ready-made STLs at the default settings are in
  [`stl/`](stl/). The rod's base, guide and cap are the files named
  `thread_stand_rod_…`, and the upper pole with a fixed arm is
  `thread_stand_pole_upper_fixed.stl`. The base and lower pole are the
  same for either arm.
- Two M5 × 20 hex bolts and two M5 hex nuts.
- For the swivel arm: an M5 × 45 hex bolt, an M5 nylon-insert lock nut,
  and a compression spring about 8 mm across and 15 to 20 mm long that
  fits over an M5 bolt.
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
filleted post, take large cores on an adapter, and carry ballast behind a
threaded cover. He chose a fully printed mast of two poles on a dovetail,
with the steel rod as an option, and a closed ring standing upright for the
guide. The design, the OpenSCAD model, this README and the User's Guide
were written by Claude (Anthropic) at his direction.

Released under the [MIT License](LICENSE).
