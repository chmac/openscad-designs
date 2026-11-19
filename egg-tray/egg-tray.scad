// Stackable egg dispenser: one lane, as long as fits diagonally on the print
// bed. Eggs lie on their sides across the lane and roll forwards down the
// sloping floor to a lip at the front. The walls rise to the full height,
// stepping inwards a little near the top in a gentle S-curve that ends
// upright again, so the teeth along the top carry straight on from the
// wall. A row of teeth with sloping sides
// runs along the top of each side wall, and matching notches in the
// underside of the floor take the teeth of the unit below, so a unit on top
// holds the walls of the one under it in place. Any unit stacks on any other.
// X runs across the width, Y from the front (y = 0) to the back
// (y = length) and Z up. Seen from above, the back end is a semicircle and
// the front corners are rounded: that lets the unit reach further into the
// bed's corners when it's turned 45 degrees. The floor is solid, thin at the
// front and thicker at the back, with a slot down the middle; the slicer
// fills it with infill. Besides falling towards the front, it rises towards
// the walls all the way round, like a shallow dish: across the width that
// keeps the eggs centred, round the back it follows the curve, and at the
// front it slows the eggs before they reach the lip. The side walls are cut
// down to the lip's height at the front so you can get your fingers round
// the front egg, then curve smoothly back up to the full height.
// The gate is a separate part that closes the front: a U, with a bar across
// the front of the unit, just in front of it, from the lip's height up, and
// an arm along the top of each side. Each arm is two bars, one either side
// of the narrow top of the wall, following its profile. In front of the
// side wall the arm is solid, narrowing as it comes forward to the wall's
// thickness, and comes down to rest on the cut-down wall: it stands where
// the wall would be, straight on to the front bar, and its back stops
// against the wall's front curve. The outer bar sits in the step the S-curve makes,
// so nothing sticks out at the sides. It slides on from the front, the bars
// follow the S-curve so it hooks on, and diamond pegs on each outer bar
// drop into holes in the wall. No part of it is anywhere the unit is.
// Its front is solid, with an optional label cut into it.
// A lattice of diamond-shaped holes runs along the straight part of each
// side wall, all the way up into the narrow top section where the gate's
// bars sit, so the gate hooks into it; the holes also let you get at the
// eggs. Every edge is at hole_angle, so they print cleanly.
// Printing: the unit as modelled, flat bottom on the bed, turned 45 degrees
// in the slicer to lie along the bed's diagonal. Nothing needs support: the
// walls' S-curve is never shallower than wall_lean_angle, and the notches
// open onto the bed with sloping sides and chamfered mouths. Both edges of
// the walls' top are chamfered all the way round. The gate prints front
// face down, its arms standing up: part = "gate" turns it that way.

// --- Part ---
part = "assembly";          // [unit, gate, assembly] which part to show; assembly has the gate fitted; export unit and gate separately for printing

// --- Eggs ---
egg_length = 62;            // mm, longest egg to fit, tip to tip
egg_diameter = 46;          // mm, fattest egg to fit, across its widest part

// --- Lane ---
length = 0;                 // mm, front to back; 0 makes it as long as fits diagonally on the bed
lane_clearance = 5;         // mm, extra lane width over egg_length; small enough that an egg can't turn in the lane
slope_angle = 2;            // degrees, the floor falls towards the front by this much
cross_slope_angle = 5;      // degrees, the floor also rises towards the walls all the way round, over half the lane's width: keeps eggs centred, and slows them at the front
front_corner_radius = 30;   // mm, rounds the front corners, seen from above; rounder lets the unit be longer
headroom = 2;               // mm, between the top of an egg rolled up onto the front lip and the floor of the unit above

