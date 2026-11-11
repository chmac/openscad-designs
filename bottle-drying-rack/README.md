# Bottle drying rack

A parametric drying rack for a bottle with an oval cross-section, written in
[OpenSCAD](https://openscad.org/). It sits over the lip of a sink and holds the
bottle upside down so it drains.

A front and a back foot run the full width. Between them a plate slopes down
towards the front so water runs off. The plate overhangs the front foot, with
a small lip hanging from its front edge as a drip edge, so water drips off
there rather than running back under the rack to the foot.

Walls stand on each side of the plate, their tops following its slope, flush with the tops of the arms (below), and meeting the back wall at the back. From each one a front and a back
bar rise, then curve backwards to end on the back face, with a honeycomb
between them. The back starts as a solid wall, then continues as
a frame: a post above each side wall and a rail across the top. An arm comes out of
each side wall and holds the bottle's neck. Seen from above, each arm is a
wedge pointing in from the side wall: its back face angles forward at 45
degrees and its front face mirrors it, angling back, to a point. There's a gap
between the tips, and the arms follow the slope of the plate. Seen from the
front, each arm is a bracket: full height at the side wall, with its underside
cut away at 45 degrees up to a short tip, so the opening between the arms
widens towards the plate. The arms are hollow, made of four bars along those
edges that meet at the tip, with rounded corners where they meet the side
wall, the plate and each other, like the honeycomb cells. Water runs out underneath them, so there's
nowhere for it to sit.

The model is built the right way up. The back wall, the back frame and the
ends of the bars all lie in one flat back face, so flip the rack onto its back
to print. Printed that way, the layers build from the back towards the front,
so:

- outside edges are left sharp: rounding the back face's edges would make
  them overhang at the first layer, and the drip edge needs to stay sharp;
  the inside corners are filleted;
- the back faces of the front foot and the drip lip are chamfered at 45
  degrees, so they don't overhang (the back foot's front face is chamfered
  to match);
- the honeycomb cells are pointy at the front and back (seen from the side),
  so printed on the rack's back none of their edges is flat; the bars'
  upright parts bridge between the points where the honeycomb meets them;
- the arms' upper bars lean at 45 degrees and their lower bars at about 55
  degrees off vertical (borderline, but short); nothing bridges.

## Usage

Open `bottle-drying-rack.scad` in OpenSCAD, edit the parameters at the top, F5
to preview, F6 to render. Or run `make` to export `stl/bottle-drying-rack.stl`.

## Parameters

| Parameter | Meaning |
| --- | --- |
| `inner_width` | Space between the side walls, in mm |
| `depth` | Front to back, including the back wall, in mm |
| `foot_size` | Square section of the front and back feet, in mm |
| `plate_thickness` | Thickness of the sloping plate, in mm |
| `slope_angle` | How steeply the plate falls towards the front, in degrees |
| `front_overhang` | How far the plate sticks out in front of the front foot, in mm |
| `drip_lip_height` | How far the drip lip hangs below the plate's front edge, in mm |
| `drip_lip_thickness` | Front to back thickness of the drip lip, in mm |
| `side_wall_thickness` | Thickness of the side walls, in mm |
| `back_wall_thickness` | Thickness of the back wall, in mm |
| `bar_size` | Square section of the bars, in mm |
| `bar_count` | Bars per side, spread from the front to just in front of the back wall |
| `bar_top_height` | Height of the top of every bar above the plate's top surface at the back, in mm |
| `hex_size` | Honeycomb cell size across the flats, centre to centre, in mm |
| `arm_distance` | From the back face to an arm's back face where it leaves the side wall, in mm |
| `arm_gap` | Gap between the arms' tips in the middle, in mm |
| `arm_height` | Arms' height above the plate where they leave the side walls; the side walls' tops are flush with the arms' tops, in mm |
| `arm_tip_height` | Height of each arm's tip; the underside rises at 45 degrees from the plate to the tip, in mm |
| `arm_thickness` | Front to back at the tip; 0 brings the back and front faces to a point, in mm |
| `fillet_radius` | Radius of the fillets in the inside corners: walls to plate, side walls to back wall, back frame posts to the back wall and top rail, and the honeycomb cells and the arms' bars, in mm |
