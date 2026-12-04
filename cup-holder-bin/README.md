# cup-holder-bin

A small round bin for a car cup holder (sized for a 2019 VW Caddy). The lower
section drops into the cup holder and sits snugly on its taper; above the rim
the wall flares out to a taller, wider upper section. A lid with a funnel down
to a hole sits on top: drop things in through the hole, lift the lid off to
empty it. The lid's lip stands out a little past the wall to hide the seam.

The bin prints upright, bottom on the bed; the lid prints upside down, top face
on the bed. Neither needs supports. PETG or ASA will cope with a hot car better
than PLA.

## Fitting

The lower section's sizes come from an insert for this cup holder that's known
to fit, measured from its STL (just the round part; the cup holder also has a
smaller middle hole that the bin ignores). It has no fins: it sits on the floor
and fills the taper snugly. If it's too tight, raise `fit_clearance`.

The lower section carries on at the same taper `rise_above_rim` above the top
of the cup holder before the flare starts, so the flare can't land on the rim
and hold the bin up off the floor.

To check the fit before printing the whole bin, print `part = "test"`: the
lower section alone, up to the rim, with a thin wall and no floor. It takes a
fraction of the time and filament.

## Usage

Open `cup_holder_bin.scad` in OpenSCAD, edit the parameters at the top, F5 to
preview, F6 to render. Set `part` to `bin`, `lid`, `test` or `assembly`. Or
from the command line:

```sh
make        # exports stl/cup_holder_bin_{bin,lid,test}.stl (needs the openscad CLI)
make dist   # bundles lib/ into dist/cup_holder_bin.scad (needs uv)
```

## Parameters

| Parameter | Meaning |
| --- | --- |
| `part` | `bin`, `lid`, `test` or `assembly` (bin with the lid on) |
| `show_holder` | Show a see-through cup holder around the bin in preview |
| `holder_depth` | mm, cup holder floor to rim |
| `holder_bottom_diameter` | mm, inside the cup holder at its floor |
| `holder_top_diameter` | mm, inside the cup holder at its rim |
| `other_gap_bottom` | mm, preview only: from the centre of the bin's hole to the nearest wall of the other main hole, at the floor |
| `other_gap_top` | mm, preview only: the same at the rim |
| `middle_offset` | mm, preview only: from the centre of the bin's hole to the centre of the middle hole |
| `middle_floor_height` | mm, preview only: the middle hole's floor, above the main holes' floor |
| `middle_bottom_diameter` | mm, preview only: the middle hole at its floor |
| `middle_top_diameter` | mm, preview only: the middle hole at the rim |
| `bottom_chamfer` | mm, 45 degree chamfer round the bin's bottom edge |
| `fit_clearance` | mm, makes the lower section this much smaller all round than the cup holder |
| `rise_above_rim` | mm, how far the lower section carries on above the rim before the flare |
| `flare_out` | mm, how far the upper section stands out past the lower section, all round |
| `upper_height` | mm, height of the straight-sided upper section, above the flare |
| `flare_angle` | degrees from horizontal, the slope out to the upper section; 40 or more |
| `flare_fillet` | mm, radius rounding both bends of the flare; 0 leaves them sharp |
| `wall_thickness` | mm, the bin's wall |
| `floor_thickness` | mm, the bin's floor |
| `floor_fillet` | mm, radius where the floor curves up into the wall, inside; 0 leaves a sharp corner |
| `rim_chamfer` | mm, 45 degree chamfer round the inside of the bin's top edge, guides the lid on |
| `test_wall_thickness` | mm, the test ring's wall |
| `lid_thickness` | mm, the lid's flat lip that sits on the bin's wall |
| `lid_overhang` | mm, how far the lid's lip stands out past the bin's wall, all round |
| `lid_edge_chamfer` | mm, 45 degree chamfer round the lid's top outer edge |
| `lid_wall_thickness` | mm, the lid's skirt and funnel |
| `skirt_height` | mm, how far the lid's skirt reaches down inside the bin |
| `skirt_clearance` | mm, gap between the skirt and the bin's wall, per side |
| `skirt_chamfer` | mm, 45 degree chamfer round the outside of the skirt's bottom edge, guides the lid on |
| `hole_diameter` | mm, the hole at the bottom of the funnel |
| `funnel_angle` | degrees from horizontal, the slope of the funnel; 40 or more |