// --- Walls and floor ---
wall_thickness = 2.4;       // mm
wall_lean = 5;              // mm, how far the walls step inwards near the top, in an S-curve that ends upright
wall_lean_angle = 70;       // degrees from horizontal, the walls' slope at the steepest part of the S-curve; lower makes the curve shorter and sharper
wall_top_straight = 3;      // mm, upright wall above the S-curve, under the teeth
floor_thickness = 3;        // mm, at the front, where the floor is thinnest
front_lip_height = 12;      // mm, above the floor; stops the front egg
cutaway_length = 42;        // mm, from the front: the side walls are cut down to the lip's height this far back
front_curve_length = 20;    // mm, front to back, of the curve from the cutaway back up to the full height
floor_slot_width = 15;      // mm, slot down the middle of the floor; 0 for none
floor_slot_inset = 15;      // mm, from the inside of the front and back walls to the slot's ends

// --- Teeth (along the top of each side wall; matching notches under the floor) ---
tooth_base_length = 16;     // mm, front to back, at the tooth's base
tooth_top_length = 8;       // mm, front to back, across the tooth's flat top
tooth_height = 4;           // mm
tooth_gap = 14;             // mm, flat wall top between teeth, at their bases
tooth_end_margin = 5;       // mm, flat wall top before the first tooth and after the last
tooth_clearance = 0.5;      // mm, gap between a tooth and its notch at the sides and over the top, so units seat easily; less at the ends (0.1 mm at the base with the defaults)
notch_chamfer = 1.5;        // mm, 45 degree chamfer along both long sides of each notch's mouth, to guide the teeth in

// --- Finish ---
top_chamfer = 0.6;          // mm, chamfers both edges of the walls' top all the way round: along the teeth, down the front curve and round the front lip
chamfer_step = 0.2;         // mm, the top chamfer is built in steps this size; about a layer height

// --- Side wall holes (a lattice of diamonds along the straight part of each side wall, all the way up; the gate hooks into it) ---
hole_width = 6;             // mm, across each diamond
hole_angle = 60;            // degrees from horizontal, the diamonds' edges
hole_strut = 2;             // mm, wall left between diamonds, square to their edges
hole_floor_gap = 3;         // mm, from the floor at the wall up to the lowest diamonds
hole_top_gap = 3;           // mm, from the highest diamonds up to the top of the walls
hole_end_margin = 5;        // mm, solid wall at each end of the lattice, behind the front curve and before the back curves in

// --- Gate (a U-shaped band across the top of the front, hooked onto the narrow top of the side walls) ---
gate_top_gap = 0.5;         // mm, between the top of the gate and the top of the walls, so the unit above doesn't sit on it
gate_arm_bottom = 44;       // mm, above the bottom of the unit, where the bars along the walls start; keeps them clear of the eggs
gate_arm_end = 100;         // mm, from the front of the unit to the back ends of the gate's arms
gate_thickness = 2;         // mm, of the bars either side of the wall
gate_clearance = 0.3;       // mm, between the gate and the unit
gate_pegs = 2;              // diamond pegs on each outer bar, each dropping into a hole in the wall
gate_peg_clearance = 0.3;   // mm, all round between a peg and its hole, so it seats easily
gate_peg_depth = 1.2;       // mm, how far a peg reaches into the wall from its outside face; at most wall_thickness
gate_peg_chamfer = 0.6;     // mm, 45 degree chamfer round each peg's tip, so it slides over the wall and into its hole
gate_label = "";            // text cut into the gate's front face; "" for none
gate_label_size = 10;       // mm, height of the label's capitals
gate_label_depth = 0.6;     // mm, how deep the label is cut; gate_thickness cuts right through
gate_label_font = "Liberation Sans:style=Bold";

// --- Printer ---
bed_size = 256;             // mm, square bed (Bambu Lab X2D: 256 x 256 x 260)
bed_height = 260;           // mm
bed_margin = 3;             // mm, kept clear round the part on the bed

// --- Preview ---
preview_stack = 1;          // units shown stacked in the assembly, to check the fit
show_eggs = false;          // draw ghost eggs in the F5 preview, to check the fit; never exported

// ============================================================
// Parameters end here. Nothing below this line is meant to be edited.
// ============================================================

$fn = 128;

overlap = 0.01;             // avoids coincident faces in unions and differences
convexity = 4;              // tells the F5 preview how many faces a line of sight can cross; too low and walls look see-through

lane_width = egg_length + lane_clearance;
width = lane_width + 2 * wall_thickness;
back_radius = width / 2;
slope = tan(slope_angle);   // rise per mm towards the back

