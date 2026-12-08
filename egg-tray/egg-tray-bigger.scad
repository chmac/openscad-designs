// Stackable egg dispenser, bigger version: one lane, as long as fits
// diagonally on the print bed. Compared with the compact version
// (egg-tray-compact.scad) the lane is 5 mm wider and the unit is longer;
// the walls step in further near the top so the teeth stay where they are.
// The stacking interface is the same, so it stacks with the compact version
// either way up. It has no gate.
// Eggs lie on their sides across the lane and roll forwards down the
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
// A lattice of diamond-shaped holes runs along the straight part of each
// side wall, all the way up into the narrow top section; they let you get
// at the eggs. Every edge is at hole_angle, so they print cleanly.
// Printing: the unit as modelled, flat bottom on the bed, turned 45 degrees
// in the slicer to lie along the bed's diagonal. Nothing needs support: the
// walls' S-curve is never shallower than wall_lean_angle, and the notches
// open onto the bed with sloping sides and chamfered mouths. Both edges of
// the walls' top are chamfered all the way round, and so is the outside of
// the bottom edge, so the first layer, squashed onto the bed, doesn't stick
// out past the walls. A bigger flat cut across the bottom of the back marks
// the units apart from the first ones printed, which had neither.

// --- Part ---
part = "assembly";          // [unit, assembly] which part to show; assembly shows preview_stack units stacked; export unit for printing

// --- Eggs ---
egg_length = 62;            // mm, longest egg to fit, tip to tip
egg_diameter = 46;          // mm, fattest egg to fit, across its widest part

// --- Lane ---
length = 0;                 // mm, front to back; 0 makes it as long as fits diagonally on the bed
lane_clearance = 10;        // mm, extra lane width over egg_length; small enough that an egg can't turn in the lane
slope_angle = 2;            // degrees, the floor falls towards the front by this much
cross_slope_angle = 5;      // degrees, the floor also rises towards the walls all the way round, over half the lane's width: keeps eggs centred, and slows them at the front
front_corner_radius = 38;   // mm, rounds the front corners, seen from above; rounder lets the unit be longer
headroom = 2;               // mm, between the floor of the unit above and the top of an egg, rolled up onto the front lip or at the back of the lane

// --- Walls and floor ---
wall_thickness = 2.4;       // mm
wall_lean_angle = 60;       // degrees from horizontal, the walls' slope at the steepest part of the S-curve; lower makes the curve shorter and sharper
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
rail_spacing = 59.4;        // mm, between the centres of the two rows of teeth; the walls step inwards near the top, in an S-curve that ends upright, as far as it takes to put them here
stack_origin_y = 173.05;    // mm, from the front of the unit to the middle tooth; 0 centres the teeth along the wall; 173.05 matches the compact version, so their fronts line up in a stack
tooth_clearance = 0.5;      // mm, gap between a tooth and its notch at the sides and over the top, so units seat easily; less at the ends (0.1 mm at the base with the defaults)
notch_chamfer = 1.5;        // mm, 45 degree chamfer along both long sides of each notch's mouth, to guide the teeth in

// --- Finish ---
top_chamfer = 0.6;          // mm, chamfers both edges of the walls' top all the way round: along the teeth, down the front curve and round the front lip
chamfer_step = 0.2;         // mm, the top chamfer is built in steps this size; about a layer height
bottom_chamfer = 0.8;       // mm, 45 degree chamfer round the outside of the bottom edge, so the first layer doesn't stick out past the walls and peel; 0 for none
back_cut = 3;               // mm, a flat 45 degree cut across the bottom of the back, this high and deep; marks these units apart from the first ones printed, without it; 0 for none

// --- Side wall holes (a lattice of diamonds along the straight part of each side wall, all the way up) ---
hole_width = 6;             // mm, across each diamond
hole_angle = 60;            // degrees from horizontal, the diamonds' edges
hole_strut = 2;             // mm, wall left between diamonds, square to their edges
hole_floor_gap = 3;         // mm, from the floor at the wall up to the lowest diamonds
hole_top_gap = 3;           // mm, from the highest diamonds up to the top of the walls
hole_end_margin = 5;        // mm, solid wall at each end of the lattice, behind the front curve and before the back curves in

// --- Printer ---
bed_size = 256;             // mm, square bed (Bambu Lab X2D: 256 x 256 x 260)
bed_height = 260;           // mm
bed_margin = 0.5;           // mm, kept clear round the part on the bed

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

// How high the back egg's lowest point sits. The floor's rise towards the
// walls and round the back holds it a little above the floor along the
// middle, so it's found by checking the egg's underside against the floor
// at points across it. wall_dist is how far (x, y) is in from the inside of
// the nearest side or back wall.
function wall_dist(x, y) =
  min(x - wall_thickness, width - wall_thickness - x,
      y > back_curve_y ? back_radius - wall_thickness - norm([x - width / 2, y - back_curve_y]) : unit_length);
function floor_at(x, y) = floor_top(y) + max(0, cross_reach - wall_dist(x, y)) * tan(cross_slope_angle);
back_floor = max([for (i = [-10 : 10], j = [-10 : 10])
  let(q = 1 - pow(i / 10, 2) - pow(j / 10, 2)) if (q >= 0)
    floor_at(width / 2 + egg_length / 2 * i / 10, last_egg_y + egg_diameter / 2 * j / 10) + egg_diameter / 2 * sqrt(q)])
  - egg_diameter / 2;

// Units stack this far apart: room to roll the front egg up onto the lip,
// and for the back egg, where the floor is highest.
height = max(lip_top, back_floor) + egg_diameter + headroom;

