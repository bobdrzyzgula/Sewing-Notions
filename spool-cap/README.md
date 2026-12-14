# Spool Cap

A cap that slides onto a spool pin and keeps a spool, or a stack of
bobbins, from walking off the end. A flat flange presses on the end of the
spool; a collar on its outer face carries the bore. The bore runs right
through, so the cap slides along the pin to wherever the spool ends and
grips there by friction.

![The spool cap](images/render_cap.png)

It was made for the [Thread Stand](../thread-stand/)'s peg cap, whose
3/16" pegs carry stack-wound spools and bobbins. There, a thin flange and
a short collar take as little of the peg as possible: the default cap
takes 5.6 mm. On a sewing machine with a longer spool pin, a longer collar
holds more firmly and squarer.

## Files

| File | Purpose |
|---|---|
| `spool_cap.scad` | The parametric model (OpenSCAD, no libraries) |
| `stl/spool_cap.stl` | Ready to print, at the default settings: a 3/16" (4.76 mm) pin, a 28 mm flange 1.6 mm thick, a 4 mm collar, a ribbed bore |
| `docs/USERS_GUIDE.md` | How it grips, settings, printing and use |
| `images/` | OpenSCAD renders |
| `LICENSE` | MIT License |

## Quick start

1. Set `pin_d` to your pin's diameter (measure it with calipers), and
   `flange_d` to something wider than the spool's core. Or print the STL
   as it comes, for 3/16" pins.
2. Print it flange down, as exported. No supports.
3. Slide it onto the pin, flange first, until the flange meets the end of
   the spool.

The cap grips with small ribs inside the bore, which press against the
pin. If it's loose or too tight, change `grip_fit`. The
[User's Guide](docs/USERS_GUIDE.md) covers the three ways it can grip
(ribs, a plain bore, or a slotted collar for long collars) and the rest of
the settings.

## Status

Version 1.0. Checked in OpenSCAD (the bore against pins of several sizes,
in each grip style); not yet printed.

## Credits and license

Made at the request of Bob Drzyzgula, who set out what it should do:
retain stack-wound spools and bobbins on the Thread Stand's pegs, with a
thin flange and a short collar, and be configurable for the pin, the
flange and the collar's length. The design, the OpenSCAD model, this
README and the User's Guide were written by Claude (Anthropic) at his
direction.

Released under the [MIT License](LICENSE).