// Turned 45 degrees, the unit's ends point into two corners of the bed. A
// rounded end of width w with corner radius r reaches w / 2 - (2 - sqrt(2)) r
// further into its corner than the point where the bed's diagonal would
// leave off, so the unit can be the diagonal less that much at each end.
function corner_reach(r) = width / 2 - (2 - sqrt(2)) * r;
max_length = (bed_size - 2 * bed_margin) * sqrt(2) - corner_reach(back_radius) - corner_reach(front_corner_radius);
unit_length = length > 0 ? length : floor(max_length);
back_curve_y = unit_length - back_radius;

// Height of the floor along its middle, ignoring its rise towards the walls.
// It rises towards the walls over cross_reach, half the lane's width, by
// cross_rise at the walls.
function floor_top(y) = floor_thickness + y * slope;
cross_reach = width / 2 - wall_thickness;
cross_rise = cross_reach * tan(cross_slope_angle);
lip_top = floor_top(0) + front_lip_height;

// Units stack this far apart: room to roll the front egg up onto the lip.
height = lip_top + egg_diameter + headroom;

// The walls' S-curve: two arcs of radius lean_r, the first turning inwards
// from upright by lean_turn, the second turning back to upright, wall_lean
// in from where it started. It runs from lean_start_z to lean_end_z, and the
// wall is upright again above that, to the top.
lean_turn = 90 - wall_lean_angle;
lean_r = wall_lean / (2 * (1 - cos(lean_turn)));
lean_height = 2 * lean_r * sin(lean_turn);
lean_end_z = height - wall_top_straight;
lean_start_z = lean_end_z - lean_height;
// How far in the outside of the wall is at height z.
function wall_x(z) =
  z <= lean_start_z ? 0
  : z <= lean_start_z + lean_height / 2 ? lean_r - sqrt(pow(lean_r, 2) - pow(z - lean_start_z, 2))
  : z <= lean_end_z ? wall_lean - lean_r + sqrt(pow(lean_r, 2) - pow(lean_end_z - z, 2))
  : wall_lean;
// The teeth stand on the wall's top, carrying on from it.
tooth_x = wall_lean + wall_thickness / 2;   // on the left; mirrored on the right

// How far an egg's centre has to stay from the inside of an end wall whose
// corners are rounded to radius r: its oval outline (seen from above) has to
// clear the rounded corners. For square corners it's half an egg.
function end_offset(r) =
  let(ri = max(r - wall_thickness, 0), a = egg_length / 2, b = egg_diameter / 2)
  max([b, for (t = [0 : 2 : 180])
    let(dx = abs(a * cos(t)) - (lane_width / 2 - ri), yb = b * sin(t))
    dx > 0 ? ri - sqrt(max(ri * ri - dx * dx, 0)) + yb : yb]);
front_egg_y = wall_thickness + end_offset(front_corner_radius);
last_egg_y = unit_length - wall_thickness - end_offset(back_radius);
eggs = floor((last_egg_y - front_egg_y) / egg_diameter) + 1;

// Teeth run along the full-height part of the side walls, from behind the
// front curve to where the back curves in, centred in that span.
full_height_y = cutaway_length + front_curve_length;
teeth_span = back_curve_y - full_height_y - 2 * tooth_end_margin;
tooth_pitch = tooth_base_length + tooth_gap;
teeth = floor((teeth_span + tooth_gap) / tooth_pitch);
first_tooth_y = full_height_y + tooth_end_margin + (teeth_span - (teeth * tooth_pitch - tooth_gap)) / 2
  + tooth_base_length / 2;
function tooth_y(i) = first_tooth_y + i * tooth_pitch;

// A notch is the tooth grown by tooth_clearance. The floor has to be thick
// enough over the front notch, at its inner edge, where the floor is lowest.
notch_width = wall_thickness + 2 * tooth_clearance;
notch_depth = tooth_height + tooth_clearance;
notch_inner_x = tooth_x + notch_width / 2;
chamfer_steps = max(1, ceil(top_chamfer / chamfer_step));