// The walls' S-curve: two arcs of radius lean_r, the first turning inwards
// from upright by lean_turn, the second turning back to upright, wall_lean
// in from where it started, which puts the wall's top on the rail. It runs from lean_start_z to lean_end_z, and the
// wall is upright again above that, to the top.
wall_lean = (width - rail_spacing) / 2 - wall_thickness / 2;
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

// Teeth run along the full-height part of the side walls, from behind the
// front curve to where the back curves in: the middle one at
// stack_origin_y (or in the middle of that span), and as many either side
// as fit, up to the stacking spec's seven in all.
tooth_positions = 7;        // teeth on each side at most, by the stacking spec
full_height_y = cutaway_length + front_curve_length;
tooth_pitch = tooth_base_length + tooth_gap;
teeth_front_y = full_height_y + tooth_end_margin;
teeth_back_y = back_curve_y - tooth_end_margin;
middle_tooth_y = stack_origin_y > 0 ? stack_origin_y : (teeth_front_y + teeth_back_y) / 2;
teeth_each_side = min((tooth_positions - 1) / 2,
  floor((min(middle_tooth_y - teeth_front_y, teeth_back_y - middle_tooth_y) - tooth_base_length / 2) / tooth_pitch));
teeth = 2 * teeth_each_side + 1;
first_tooth_y = middle_tooth_y - teeth_each_side * tooth_pitch;
function tooth_y(i) = first_tooth_y + i * tooth_pitch;

// A notch is the tooth grown by tooth_clearance. The floor has to be thick
// enough over the front notch, at its inner edge, where the floor is lowest.
notch_width = wall_thickness + 2 * tooth_clearance;
notch_depth = tooth_height + tooth_clearance;
notch_inner_x = tooth_x + notch_width / 2;
chamfer_steps = max(1, ceil(top_chamfer / chamfer_step));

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
assert(wall_lean > 0, "the lane is too narrow for rail_spacing: the walls would have to step outwards");
assert(lean_start_z > lip_top, "the walls' S-curve is too tall: reduce wall_lean_angle");
// The back egg's oval outline, seen from the front, has to clear the walls'
// S-curve all the way up from its middle.
assert(min([for (i = [0 : 20]) let(dz = egg_diameter / 2 * i / 20)
         lane_width / 2 - wall_x(back_floor + egg_diameter / 2 + dz)
           - egg_length / 2 * sqrt(1 - pow(2 * dz / egg_diameter, 2))]) > 0,
       "the walls come in too far, too low, and would catch the ends of the back eggs: reduce wall_lean_angle or widen the lane");
assert(cutaway_length >= front_corner_radius, "cutaway_length must reach past the rounded front corners");
assert(front_curve_length > 0, "front_curve_length must be more than 0");
assert(teeth >= 3, "there's no room for three teeth on each side: move stack_origin_y, or lengthen the unit");
assert(tooth_top_length > 0 && tooth_top_length < tooth_base_length, "tooth_top_length must be between 0 and tooth_base_length");
assert(tooth_x - notch_width / 2 - notch_chamfer >= wall_thickness,
       "the notches' chamfered mouths cut into the walls of the unit above: widen the lane or reduce notch_chamfer");
assert(top_chamfer >= 0 && top_chamfer < wall_thickness / 2, "top_chamfer must be less than half wall_thickness");
assert(bottom_chamfer >= 0 && bottom_chamfer < wall_thickness, "bottom_chamfer must be less than wall_thickness");
assert(back_cut >= 0 && back_cut < back_radius / 2, "back_cut must be less than a quarter of the width");
assert(floor_over_notch >= notch_depth + 1, "the floor is too thin over the front notches: reduce tooth_height or move the teeth back");
assert(hole_angle >= 45 && hole_angle < 90, "hole_angle must be at least 45 degrees, or the holes' tops overhang too far to print");
assert(len(hole_centres) > 0, "there's no room for any diamond holes: reduce hole_width or the gaps");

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
    // The bottom chamfer: everything outside a slope from the outline, shrunk
    // by bottom_chamfer, on the bed up to the full outline bottom_chamfer
    // higher. The outline is convex, so the hull gives an even slope.
    if (bottom_chamfer > 0) difference() {
      translate([0, 0, -1]) linear_extrude(bottom_chamfer + 1) plan(1);
      hull() {
        translate([0, 0, -1]) linear_extrude(1) plan(-bottom_chamfer);
        translate([0, 0, bottom_chamfer]) linear_extrude(1) plan(overlap);
      }
    }
    // The back cut: everything below a 45 degree line from back_cut in from
    // the back, on the bed, to back_cut up the back.
    if (back_cut > 0)
      translate([-1, 0, 0]) extrude_along_x(width + 2)
        polygon([[unit_length - back_cut - 1, -1], [unit_length + 1, -1], [unit_length + 1, back_cut + 1]]);
  }
}

// An egg lying across the lane, n eggs back from the front, in a unit whose
// bottom is at z.
module egg(n, z) {
  y = front_egg_y + n * egg_diameter;
  translate([width / 2, y, z + floor_top(y) + egg_diameter / 2])
    scale([egg_length / egg_diameter, 1, 1]) sphere(d = egg_diameter, $fn = 48);
}

module assembly() {
  for (s = [0 : preview_stack - 1]) translate([0, 0, s * height]) {
    color("wheat") unit();
    if (show_eggs)
      for (n = [0 : eggs - 1]) %egg(n, 0);
  }
}

if (part == "unit") unit();
else assembly();
