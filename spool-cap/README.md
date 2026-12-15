# Spool Cap

A cap that slides onto a spool pin and keeps a spool, or a stack of
bobbins, from walking off the end. A flat flange presses on the end of the
spool; a collar on its outer face carries the bore. The bore runs right
through, so the cap slides along the pin to wherever the spool ends and
grips there by friction: by default, the collar is split into fingers
that spring onto the pin, inside a cowl you hold instead of the fingers.

![The spool cap](images/render_cap.png)

![Printed caps: the default, with its fingers inside the cowl, and a short ribbed cap](images/photo_caps.jpg)

![The default cap holding bobbins on the Thread Stand's peg cap](images/photo_bobbins.jpg)

![A short ribbed cap holding a stack-wound spool](images/photo_spool.jpg)

It was made for the [Thread Stand](../thread-stand/)'s peg cap, whose
3/16" pegs carry stack-wound spools and bobbins; the default cap takes
12 mm of the peg. Where the pin can't spare that, a shorter collar that
grips with ribs takes less, and on a machine's long spool pin a longer
collar holds more firmly and squarer.

## Files

| File | Purpose |
|---|---|
| `spool_cap.scad` | The parametric model (OpenSCAD, no libraries) |
| `stl/spool_cap.stl` | Ready to print, at the default settings: a 3/16" (4.76 mm) pin, a 28 mm flange 2 mm thick, a 10 mm slotted collar with a 3 mm wall, and the cowl |
| `docs/USERS_GUIDE.md` | How it grips, settings, printing and use |
| `images/` | OpenSCAD renders and photos of printed caps |
| `LICENSE` | MIT License |

## Quick start

1. Set `pin_d` to your pin's diameter (measure it with calipers), and
   `flange_d` to something wider than the spool's core. Or print the STL
   as it comes, for 3/16" pins.
2. Print it flange down, as exported. No supports.
3. Slide it onto the pin, flange first, until the flange meets the end of
   the spool. To take it off, pull it by the cowl, not the fingers.

The cap's collar is split into four fingers, each with a bead inside its
tip that springs onto the pin. If it's loose or too tight, change
`grip_fit`. The [User's Guide](docs/USERS_GUIDE.md) covers the three ways
it can grip (sprung fingers, ribs in the bore for a short collar, or a
plain bore) and the rest of the settings.

## Status

Version 1.3. The default cap, with a slotted collar inside a cowl, has
been printed and works well on 3/16" brass rod: it goes on and comes off
snugly, and wobbling it on the rod doesn't flex the fingers anywhere near
enough to break them. (Earlier slotted caps without the cowl broke when
their fingers were pinched to pull them off.) A short ribbed cap printed
too tight at the default `grip_fit` of 0.2, and worked at 0.05. The right
value for ribs depends on your printer and filament, so expect to tune
it.

## Credits and license

Made at the request of Bob Drzyzgula, who set out what it should do:
retain stack-wound spools and bobbins on the Thread Stand's pegs, with a
thin flange and a short collar, and be configurable for the pin, the
flange and the collar's length. The design, the OpenSCAD model, this
README and the User's Guide were written by Claude (Anthropic) at his
direction.

Released under the [MIT License](LICENSE).