// The gate runs from gate_bottom, just above the lip's height, up to
// gate_top.
gate_top = height - gate_top_gap;
gate_bottom = lip_top + gate_clearance;
// In front of the side wall, the arms narrow from the bars' full width to
// the wall's thickness, in steps, ending gate_taper_y from the front; the
// slope is 60 degrees from the bed, as the gate prints front face down.
gate_taper_y = full_height_y - front_curve_length / 2;
gate_taper_length = (gate_clearance + gate_thickness) * tan(60);
gate_taper_steps = max(1, ceil((gate_clearance + gate_thickness) / chamfer_step));

// The lattice of diamond holes. Diamonds are hole_width wide and hole_h
// tall; spaced like this, the struts between them are all hole_strut wide.
// Rows alternate, offset by half a diamond. The lattice fills a band from
// hole_floor_gap above the floor at the wall (which rises towards the back)
// up to hole_top_gap below the top of the walls, keeping only whole
// diamonds.
hole_h = hole_width * tan(hole_angle);
hole_gap_y = hole_strut / sin(hole_angle);
hole_pitch_y = hole_width + hole_gap_y;
hole_pitch_z = (hole_h + hole_gap_y * tan(hole_angle)) / 2;
hole_y0 = full_height_y + hole_end_margin;
hole_y1 = back_curve_y - hole_end_margin;
function hole_band_bottom(y) = floor_top(y) + cross_rise + hole_floor_gap;
hole_band_top = height - hole_top_gap;
hole_z0 = hole_band_bottom(hole_y0) + hole_h / 2;
hole_rows = max(0, floor((hole_band_top - hole_z0 - hole_h / 2) / hole_pitch_z) + 1);
hole_centres = [for (j = [0 : max(0, hole_rows - 1)], i = [0 : ceil((hole_y1 - hole_y0) / hole_pitch_y)])
  let(y = hole_y0 + hole_width / 2 + i * hole_pitch_y + (j % 2) * hole_pitch_y / 2, z = hole_z0 + j * hole_pitch_z)
  if (hole_rows > 0 && y + hole_width / 2 <= hole_y1 && z - hole_h / 2 >= hole_band_bottom(y) && z + hole_h / 2 <= hole_band_top)
    [y, z]];

// The gate's pegs go in the holes the outer bar fully covers: in the row of those nearest the middle of the bar's
// height, spread as far apart along it as they go.
gate_peg_holes = [for (c = hole_centres)
  if (c[0] + hole_width / 2 <= gate_arm_end - 2
      && c[1] - hole_h / 2 >= gate_arm_bottom && c[1] + hole_h / 2 <= gate_top
      && wall_x(c[1] - hole_h / 2) - gate_clearance - gate_thickness >= 0)
    c];
gate_peg_mid_z = (gate_arm_bottom + gate_top) / 2;
gate_peg_dz = [for (c = gate_peg_holes) abs(c[1] - gate_peg_mid_z)];
gate_peg_z = len(gate_peg_holes) > 0 ? gate_peg_holes[search(min(gate_peg_dz), gate_peg_dz)[0]][1] : gate_peg_mid_z;
gate_peg_row = [for (c = gate_peg_holes) if (c[1] == gate_peg_z) c];
gate_peg_at = gate_pegs == 1 ? [gate_peg_row[floor((len(gate_peg_row) - 1) / 2)]]
  : [for (i = [0 : gate_pegs - 1]) gate_peg_row[round(i * (len(gate_peg_row) - 1) / (gate_pegs - 1))]];
gate_peg_steps = max(1, ceil(gate_peg_chamfer / chamfer_step));
floor_over_notch = floor_top(tooth_y(0) - tooth_base_length / 2 - tooth_clearance)
  + (cross_reach - (notch_inner_x - wall_thickness)) * tan(cross_slope_angle);

echo(str("Unit: ", width, " x ", unit_length, " x ", height, " mm (", height + tooth_height,
         " mm with the teeth), holds ", eggs, " eggs; ", teeth, " teeth per side; ",
         len(hole_centres), " diamond holes per side in ", hole_rows, " rows"));

