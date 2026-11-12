# Egg tray

A stackable egg dispenser, written in [OpenSCAD](https://openscad.org/). Each
unit is one lane, as long as fits diagonally on the print bed (Bambu Lab X2D
by default), and holds one day's eggs. Eggs lie on their sides across the
lane and roll forwards down a gently sloping floor to a lip at the front.
You load them from the front.

The floor also rises towards the walls all the way round, like a shallow
dish: across the width that keeps the eggs centred, round the back it
follows the curve, and at the front it rises gently over the last 33 mm,
slowing the eggs before they reach the lip.

The walls rise to the full height, stepping inwards 5 mm near the top in a
gentle S-curve that ends upright again, so the teeth along the top carry
straight on from the wall. The
side walls are cut down to the lip's height at the front, so you can get
your fingers round the front egg and roll it up over the lip, then curve
smoothly back up to the full height.

A row of teeth runs along the top of each side wall: seen from the side,
trapezoids with sloping sides. Matching notches in the underside of the
floor take the teeth of the unit below, so a unit on top holds the walls of
the one under it in place. Each notch is 0.5 mm bigger than its tooth all
round, and its mouth has a 1.5 mm chamfer along both long sides; with the
teeth's sloping ends, that guides the unit above into place. The
walls' S-curve puts the teeth over solid floor in the unit above, where
there's room for the notches. Any unit stacks on any other.

Seen from above, the back end is a semicircle and the front corners are
well rounded. Rounded ends reach further into the bed's corners than square
ones, so the unit can be longer. By default it's 72 × 320 × 63 mm (67 mm to
the tops of the teeth) and holds 6 eggs up to 62 × 46 mm. The top of the
lane is narrower than an egg is long, so eggs go in from the front, not the
top.

Doors or shutters to mark which unit's eggs to eat next are planned for a
later version.

## Printing

Print it as modelled, flat bottom on the bed, with no supports, turned 45
degrees in the slicer so it lies along the bed's diagonal. The floor is
solid, from 3 mm thick at the front to about 14 mm at the back (along the
middle; about 3 mm more at the walls), so the slicer's infill setting
decides how much plastic it takes. Its rise towards the walls is built in
0.2 mm steps, about a layer high. The walls' S-curve is never more than
20 degrees off upright, and the notches open onto the bed with sloping
sides and chamfered mouths, so nothing needs support. Both edges of the
walls' top have a small chamfer all the way round: along the teeth, down
the front curve, along the lip and round the back. It's built in 0.2 mm
steps, about a layer high.

## Usage

Open `egg-tray.scad` in OpenSCAD, edit the parameters at the top, F5 to
preview, F6 to render. Or from the command line:

```sh
make        # exports stl/egg-tray.stl (needs the openscad CLI)
make dist   # bundles lib/ into dist/egg-tray.scad (needs uv)
```

## Parameters

| Parameter | Meaning |
| --- | --- |
| `egg_length` | Longest egg to fit, tip to tip, mm |
| `egg_diameter` | Fattest egg to fit, across its widest part, mm |
| `length` | Front to back, mm; 0 makes it as long as fits diagonally on the bed |
| `lane_clearance` | Extra lane width over `egg_length`, mm; small enough that an egg can't turn in the lane |
| `slope_angle` | How steeply the floor falls towards the front, degrees |
| `cross_slope_angle` | How steeply the floor rises towards the walls all the way round, over half the lane's width; keeps eggs centred and slows them at the front, degrees |
| `front_corner_radius` | Rounds the front corners, seen from above, mm; rounder lets the unit be longer |
| `headroom` | Between the top of an egg rolled up onto the front lip and the floor of the unit above, mm |
| `wall_thickness` | mm |
| `wall_lean` | How far the walls step inwards near the top, in an S-curve that ends upright, mm |
| `wall_lean_angle` | The walls' slope at the steepest part of the S-curve, degrees from horizontal; lower makes the curve shorter and sharper |
| `wall_top_straight` | Upright wall above the S-curve, under the teeth, mm |
| `floor_thickness` | At the front, where the floor is thinnest, mm |
| `front_lip_height` | Front lip, above the floor, mm |
| `cutaway_length` | How far back from the front the side walls are cut down to the lip's height, mm |
| `front_curve_length` | Front to back, of the curve from the cutaway back up to the full height, mm |
| `floor_slot_width` | Slot down the middle of the floor, mm; 0 for none |
| `floor_slot_inset` | From the inside of the front and back walls to the slot's ends, mm |
| `floor_step` | Height of the steps the floor's rise towards the walls is built in, mm; about a layer height |
| `tooth_base_length` | Tooth, front to back, at its base, mm |
| `tooth_top_length` | Tooth, front to back, across its flat top, mm |
| `tooth_height` | mm |
| `tooth_gap` | Flat wall top between teeth, at their bases, mm |
| `tooth_end_margin` | Flat wall top before the first tooth and after the last, mm |
| `tooth_clearance` | Gap all round between a tooth and its notch, so units seat easily, mm |
| `notch_chamfer` | 45 degree chamfer along both long sides of each notch's mouth, to guide the teeth in, mm |
| `top_chamfer` | Chamfers both edges of the walls' top all the way round, mm |
| `chamfer_step` | Height of the steps the top chamfer is built in, mm; about a layer height |
| `bed_size`, `bed_height` | Printer's build volume, mm (X2D: 256 × 256 × 260) |
| `bed_margin` | Kept clear round the part on the bed, mm |
| `preview_stack` | Units shown stacked, to check the fit; `make` always exports one |
| `show_eggs` | Draw ghost eggs in the F5 preview, to check the fit; never exported |
