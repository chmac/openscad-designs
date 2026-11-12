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

A low wall runs round the sides and back, 20 mm above the middle of the
floor, a little below the eggs' ends. It's cut down to the lip's height at
the front, so you can get your fingers round the front egg and roll it up
over the lip; from there one smooth curve takes it up into the front tower. Above the low wall the sides are open, so you can get at the
eggs.

Three slim towers stand along each side wall, as thick as the wall: at the
front and back of its straight part, and halfway between. The low wall
curves up into each tower, front and back, in a smooth fillet that meets
the tower where its top starts to flare in over the edge of the lane, at 60
degrees, above the eggs. The fillets brace the towers. A flat bar across the
top joins each pair of towers. Each bar end sits in a pocket in the top of
its tower, flush with the top, so from outside it's hidden behind the tower.
A pin stands in each pocket: the bar's holes press onto the pins, and the
part of each pin above the bar drops into a socket under the matching tower
of the unit above. The sockets reach in under the wall, into the floor, so
the towers can be thin at the bottom; their flared tops carry the pockets
and pins. The sockets are 1 mm bigger than the pins, with chamfered mouths,
so units seat easily. Any unit stacks on any other.

Seen from above, the back end is a semicircle and the front corners are
well rounded. Rounded ends reach further into the bed's corners than square
ones, so the unit can be longer. By default it's 72 × 320 × 63 mm and holds 6
eggs up to 62 × 46 mm. The towers and their fillets stay on the straight,
full-height part of the side walls, before the back curves in.

Doors or shutters to mark which unit's eggs to eat next are planned for a
later version.

## Printing

Each unit is a base and three bars.

- **Base**: as modelled, flat bottom on the bed, turned 45 degrees in the
  slicer so it lies along the bed's diagonal. The floor is solid, from 3 mm
  thick at the front to about 14 mm at the back (along the middle; about
  3 mm more at the walls), so the slicer's infill setting decides how much
  plastic it takes. Its rise towards the walls is built in 0.2 mm steps,
  about a layer high. The fillets stand on the low wall, the towers' tops
  flare inwards at 60 degrees, and the sockets open onto the bed, so nothing
  needs support.
- **Bars**: flat. The holes are 0.1 mm smaller than the pins, for a press
  fit. Printed holes usually come out a little small anyway, so test one and
  adjust `bar_hole_fit`; a drop of glue fixes one that's loose.

## Usage

Open `egg-tray.scad` in OpenSCAD, edit the parameters at the top, F5 to
preview, F6 to render. Or from the command line:

```sh
make        # exports stl/egg-tray_base.stl and stl/egg-tray_bar.stl (needs the openscad CLI)
make dist   # bundles lib/ into dist/egg-tray.scad (needs uv)
```

## Parameters

| Parameter | Meaning |
| --- | --- |
| `part` | Which part to show: `base`, `bar`, or `assembly` (a stack with the bars fitted) |
| `egg_length` | Longest egg to fit, tip to tip, mm |
| `egg_diameter` | Fattest egg to fit, across its widest part, mm |
| `length` | Front to back, mm; 0 makes it as long as fits diagonally on the bed |
| `lane_clearance` | Extra lane width over `egg_length`, mm; small enough that an egg can't turn in the lane |
| `slope_angle` | How steeply the floor falls towards the front, degrees |
| `cross_slope_angle` | How steeply the floor rises towards the walls all the way round, over half the lane's width; keeps eggs centred and slows them at the front, degrees |
| `front_corner_radius` | Rounds the front corners, seen from above, mm; rounder lets the unit be longer |
| `headroom` | Between the top of an egg rolled up onto the front lip and the floor of the unit above, mm |
| `wall_thickness` | mm |
| `side_wall_height` | Low wall round the sides and back, above the middle of the floor, mm |
| `floor_thickness` | At the front, where the floor is thinnest, mm |
| `front_lip_height` | Front lip, above the floor, mm |
| `cutaway_length` | How far back from the front the side walls are cut down to the lip's height, before they curve up into the front tower, mm |
| `front_curve_length` | Front to back, of the curve from the cutaway up into the front tower; sets where the front tower stands, mm |
| `floor_slot_width` | Slot down the middle of the floor, mm; 0 for none |
| `floor_slot_inset` | From the inside of the front and back walls to the slot's ends, mm |
| `floor_step` | Height of the steps the floor's rise towards the walls is built in, mm; about a layer height |
| `tower_length` | Tower, front to back, mm |
| `tower_out` | How far a tower sticks out from the outside of the wall, mm; the wall's thickness plus this is the tower's. Raise it if the towers are too flexible |
| `tower_reach` | How far a tower's top flares in over the lane from the inside of the wall, mm |
| `tower_flare_angle` | Slope of the underside of a tower's flared top, degrees from horizontal |
| `tower_band` | Height of the flare's straight inside face, below the bar's pocket, mm |
| `pin_diameter` | Pin in each tower's pocket, mm |
| `key_height` | How far a pin sticks up above its bar, into the socket of the unit above, including the chamfer, mm |
| `pin_chamfer` | 45 degree chamfer round the pin's top, to guide it into its socket, mm |
| `pin_clearance` | Added to the pin's diameter and to `key_height` for its socket, so it drops in loosely, mm |
| `socket_chamfer` | 45 degree chamfer round the socket's mouth, which takes out first-layer squish and guides the pin in, mm |
| `bar_thickness` | mm; also the depth of the pockets in the towers' tops |
| `bar_width` | mm |
| `bar_clearance` | Added to `bar_width` for the pockets, mm |
| `bar_hole_fit` | Added to `pin_diameter` for the bar's holes, mm; negative for a press fit |
| `bed_size`, `bed_height` | Printer's build volume, mm (X2D: 256 × 256 × 260) |
| `bed_margin` | Kept clear round the part on the bed, mm |
| `preview_stack` | Units shown stacked in the assembly, to check the fit |
| `show_eggs` | Draw ghost eggs in the F5 preview, to check the fit; never exported |