assert(length == 0 || length <= max_length, str("length is too long to fit the bed diagonally; at most ", max_length));
assert(height + tooth_height <= bed_height, "the unit is too tall for the printer");
assert(eggs >= 1, "the lane is too short for an egg");
assert(front_corner_radius >= 0 && front_corner_radius <= width / 2, "front_corner_radius must be between 0 and half the width");
assert(cross_slope_angle >= 0 && cross_rise < front_lip_height, "cross_slope_angle is too steep: the floor at the sides comes up past the front lip");
assert(front_lip_height < egg_diameter / 2,
       "front_lip_height should be under half an egg, or the front egg is hard to lift out");
assert(wall_lean_angle >= 45 && wall_lean_angle < 90, "wall_lean_angle must be at least 45 degrees, or the walls' curve overhangs too far to print");
assert(wall_lean > 0, "wall_lean must be more than 0");
assert(lean_start_z > lip_top, "the walls' S-curve is too tall: reduce wall_lean or wall_lean_angle");
assert(wall_x(floor_top(unit_length) + cross_rise + egg_diameter / 2) < lane_clearance / 2,
       "the walls come in too far, too low, and would catch the ends of the back eggs: reduce wall_lean or wall_lean_angle");
assert(cutaway_length >= front_corner_radius, "cutaway_length must reach past the rounded front corners");
assert(front_curve_length > 0, "front_curve_length must be more than 0");
assert(teeth >= 2, "there's no room for two teeth on each side: reduce tooth_base_length or tooth_gap");
assert(tooth_top_length > 0 && tooth_top_length < tooth_base_length, "tooth_top_length must be between 0 and tooth_base_length");
assert(tooth_x - notch_width / 2 - notch_chamfer >= wall_thickness,
       "the notches' chamfered mouths cut into the walls of the unit above: increase wall_lean or reduce notch_chamfer");
assert(top_chamfer >= 0 && top_chamfer < wall_thickness / 2, "top_chamfer must be less than half wall_thickness");
assert(floor_over_notch >= notch_depth + 1, "the floor is too thin over the front notches: reduce tooth_height or move the teeth back");
assert(gate_arm_bottom > gate_bottom && gate_arm_bottom < gate_top - hole_h,
       "gate_arm_bottom must be inside the gate, with room for a row of holes above it");
assert(gate_arm_bottom > floor_top(gate_arm_end) + cross_rise + egg_diameter / 2 + 5,
       "the gate's inner bars come down too near the eggs: increase gate_arm_bottom or reduce gate_arm_end");
assert(gate_pegs >= 1 && len(gate_peg_row) >= gate_pegs,
       "there aren't enough holes where the gate's outer bars can reach them: fewer gate_pegs, lengthen gate_arm_end or lower gate_arm_bottom");
assert(gate_peg_depth > gate_peg_chamfer && gate_peg_depth <= wall_thickness,
       "gate_peg_depth must be more than gate_peg_chamfer and at most wall_thickness");
assert(gate_peg_clearance + gate_peg_chamfer < hole_width / 2 * sin(hole_angle) - 0.5,
       "the pegs come out too thin: reduce gate_peg_clearance or gate_peg_chamfer");
assert(gate_label_depth > 0 && gate_label_depth <= gate_thickness,
       "gate_label_depth must be more than 0 and at most gate_thickness");
assert(hole_angle >= 45 && hole_angle < 90, "hole_angle must be at least 45 degrees, or the holes' tops overhang too far to print");
assert(len(hole_centres) > 0, "there's no room for any diamond holes: reduce hole_width or the gaps");
assert(gate_arm_end > full_height_y + 2 * hole_width && gate_arm_end < back_curve_y,
       "gate_arm_end must be behind the front curve and before the back curves in");

// The unit's outline seen from above, grown by d (negative shrinks it).
module plan(d = 0) {
  offset(delta = d) hull() {
    translate([width / 2, back_curve_y]) circle(r = back_radius);
    if (front_corner_radius > 0) {
      for (x = [front_corner_radius, width - front_corner_radius])
        translate([x, front_corner_radius]) circle(r = front_corner_radius);
    } else {
      square([width, overlap]);
    }
  }
}

