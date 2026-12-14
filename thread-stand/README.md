# Thread Stand

> **Partly tested.** A base, cap, post and a short test pair of the old
> dovetail poles have been printed in PETG, assembled and tried with
> spools and cones; the base, cap and post fit well. The first base's
> threads came out left-hand against the right-hand cap and post, fixed in
> version 1.3. A base dropped about 30" onto concrete, still warm from the
> printer, lost a piece of the mast boss's outer wall over the nut's slot;
> version 1.5 doubled that wall. The telescoping mast and the lower eye's
> collar (2.0), the lower eye and a 20 mm closed ring, and the peg cap
> with brass pegs, have since been printed and assembled, and work; the
> outer tube's nut slot printed tight (more room in 2.4). The peg cap now
> stands on the base (2.5), which hasn't been printed yet, nor have the
> grommet, eyelet, guide and slip eye styles. Expect the thread, tube and
> rod clearances to need tuning for your printer.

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
  at the end of an arm that reaches out past the post, by default to the
  base's edge (`ring_reach`). The ring is rounded where
  the thread runs over it, and printed lying flat, so it comes out round.
- **A lower eye.** A second, narrower, horizontal eye between the spool and
  the ring keeps the thread from twisting as it comes off. It's on a collar
  of its own at a fixed height, 9" above the base, clear of an 8" cone,
  and swings aside when you change a cone.
- **Five kinds of eye.** Each eye can be printed closed, or printed with a
  slanted slot the thread slips into from the side, or made to take a #00
  brass grommet (3/16" bore), a ceramic textile eyelet, or a screw-on
  ceramic slip-in guide. The bought ones wear far better than plastic.
- **Pegs for spools that must turn.** Stack-wound spools and bobbins should
  turn as they unwind, not have the thread pulled off their ends. A cap
  over the post carries 3/16" steel pegs for them, like a machine's spool
  pin, tilted up so the spools stay on: one spool or a few bobbins on each,
  for one thread or several at once. A [Spool Cap](../spool-cap/) slid on
  each peg keeps its spool or bobbins from walking off the end.
- **A mast that adjusts.**
  - **Printed:** two printed tubes, one sliding and turning inside the
    other, locked by a hand knob. Loosen it, and the ring can be raised
    and aimed toward the machine at once. The ring's center sets anywhere
    from about 330 to 490 mm above the table, and a line on the inner tube
    marks how far it can safely extend.
  - **Steel rod:** a bought rod, cut to the height that suits your machine,
    with the arm on a collar that slides on it. On a 400 mm rod, the ring
    sets from about 65 to 395 mm.
- **Printed without supports.** Every part has its ceilings at 45° or
  steeper. The base prints upside down; the tubes and the rod's guide print
  lying down, so they're strong along their length.
- **Easy on big hands.** The knobs are 26 mm across, and the hardware is
  all M5.

![The peg cap on the post, with a spool and bobbins](images/render_pegs.png)

![Cutaway](images/render_cutaway.png)

## What you need

- The printed parts: base, cap, post, three knobs and the lower eye;
  either the outer and inner tubes, or the rod's guide and rod cap; and,
  if you want it, the peg cap. PETG is recommended. Ready-made STLs at the
  default settings are in [`stl/`](stl/); the rod's base, guide, lower eye
  and cap are the files named `thread_stand_rod_…`.
- Three M5 × 20 hex bolts and three M5 hex nuts.
- For the peg cap: 3/16" steel or brass rod, about 85 mm for each peg.
- For eyes of bought parts, if you choose them: #00 brass grommets with
  their washers and a #00 setting tool; ceramic eyelets; or ceramic
  slip-in guides, each with an M4 screw and nut.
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
threaded cover. He chose a closed ring standing upright for the guide and
a fully printed mast, with the steel rod as an option: first two poles on
a dovetail, then a telescoping mast of two printed tubes, so that the ring
and the lower eye each turn about their own half. The lower eye, the lined
eyes and the pegs for turning spools came from a commercial stand a sewist
friend uses. The design, the OpenSCAD
model, this README and the User's Guide were written by Claude
(Anthropic) at his direction.

Released under the [MIT License](LICENSE).
