# Egg tray

A stackable egg dispenser, written in [OpenSCAD](https://openscad.org/). Each
unit is one lane, as long as fits diagonally on the print bed (Bambu Lab X2D
by default), and holds one day's eggs. Eggs lie on their sides across the
lane and roll forwards down a gently sloping floor to a lip at the front.
You load them from the front. There are two versions, compact and bigger
(see "Versions" below); they stack on each other.

The floor also rises towards the walls all the way round, like a shallow
dish: across the width that keeps the eggs centred, round the back it
follows the curve, and at the front it rises gently over the last 33 mm
(36 mm in the bigger version), slowing the eggs before they reach the lip.

The walls rise to the full height, stepping inwards 5 mm near the top in a
gentle S-curve that ends upright again, so the teeth along the top carry
straight on from the wall. The
side walls are cut down to the lip's height at the front, so you can get
your fingers round the front egg and roll it up over the lip, then curve
smoothly back up to the full height.

A row of teeth runs along the top of each side wall: seen from the side,
trapezoids with sloping sides. Matching notches in the underside of the
floor take the teeth of the unit below, so a unit on top holds the walls of
the one under it in place. Each notch is 0.5 mm wider than its tooth on
each side and 0.5 mm deeper, and its mouth has a 1.5 mm chamfer along both
long sides; with the teeth's sloping ends, that guides the unit above into
place. The exact positions are under "Stacking spec" below. The
walls' S-curve puts the teeth over solid floor in the unit above, where
there's room for the notches. Any unit stacks on any other.

Seen from above, the back end is a semicircle and the front corners are
well rounded. Rounded ends reach further into the bed's corners than square
ones, so the unit can be longer. The compact version is 72 × 320 × 63 mm
(67 mm to the tops of the teeth) and holds 6 eggs up to 62 × 46 mm. The top
of the lane is narrower than an egg is long, so eggs go in from the front,
not the top.

## Versions

Each version is its own file, so a version you've printed stays exactly as
it was. Both have the same stacking interface (see "Stacking spec" below),
so either stacks on the other, and their fronts line up.

| | Compact | Bigger |
| --- | --- | --- |
| File | `egg-tray-compact.scad` | `egg-tray-bigger.scad` |
| Size | 72 × 320 × 63 mm (67 to the teeth's tops) | 77 × 328 × 63 mm (67 to the teeth's tops) |
| Lane width | 67 mm | 72 mm |
| Front corners | 30 mm radius | 38 mm radius, almost a semicircle |
| Walls step in | 5 mm, steepest at 70 degrees | 7.5 mm, steepest at 60 degrees |
| Eggs | 6 up to 62 × 46 mm, or 7 up to about 44.6 mm across | 6 up to 62 × 46 mm, or 7 up to about 45.9 mm across |
| Clear of the bed's edge | 3 mm | 0.5 mm |
| Gate | Yes | None |
| Bottom edge | Square | 0.8 mm chamfer, and a 3 mm flat cut across the back |

The bigger version is for long eggs that stick on the walls:

- **Wider lane**: 5 mm wider, so the ends of long eggs clear the walls. The
  teeth have to stay where the stacking spec puts them, so the walls step
  in 7.5 mm near the top instead of 5. The S-curve is sharper, at 60 degrees
  from horizontal, so it's short enough to stay clear of the ends of the
  back eggs, which sit highest: the biggest eggs' ends have about 3 mm to
  spare there.
- **Longer**: 8 mm longer, so 7 smaller eggs fit more easily. It comes
  within 0.5 mm of the bed's edges instead of 3 mm, and its front corners are
  rounder, which lets it reach further into the bed's corners. The wider lane
  costs about 3.5 mm of that.
- **Bottom chamfer**: a 0.8 mm chamfer round the outside of the bottom edge.
  The first layer is squashed onto the bed and spreads a little; without the
  chamfer it sticks out past the walls and can peel off in strings.
- **Back cut**: a flat 45 degree cut across the bottom of the back, 3 mm
  high and deep, about 30 mm wide. It's there to tell these units apart
  from the first nine bigger ones printed, which have neither the cut nor
  the bottom chamfer. Set `bottom_chamfer` and `back_cut` to 0 to print
  more like those.

Units of the two versions are the same height, so side by side their rows
line up, but the bigger ones are 5 mm wider. The bigger version has no gate; something
freestanding on the shelf in front of the stack can close the fronts
instead.

## Stacking spec

A standard for stacking: any part that meets it fits any other. A lower
part has teeth on top; an upper part has notches underneath. They don't
have to be the same size or shape. Two parts mate (the upper sits on the
lower and is held in place) if each meets its criteria below and the pair
meets the pair criteria. All sizes are in mm. Both versions of this unit
meet the standard as both a lower and an upper part, so each stacks on
itself and on the other.

### Reference frame

Each part has an interface origin, a centreline through it and a mating
plane: its top for a lower part, its underside for an upper part.

- **x**: across, square to the centreline, from the centreline.
- **y**: along the centreline, from the origin.
- **z**: up, square to the mating plane, from the mating plane.

The parts are mated when their origins, centrelines and mating planes
coincide. The standard is symmetric left to right and front to back, so
either part can be turned 180 degrees.

- **Rails**: two strips, one each side, from x = 28.5 to 30.9 and from
  x = −28.5 to −30.9 (each 2.4 wide, centred at ±29.7, so 59.4 apart).
  Every x below is given for one side; the other side is its mirror image.
- **Positions**: y = −90, −60, −30, 0, 30, 60 and 90 (seven, 30 apart). Teeth
  and notches go only at these positions, on the rails.

### The nominal shapes

**Tooth**: centred on a rail and a position. 2.4 wide (the rail's width),
standing from z = 0 to 4. Front to back it's 16 long at z = 0 and 8 long at
z = 4, its ends sloping straight between, at 45 degrees.

**Notch**: centred on a rail and a position. 3.4 wide (x = 28.0 to 31.4),
from z = 0 up to 4.5. Front to back it's 16.2 long at z = 0 and 9 long at
z = 4.5, its ends sloping straight between.

### Lower part (teeth on top)

1. Nothing rises above z = 0 except teeth.
2. Teeth are only at positions on the rails. It may leave out any of them.
3. Each tooth lies inside the nominal tooth, and each of its faces is no
   more than 0.2 inside the nominal one (measured along x for the sides,
   along y for the ends, along z for the top). Its edges may be chamfered
   or rounded up to 0.6.
4. The rails' tops are flat at z = 0, to within 0.1, wherever the upper part
   rests on them (see pair criterion 10). Their edges may be chamfered or
   rounded up to 0.6.

### Upper part (notches underneath)

5. Nothing reaches below z = 0.
6. No part of it is inside the nominal notch at any position on either
   rail. Wherever it's over one, that space is its notch there, so it
   clears any tooth the lower part has at that position.
7. Each face of each notch is no more than 0.2 outside the nominal one
   (measured along x for the sides, along y for the ends, along z for the
   top). The one exception: the mouth may be chamfered at 45 degrees along
   both long sides, up to 1.5, only within the notch's length at z = 0.
   The ends aren't chamfered.
8. Over the rails, its underside is flat at z = 0, to within 0.1, apart
   from the notches and their mouth chamfers.

### Pair criteria

9. At least one tooth on each rail has a whole notch over it (not cut off
    by the edge of the upper part), so the parts locate both ways and can't
    turn.
10. On each rail, the lower part's flat rail top and the upper part's flat
    underside meet over at least 10 of the rail's length in all.
11. The upper part's centre of mass, loaded as it will be used, lies over
    the area between the contact on the two rails, so it can't tip.

### The fit

With these criteria, a tooth in its notch has:

| | Nominal tooth and notch | Smallest tooth, biggest notch |
| --- | --- | --- |
| Each side | 0.5 | 0.9 |
| Over the top | 0.5 | 0.9 |
| Each end, at z = 0 | 0.1 | 0.5 |
| Each end, at z = 4 | 0.9 | 1.3 |

So the teeth locate the upper part front to back to within 0.1 to 0.5,
and across to within 0.5 to 0.9.

### This unit

As a lower part: seven teeth on each rail, at every position, exactly the
nominal tooth, with a 0.6 chamfer along both long edges like the rest of
the wall's top. The rails are the tops of the side walls, flat between the
teeth across the middle 1.2 of their width, from y = −111.05 to 111.05;
behind that, the top carries on round the back in a semicircle at z = 0.
Nothing else rises above z = 0.

As an upper part: its underside is flat at z = 0 all over, apart from the
notches and the floor slot (15 wide, on the centreline, clear of the
rails). In the bigger version, the outside edge of the underside is also
chamfered, clear of the rails. A notch at every position on each rail, exactly the nominal notch,
with the full 1.5 mouth chamfer. Between notches the underside meets the
rails over 13.8 at a time.

The origin is the middle tooth's centre, 173.05 back from the front of the
unit. The top mating plane is the top of the walls; the bottom mating plane
is the underside, 63 below it, with its origin directly below the top one,
at the middle notch's centre. The centreline runs down the middle of the
unit, front to back.

The bigger version is the same, except: the rails are flat from
y = −111.05 to 116.55 before the top curves round the back, and the bottom
mating plane is 63 below the top one, as in the compact version.

## Side wall holes

A lattice of diamond-shaped holes runs along the straight part of each side
wall, all the way up into the narrow top section where the compact
version's gate bars sit, so the gate can hook into it; the holes also let
you get at the eggs. The
diamonds are 6 mm wide and about 10 mm tall, every edge at 60 degrees so
they print cleanly, with 2 mm of wall between them, in offset rows that
nest together. They fill the band from 3 mm above the floor up to 3 mm
below the top of the walls: six rows at the front, fewer towards the back,
where the floor is higher.

## Gate

The compact version only. Each unit has a gate that closes its front, so the closed units are the
eggs for later and the open one is the eggs for now. Seen from above it's a
U. Its front is a bar across the front of the unit, just in front of it,
from just above the lip's height to just below the top of the walls, so
the whole front is closed.

An arm runs back along the top of each side, 100 mm from the front: two
bars, one either side of the narrow top of the wall, following its
profile. In front of the side wall the arm is solid, and narrows as it
comes forward, about 10 mm in front of the full-height wall, to the wall's
own thickness. That narrow part stands where the wall would be, following
its profile, straight on to the front bar, and comes down to the lip's
height: it rests on the cut-down side wall, which stops the gate tipping
forwards. The solid part's back follows the wall's front curve, 0.3 mm off
it, which stops the gate going on too far and ties the two bars together
so they grip the wall. For now the sides run straight to the front bar
rather than following the rounded front corners. The
outer bar sits in the step the walls' S-curve makes, so nothing sticks out
past the unit's sides. Both bars follow the S-curve, which hooks the gate
on, and two diamond pegs on each outer bar drop into the lattice's holes,
so it can't slide off when you tip the unit forwards. The pegs are the
holes' own diamonds, 0.3 mm smaller all round so they seat easily rather
than pressing in, and reach 1.2 mm into the wall, with a chamfer round the
tip so they ride over the wall as the gate slides on. They go in the row
of holes nearest the middle of the bar's height, as far apart along it as
they go (by default about 74 and 91 mm back, 52 mm up). To take the gate
off, ease the outer bars outwards and slide it forwards. No part of the gate is anywhere the unit is;
there's 0.3 mm between them everywhere. It slides on from the front, which
works with units stacked and packed side by side. Its front is solid, so
you can cut a label into it (`gate_label`): 0.6 mm deep by default, or set
`gate_label_depth` to `gate_thickness` to cut the letters right through,
which loses the middles of letters like O and A.

## Printing

Each compact unit is the unit itself and a gate; a bigger unit is just
the unit. Print the gate front face down,
its arms standing up (`make` exports it that way round), so the label is
cut into the smooth bottom face and the bars' S-curve is built straight up.
The arms widen behind the narrow front part in 0.2 mm steps, 60 degrees
from the bed. The pegs' lower edges are the only steeper overhang, 30
degrees from the bed but only about 1.5 mm proud of the bar. Print the unit as modelled,
flat bottom on the bed, with no supports, turned 45
degrees in the slicer so it lies along the bed's diagonal. The floor is
solid, from 3 mm thick at the front to about 14 mm at the back in the
compact version, 15 mm in the bigger one (along the middle; about 3 mm more
at the walls), so the slicer's infill setting
decides how much plastic it takes. Its top is a smooth slope, which
prints as faint layer steps; finer layers make them smaller. The walls' S-curve is never more than
20 degrees off upright (30 in the bigger version), and the notches open onto the bed with sloping
sides and chamfered mouths, so nothing needs support. Both edges of the
walls' top have a small chamfer all the way round: along the teeth, down
the front curve, along the lip and round the back. It's built in 0.2 mm
steps, about a layer high. In the bigger version the outside of the bottom
edge has a 0.8 mm chamfer too, and the back a 3 mm flat cut, both at 45
degrees, so they print without support. If the bottom edge still peels,
try the slicer's elephant foot compensation (about 0.15 mm).

## Usage

Open `egg-tray-compact.scad` or `egg-tray-bigger.scad` in OpenSCAD, edit
the parameters at the top, F5 to preview, F6 to render. Set `part` to `unit`
(or, in the compact version, `gate`) to export each part on its own for
printing. Or from the command line:

```sh
make        # exports stl/egg-tray-compact.stl, stl/egg-tray-compact_gate.stl
            # and stl/egg-tray-bigger.stl (needs the openscad CLI)
make dist   # bundles lib/ into dist/ (needs uv)
```

## Parameters

Both versions have the same parameters, except where noted.

| Parameter | Meaning |
| --- | --- |
| `part` | Which part to show: `unit`, `gate` (compact only; front face down, for printing), or `assembly` (stacked; with the gate fitted in the compact version) |
| `egg_length` | Longest egg to fit, tip to tip, mm |
| `egg_diameter` | Fattest egg to fit, across its widest part, mm |
| `length` | Front to back, mm; 0 makes it as long as fits diagonally on the bed |
| `lane_clearance` | Extra lane width over `egg_length`, mm; small enough that an egg can't turn in the lane |
| `slope_angle` | How steeply the floor falls towards the front, degrees |
| `cross_slope_angle` | How steeply the floor rises towards the walls all the way round, over half the lane's width; keeps eggs centred and slows them at the front, degrees |
| `front_corner_radius` | Rounds the front corners, seen from above, mm; rounder lets the unit be longer |
| `headroom` | Between the floor of the unit above and the top of an egg rolled up onto the front lip (and, in the bigger version, an egg at the back of the lane), mm |
| `wall_thickness` | mm |
| `wall_lean` | Compact only: how far the walls step inwards near the top, in an S-curve that ends upright, mm |
| `wall_lean_angle` | The walls' slope at the steepest part of the S-curve, degrees from horizontal; lower makes the curve shorter and sharper |
| `wall_top_straight` | Upright wall above the S-curve, under the teeth, mm |
| `floor_thickness` | At the front, where the floor is thinnest, mm |
| `front_lip_height` | Front lip, above the floor, mm |
| `cutaway_length` | How far back from the front the side walls are cut down to the lip's height, mm |
| `front_curve_length` | Front to back, of the curve from the cutaway back up to the full height, mm |
| `floor_slot_width` | Slot down the middle of the floor, mm; 0 for none |
| `floor_slot_inset` | From the inside of the front and back walls to the slot's ends, mm |
| `tooth_base_length` | Tooth, front to back, at its base, mm |
| `tooth_top_length` | Tooth, front to back, across its flat top, mm |
| `tooth_height` | mm |
| `tooth_gap` | Flat wall top between teeth, at their bases, mm |
| `tooth_end_margin` | Flat wall top before the first tooth and after the last, mm |
| `rail_spacing` | Bigger only: between the centres of the two rows of teeth; the walls step inwards near the top, in an S-curve that ends upright, as far as it takes to put them here, mm |
| `stack_origin_y` | Bigger only: from the front of the unit to the middle tooth; 0 centres the teeth along the wall; 173.05 matches the compact version, so their fronts line up in a stack, mm |
| `tooth_clearance` | Gap between a tooth and its notch at the sides and over the top, so units seat easily; at the ends the gap is less, 0.1 mm at the base with the defaults, mm |
| `notch_chamfer` | 45 degree chamfer along both long sides of each notch's mouth, to guide the teeth in, mm |
| `top_chamfer` | Chamfers both edges of the walls' top all the way round, mm |
| `chamfer_step` | Height of the steps the top chamfer is built in, mm; about a layer height |
| `bottom_chamfer` | Bigger only: 45 degree chamfer round the outside of the bottom edge, so the first layer doesn't stick out past the walls and peel, mm; 0 for none |
| `back_cut` | Bigger only: a flat 45 degree cut across the bottom of the back, this high and deep; marks these units apart from the first ones printed, without it, mm; 0 for none |
| `hole_width` | Across each diamond hole in the side walls, mm |
| `hole_angle` | Slope of the diamonds' edges, degrees from horizontal |
| `hole_strut` | Wall left between diamonds, square to their edges, mm |
| `hole_floor_gap` | From the floor at the wall up to the lowest diamonds, mm |
| `hole_top_gap` | From the highest diamonds up to the top of the walls, mm |
| `hole_end_margin` | Solid wall at each end of the lattice, mm |
| `gate_top_gap` | Compact only: between the top of the gate and the top of the walls, so the unit above doesn't sit on it, mm |
| `gate_arm_bottom` | Compact only: above the bottom of the unit, where the bars along the walls start; keeps them clear of the eggs, mm |
| `gate_thickness` | Compact only: of the bars either side of the wall, mm |
| `gate_arm_end` | Compact only: from the front of the unit to the back ends of the gate's arms, mm |
| `gate_clearance` | Compact only: between the gate and the unit, mm |
| `gate_pegs` | Compact only: diamond pegs on each outer bar, each dropping into a hole in the wall |
| `gate_peg_clearance` | Compact only: all round between a peg and its hole, so it seats easily, mm |
| `gate_peg_depth` | Compact only: how far a peg reaches into the wall from its outside face; at most `wall_thickness`, mm |
| `gate_peg_chamfer` | Compact only: 45 degree chamfer round each peg's tip, so it slides over the wall and into its hole, mm |
| `gate_label` | Compact only: text cut into the gate's front face; `""` for none |
| `gate_label_size` | Compact only: height of the label's capitals, mm |
| `gate_label_depth` | Compact only: how deep the label is cut; `gate_thickness` cuts right through, mm |
| `gate_label_font` | Compact only: font for the label |
| `bed_size`, `bed_height` | Printer's build volume, mm (X2D: 256 × 256 × 260) |
| `bed_margin` | Kept clear round the part on the bed, mm |
| `preview_stack` | Units shown stacked in the assembly, to check the fit |
| `show_eggs` | Draw ghost eggs in the F5 preview, to check the fit; never exported |