// Extrudes a 2D shape drawn in (y, z) along +X.
module extrude_along_x(len) {
  rotate([90, 0, 90]) linear_extrude(len, convexity = convexity) children();
}

// Shears children so that z = 0 rises towards the back with the floor.
module on_slope() {
  multmatrix([[1, 0, 0, 0],
              [0, 1, 0, 0],
              [0, slope, 1, 0],
              [0, 0, 0, 1]])
    children();
}

// Runs children once on the left side and mirrored onto the right one.
module both_sides() {
  children();
  translate([width, 0, 0]) mirror([1, 0, 0]) children();
}

// The floor. Its rise towards the walls depends on the distance in from the
// nearest wall, so it follows the curves at the front and back. The space
// above it is the hull of the inside outline shrunk by cross_reach (down to
// a sliver along the middle) at floor_thickness and the full inside outline
// cross_rise higher; the outline is convex, so that gives a smooth, even
// slope. It's then sheared so it all rises towards the back, and cut off
// flat at z = 0.
module floor_solid() {
  below = unit_length * slope + 1;    // depth below z = 0 that the shear lifts back up
  intersection() {
    linear_extrude(height) plan(-wall_thickness + overlap);
    on_slope() translate([0, 0, -below]) difference() {
      linear_extrude(below + floor_thickness + cross_rise + overlap) plan(-wall_thickness + overlap);
      hull() {
        translate([0, 0, below + floor_thickness])
          linear_extrude(overlap) plan(-wall_thickness - cross_reach + overlap);
        translate([0, 0, below + floor_thickness + cross_rise])
          linear_extrude(1) plan(-wall_thickness + 2 * overlap);
      }
    }
  }
}

// The wall's cross-section, in (x measured in from the outside, z): upright,
// then the S-curve inwards, then upright again to the top. The inside face
// follows the outside, wall_thickness further in. inset moves both faces in
// by that much, for building the top chamfer. It carries on upright above
// the top, high enough for the teeth; whatever uses it cuts it to height.
module wall_profile(inset = 0) {
  wall_layer(inset, wall_thickness - inset);
}

// A layer following the wall's S-curve, in (x, z): from `from` to `to`
// measured in from the wall's outside face (negative is outside it).
module wall_layer(from, to) {
  steps = 32;
  zs = concat([0], [for (i = [0 : steps]) lean_start_z + lean_height * i / steps], [height + tooth_height + 1]);
  polygon(concat([for (z = zs) [wall_x(z) + from, z]],
                 [for (i = [len(zs) - 1 : -1 : 0]) [wall_x(zs[i]) + to, zs[i]]]));
}

// The top chamfer is built in layers: layer i is the wall with both faces
// moved in by chamfer_inset(i), cut off chamfer_drop(i) below the top. The
// layer at the faces drops the full chamfer; the innermost doesn't drop.
function chamfer_inset(i) = top_chamfer * i / chamfer_steps;
function chamfer_drop(i) = top_chamfer - chamfer_inset(i);

// The side walls' outline seen from the side, in (y, z): everything below
// the top edge, which runs along the wall's top with the teeth on it, down
// the front curve and along the lip. It runs well past the ends, so shrinking
// it for the chamfer only lowers the top edge.
module side_outline() {
  difference() {
    union() {
      translate([-unit_length, -1]) square([3 * unit_length, height + 1]);
      for (i = [0 : teeth - 1]) translate([0, height - overlap]) tooth_profile(tooth_y(i));
    }
    cutaway();
  }
}

