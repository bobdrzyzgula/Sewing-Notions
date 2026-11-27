# Thread Stand

> **Untested.** Version 1.0 has been checked in OpenSCAD (every part is a
> clean solid, and the threads, post, adapter and rod fit without
> interference) but has not yet been printed or assembled. Expect the
> thread and rod clearances to need tuning for your printer.

A weighted stand for anything from an ordinary spool to a 16 oz cone, with
a guide that leads the thread up and off the top. Thread pulled off the top
of a spool doesn't need the spool to turn, so the spool sits still. It drops
onto a post that tapers in a smooth, concave curve from 20 mm at its foot to
a 5 mm tip, and wedges wherever its core fits.

![The stand, with a large spool shown as a ghost](images/render_assembly.png)

- **Cores from 5 to 40 mm.** The post takes cores from 5 to 20 mm. A sleeve
  that drops over the post's lower part, the adapter, takes cores from 20
  to 40 mm.
- **A heavy base.** The base is hollow, with ribs inside, and fills through
  a threaded cap underneath with about 250 cm³ of ballast: about 0.4 kg of
  dry sand, or 1.2 kg of steel shot or BBs.
- **An adjustable guide.** The guide is a printed arm on a collar that
  slides on a bought steel rod, locked by a hand knob. Its eye can be set
  anywhere from about 70 to 390 mm above the table, and is rounded where
  the thread runs over it. A slot lets you slip the thread in from the side.
- **Printed without supports.** Every part has its ceilings at 45° or
  steeper. The base prints upside down.
- **Easy on big hands.** The two knobs are 26 mm across, and the hardware
  is all M5.

![Cutaway](images/render_cutaway.png)

## What you need

- The printed parts: base, cap, post, adapter, guide, two knobs and a rod
  cap. PETG is recommended. Ready-made STLs at the default settings are in
  [`stl/`](stl/).
- A steel rod, 1/4" (or 6 mm) across and 400 mm long. A 36" rod from a
  hardware store, cut down, does nicely.
- Two M5 × 20 hex bolts and two M5 hex nuts.
- Ballast: dry sand, or steel shot or BBs.
- Optionally, stick-on felt or rubber feet, about 10 mm across.

![The printed parts](images/render_parts.png)

See the [User's Guide](docs/USERS_GUIDE.md) for the settings, printing,
assembly and use.

## Credits and license

Made at the request of Bob Drzyzgula, who set out what it should do: hold
everything from a spool to a 16 oz cone, keep the spool from turning on a
filleted post, take large cores on an adapter, and carry ballast behind a
threaded cover. He chose the steel rod and the printed eye. The design, the
OpenSCAD model, this README and the User's Guide were written by Claude
(Anthropic) at his direction.

Released under the [MIT License](LICENSE).