// The walls, with the top chamfer: the side walls (and their teeth) along
// the straight sides, the profile run round the back, and the front corners
// and front wall, which are upright and only come up to the lip.
module walls() {
  for (i = [0 : chamfer_steps]) {
    both_sides() intersection() {
      translate([0, back_curve_y + overlap, 0]) rotate([90, 0, 0])
        linear_extrude(back_curve_y - front_corner_radius + 2 * overlap, convexity = convexity) wall_profile(chamfer_inset(i));
      translate([-1, 0, 0]) extrude_along_x(width / 2 + 1) offset(delta = -chamfer_drop(i)) side_outline();
    }
    translate([width / 2, back_curve_y, 0]) rotate_extrude(angle = 180, convexity = convexity)
      translate([back_radius, 0]) mirror([1, 0]) intersection() {
        wall_profile(chamfer_inset(i));
        translate([-1, -1]) square([back_radius, height + 1 - chamfer_drop(i)]);
      }
    linear_extrude(lip_top - chamfer_drop(i), convexity = convexity) difference() {
      plan(-chamfer_inset(i));
      plan(-wall_thickness + chamfer_inset(i));
      translate([-1, front_corner_radius]) square([width + 2, unit_length]);
    }
  }
}

// What's cut off the side walls at the front, in (y, z): down to the lip's
// height as far back as cutaway_length, then a quarter ellipse back up to
// the full height, level where it starts and upright where it ends.
module cutaway() {
  difference() {
    translate([-unit_length, lip_top]) square([full_height_y + unit_length, 2 * height]);
    difference() {
      translate([cutaway_length, 0]) square([front_curve_length + overlap, height]);
      translate([cutaway_length, height]) scale([front_curve_length, height - lip_top]) circle(r = 1);
    }
  }
}

// A tooth's side view, in (y, z), centred on y, standing on z = 0.
module tooth_profile(y, grow = 0) {
  polygon([[y - tooth_base_length / 2 - grow, -grow],
           [y + tooth_base_length / 2 + grow, -grow],
           [y + tooth_top_length / 2 + grow, tooth_height + grow],
           [y - tooth_top_length / 2 - grow, tooth_height + grow]]);
}

// The notch under the floor for a tooth of the unit below: the tooth grown
// by tooth_clearance all round, cut up from the bottom, with its mouth
// chamfered along both long sides.
module notch(y) {
  translate([tooth_x - notch_width / 2, 0, 0]) extrude_along_x(notch_width) tooth_profile(y, tooth_clearance);
  intersection() {
    translate([0, y + tooth_base_length, 0]) rotate([90, 0, 0]) linear_extrude(2 * tooth_base_length)
      polygon([[tooth_x - notch_width / 2 - notch_chamfer, -overlap],
               [tooth_x + notch_width / 2 + notch_chamfer, -overlap],
               [tooth_x + notch_width / 2, notch_chamfer],
               [tooth_x - notch_width / 2, notch_chamfer]]);
    translate([tooth_x - notch_width / 2 - notch_chamfer - 1, 0, 0])
      extrude_along_x(notch_width + 2 * notch_chamfer + 2) tooth_profile(y, tooth_clearance);
  }
}

// A diamond in (y, z), centred on (y, z), w wide, with its edges at
// hole_angle.
module diamond(y, z, w) {
  h = w * tan(hole_angle);
  polygon([[y - w / 2, z], [y, z - h / 2], [y + w / 2, z], [y, z + h / 2]]);
}

// The unit is built from many intersections and differences, so it's
// rendered as a solid even in the F5 preview; otherwise the preview gives up
// ("Normalized tree is growing past 200000 elements") and shows nothing.
module unit() {
  render(convexity = convexity) difference() {
    union() {
      floor_solid();
      walls();
    }
    both_sides() for (i = [0 : teeth - 1]) notch(tooth_y(i));
    // The lattice of diamond holes, through both side walls.
    translate([-1, 0, 0]) extrude_along_x(width + 2)
      for (c = hole_centres) diamond(c[0], c[1], hole_width);
    if (floor_slot_width > 0)
      translate([0, 0, -1]) linear_extrude(height + 2) hull()
        for (y = [wall_thickness + floor_slot_inset + floor_slot_width / 2,
                  unit_length - wall_thickness - floor_slot_inset - floor_slot_width / 2])
          translate([width / 2, y]) circle(d = floor_slot_width);
  }
}

// An egg lying across the lane, n eggs back from the front, in a unit whose
// bottom is at z.
module egg(n, z) {
  y = front_egg_y + n * egg_diameter;
  translate([width / 2, y, z + floor_top(y) + egg_diameter / 2])
    scale([egg_length / egg_diameter, 1, 1]) sphere(d = egg_diameter, $fn = 48);
}

// The gate, in place on the unit, between gate_bottom and gate_top. A bar
// across the front, gate_clearance in front of the unit; an arm along each
// side, with the side wall (grown by gate_clearance) taken out of it. Behind
// gate_taper_y, from gate_arm_bottom up, the arm is the space round the
// narrow top of the wall, following its S-curve: behind the front curve
// that leaves two bars either side of the wall. In front of gate_taper_y it
// narrows, in layers, to just the wall's own profile, which runs forward to
// the front bar and down to gate_bottom, resting on the cut-down wall. Its
// back stops against the front curve. The outer bars are trimmed
// to stay inside the unit's sides. Diamond pegs on each outer bar drop into
// holes in the wall, and the label is cut into the front.
module gate() {
  difference() {
    union() {
      translate([0, -gate_clearance - gate_thickness, gate_bottom]) cube([width, gate_thickness, gate_top - gate_bottom]);
      both_sides() {
        difference() {
          // Layer k is the wall's profile grown by g on both faces, from y0
          // back; the wider the layer, the further back it starts. The
          // narrowest, the wall's own profile, runs to the front bar and down
          // to gate_bottom; the widest is the bars' full width.
          for (k = [0 : gate_taper_steps])
            let(g = (gate_clearance + gate_thickness) * k / gate_taper_steps,
                y0 = k == 0 ? -gate_clearance - overlap : gate_taper_y - gate_taper_length * (1 - k / gate_taper_steps),
                z0 = k == 0 ? gate_bottom : gate_arm_bottom)
              intersection() {
                translate([0, gate_arm_end, 0]) rotate([90, 0, 0]) linear_extrude(gate_arm_end - y0, convexity = convexity)
                  wall_layer(-g, wall_thickness + g);
                translate([0, -1, z0]) cube([width / 2, gate_arm_end + 2, gate_top - z0]);
              }
          // The side wall, grown by gate_clearance.
          intersection() {
            translate([0, gate_arm_end + 1, 0]) rotate([90, 0, 0]) linear_extrude(gate_arm_end + 2, convexity = convexity)
              offset(delta = gate_clearance) wall_profile();
            translate([-1, 0, 0]) extrude_along_x(width / 2 + 2) offset(delta = gate_clearance) side_outline();
          }
        }
      }
    }
    if (gate_label != "")
      translate([width / 2, -gate_clearance - gate_thickness + gate_label_depth, (gate_bottom + gate_top) / 2])
        rotate([90, 0, 0]) linear_extrude(gate_label_depth + 1, convexity = convexity)
          text(gate_label, size = gate_label_size, font = gate_label_font, halign = "center", valign = "center");
  }
  // Pegs on the outer bars: each hole's diamond, shrunk by
  // gate_peg_clearance, from the middle of the bar into the wall, following
  // its curve. The tip is chamfered in layers: each layer is shrunk a bit
  // more and reaches a bit further in.
  both_sides() for (c = gate_peg_at, k = [0 : gate_peg_steps])
    intersection() {
      extrude_along_x(width / 2)
        offset(delta = -(gate_peg_clearance + gate_peg_chamfer * k / gate_peg_steps)) diamond(c[0], c[1], hole_width);
      translate([0, c[0] + hole_width, 0]) rotate([90, 0, 0]) linear_extrude(2 * hole_width, convexity = convexity)
        wall_layer(-gate_clearance - gate_thickness / 2,
                   gate_peg_depth - gate_peg_chamfer * (1 - k / gate_peg_steps));
    }
}

module assembly() {
  for (s = [0 : preview_stack - 1]) translate([0, 0, s * height]) {
    color("wheat") unit();
    color("peru") render(convexity = convexity) gate();
    if (show_eggs)
      for (n = [0 : eggs - 1]) %egg(n, 0);
  }
}

if (part == "unit") unit();
else if (part == "gate") translate([0, 0, gate_clearance + gate_thickness]) rotate([90, 0, 0]) render(convexity = convexity) gate();
else assembly();
