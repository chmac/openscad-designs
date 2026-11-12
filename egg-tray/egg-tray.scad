// Stackable egg dispenser: one lane, as long as fits diagonally on the print
// bed. Eggs lie on their sides across the lane and roll forwards down the
// sloping floor to a lip at the front. A low wall runs round the sides and
// back. Three slim towers stand along each side wall, flaring inwards over
// the lane at the top, and a flat bar across the top joins each pair of
// towers. The low wall curves up into each tower, front and back, in a
// fillet that meets the tower where its top starts to flare. In front of the
// front tower, the wall is cut down to the lip's height and one smooth curve
// takes it from there up into the tower. Each bar end sits in a pocket in the top of its tower, flush with
// the top, so from outside it's hidden behind the tower. A pin stands in each pocket: the bar's holes press onto
// the pins, and the part of each pin above the bar drops into a socket under
// the matching tower of the unit above. Between the towers the sides are
// open, so you can get at the eggs.
// X runs across the width, Y from the front (y = 0) to the back
// (y = length) and Z up. Seen from above, the back end is a semicircle and
// the front corners are rounded: that lets the unit reach further into the
// bed's corners when it's turned 45 degrees. The floor is solid, thin at the
// front and thicker at the back, with a slot down the middle; the slicer
// fills it with infill. Besides falling towards the front, it rises towards
// the walls all the way round, like a shallow dish: across the width that
// keeps the eggs centred, round the back it follows the curve, and at the
// front it slows the eggs before they reach the lip. The side walls are cut
// down at the front so you can get your fingers round the front egg.
// Printing: the base as modelled, flat bottom on the bed, turned 45 degrees
// in the slicer to lie along the bed's diagonal. The bars print flat. Nothing
// needs support: the fillets stand on the low wall, the towers' tops flare
// inwards at tower_flare_angle, and the sockets open onto the bed.

// --- Part ---
part = "assembly";          // [base, bar, assembly] which part to show; assembly is a stack with the bars fitted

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
side_wall_height = 20;      // mm, of the low wall round the sides and back, above the middle of the floor
floor_thickness = 3;        // mm, at the front, where the floor is thinnest
front_lip_height = 12;      // mm, above the floor; stops the front egg
cutaway_length = 42;        // mm, from the front: the side walls are cut down to the lip's height this far back, then curve up into the front tower
front_curve_length = 20;    // mm, front to back, of the curve from the cutaway up into the front tower; sets where the front tower stands
floor_slot_width = 15;      // mm, slot down the middle of the floor; 0 for none
floor_slot_inset = 15;      // mm, from the inside of the front and back walls to the slot's ends
floor_step = 0.2;           // mm, the floor's rise towards the walls is built in steps this high; about a layer height

// --- Towers (three along each side wall: at the front and back of its straight part, and halfway between) ---
tower_length = 12;          // mm, front to back
tower_out = 0;              // mm, how far a tower sticks out from the outside of the wall; the wall's thickness plus this is the tower's. Raise it if the towers are too flexible
tower_reach = 7;            // mm, how far a tower's top flares in over the lane from the inside of the wall
tower_flare_angle = 60;     // degrees from horizontal, the slope of the flare's underside
tower_band = 2;             // mm, height of the flare's straight inside face, below the bar's pocket

// --- Pins and bars (a pin in a pocket in each tower's top; a bar across each pair presses onto them) ---
pin_diameter = 5;           // mm
key_height = 3.5;           // mm, how far a pin sticks up above its bar, into the socket of the unit above, including the chamfer
pin_chamfer = 1;            // mm, 45 degree chamfer round the pin's top, to guide it into its socket
pin_clearance = 1;          // mm, added to the pin's diameter and to key_height for the socket, so it drops in loosely
socket_chamfer = 1;         // mm, 45 degree chamfer round the socket's mouth, which takes out first-layer squish and guides the pin in
bar_thickness = 4;          // mm, and the depth of the pockets in the towers' tops
bar_width = 9;              // mm
bar_clearance = 0.4;        // mm, added to bar_width for the pockets
bar_hole_fit = -0.1;        // mm, added to pin_diameter for the bar's holes; negative for a press fit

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
// The towers stick out further, but they and their flared feet stay on the
// straight part of the sides, which is far enough from the ends to clear the
// bed's edges.
function corner_reach(r) = width / 2 - (2 - sqrt(2)) * r;
max_length = (bed_size - 2 * bed_margin) * sqrt(2) - corner_reach(back_radius) - corner_reach(front_corner_radius);
unit_length = length > 0 ? length : floor(max_length);

// Height of the floor along its middle, ignoring its rise towards the walls.
// It rises towards the walls over cross_reach, half the lane's width, by
// cross_rise at the walls.
function floor_top(y) = floor_thickness + y * slope;
cross_reach = width / 2 - wall_thickness;
cross_rise = cross_reach * tan(cross_slope_angle);
floor_steps = max(1, ceil(cross_rise / floor_step));
lip_top = floor_top(0) + front_lip_height;

// Units stack this far apart: room to roll the front egg up onto the lip.
// The towers run to the full height; the bars sit in pockets in their tops,
// a bar's thickness deep, so the bars' undersides are at bar_bottom.
height = lip_top + egg_diameter + headroom;
bar_bottom = height - bar_thickness;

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

// Each tower's top starts to flare in at flare_z. The low wall's top curves up
// into the tower in a quarter-circle fillet that meets it there, so the
// fillet's radius is the height from the wall's top to flare_z, measured at
// the tower's face.
flare_z = bar_bottom - tower_band - tower_reach * tan(tower_flare_angle);
function wall_top(y) = floor_top(y) + side_wall_height;
function fillet_r(y) = flare_z - wall_top(y);

// In front of the front tower the wall rises from the lip's height at the
// end of the cutaway to flare_z at the tower's face in one quarter ellipse,
// level where it starts and upright where it meets the tower.
front_curve_height = flare_z - lip_top;

// Towers: the front one where the front curve puts it; the back one as far
// back as it goes with its fillet ending before the wall curves in (a face at
// y has its fillet reaching fillet_r(y) beyond it, which this solves for);
// and one halfway between.
back_curve_y = unit_length - back_radius;
fillet_r0 = flare_z - floor_thickness - side_wall_height;   // fillet_r(0)
tower_ys = let(y0 = cutaway_length + front_curve_length + tower_length / 2,
               y2 = (back_curve_y - fillet_r0) / (1 - slope) - tower_length / 2)
  [y0, (y0 + y2) / 2, y2];
// The pins stand as far out as leaves 1 mm of tower outside the bar's pocket
// at the top and outside the socket at the bottom. The sockets reach in
// under the wall, into the floor; the towers' tops flare inwards to carry
// the pockets.
socket_d = pin_diameter + pin_clearance;
socket_depth = key_height + pin_clearance;
pocket_width = bar_width + bar_clearance;
pin_x = -tower_out + 1 + max(pocket_width / 2, socket_d / 2 + socket_chamfer);   // on the left; mirrored on the right
tower_inner_x = wall_thickness + tower_reach;
// The floor, at the front tower's socket, where it reaches furthest into the
// lane: the lowest the floor is over any socket.
socket_inner_x = pin_x + socket_d / 2 + socket_chamfer;
floor_over_socket = floor_top(tower_ys[0] - socket_d / 2 - socket_chamfer)
  + (cross_reach - (socket_inner_x - wall_thickness)) * tan(cross_slope_angle) - floor_step;
pin_spacing = width - 2 * pin_x;

echo(str("Unit: ", width + 2 * tower_out, " x ", unit_length, " x ", height, " mm, holds ", eggs,
         " eggs; bars ", pin_spacing + bar_width, " mm long, holes ", pin_spacing, " mm apart"));

assert(length == 0 || length <= max_length, str("length is too long to fit the bed diagonally; at most ", max_length));
assert(height <= bed_height, "the unit is too tall for the printer");
assert(eggs >= 1, "the lane is too short for an egg");
assert(front_corner_radius >= 0 && front_corner_radius <= width / 2, "front_corner_radius must be between 0 and half the width");
assert(floor_top(tower_ys[2] + tower_length / 2) + egg_diameter < bar_bottom,
       "an egg doesn't fit under the back bar: reduce slope_angle or increase headroom");
assert(cross_slope_angle >= 0 && cross_rise < front_lip_height, "cross_slope_angle is too steep: the floor at the sides comes up past the front lip");
assert(front_lip_height < egg_diameter / 2,
       "front_lip_height should be under half an egg, or the front egg is hard to lift out");
assert(side_wall_height >= 0.4 * egg_diameter,
       "side_wall_height is too low: eggs' ends could ride up over it and out between the towers");
assert(side_wall_height + floor_top(unit_length) < bar_bottom, "side_wall_height comes up past the towers");
assert(front_curve_length > 0, "front_curve_length must be more than 0");
assert(tower_ys[2] - tower_ys[0] > 2 * tower_length, "the towers overlap: reduce cutaway_length or tower_length");
assert(fillet_r(tower_ys[2] + tower_length / 2) > 0,
       "the low wall comes up past where the towers' tops flare at the back: reduce side_wall_height or tower_reach");
assert(floor_over_socket >= socket_depth + 1, "the floor is too thin over the front sockets: reduce pin_diameter or key_height");
assert(socket_d + 2 * socket_chamfer <= tower_length, "the sockets are longer than the towers: increase tower_length");
assert(pin_x + pin_diameter / 2 + 1 <= tower_inner_x,
       "the towers' tops don't reach in far enough to carry the pins: increase tower_reach");
assert(tower_flare_angle >= 45 && tower_flare_angle < 90,
       "tower_flare_angle must be at least 45 degrees, or the towers' tops overhang too far to print");
assert(pocket_width + 2 <= tower_length,
       "the pockets leave less than 1 mm of tower in front of and behind the bars: increase tower_length or reduce bar_width");
assert(bar_width - pin_diameter >= 3, "the bars are too narrow round their holes: increase bar_width or reduce pin_diameter");

// The unit's outline seen from above, grown by d (negative shrinks it).
module plan(d = 0) {
  offset(delta = d) hull() {
    translate([width / 2, unit_length - back_radius]) circle(r = back_radius);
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

// A chamfered round pin standing on z = 0, h high overall.
module chamfered_pin(d, h, chamfer) {
  cylinder(d = d, h = h - chamfer + overlap);
  translate([0, 0, h - chamfer]) cylinder(d1 = d, d2 = d - 2 * chamfer, h = chamfer);
}

// The floor. Its rise towards the walls depends on the distance in from the
// nearest wall, so it follows the curves at the front and back. It's built
// as nested rings, each a step higher than the one inside it, then sheared
// so it all rises towards the back, and cut off flat at z = 0.
module floor_solid() {
  below = unit_length * slope + 1;    // depth below z = 0 that the shear lifts back up
  intersection() {
    linear_extrude(height) plan(-wall_thickness + overlap);
    on_slope() translate([0, 0, -below]) {
      linear_extrude(below + floor_thickness) plan(-wall_thickness + overlap);
      for (i = [1 : floor_steps]) {
        inset = cross_reach * i / floor_steps;
        linear_extrude(below + floor_thickness + (cross_reach - inset) * tan(cross_slope_angle) + overlap,
                       convexity = convexity)
          difference() {
            plan(-wall_thickness + overlap);
            plan(-wall_thickness - inset);
          }
      }
    }
  }
}

// The low wall round the sides and back: its top follows the floor's slope,
// side_wall_height above the middle of the floor.
module low_wall() {
  below = unit_length * slope + 1;
  intersection() {
    linear_extrude(height, convexity = convexity) difference() {
      plan();
      plan(-wall_thickness);
    }
    on_slope() translate([-1, -1, -below]) cube([width + 2, unit_length + 2, below + floor_thickness + side_wall_height]);
  }
}

// A tower on the left wall, centred on y, with its pin standing in the
// bottom of its pocket (the pocket is cut in base()). It's as thick as the
// wall plus tower_out, and seen from the front its top flares in over the
// lane at tower_flare_angle up to a short straight band under the pocket.
// Front and back, the low wall's top curves up into it in a quarter-circle
// fillet, reaching down a little below the wall's top so its thin end stays
// on the wall as the wall slopes. On the front tower, the front fillet is the
// front curve instead.
module tower(y, front = false) {
  translate([0, y + tower_length / 2, 0]) rotate([90, 0, 0]) linear_extrude(tower_length)
    polygon([[-tower_out, 0],
             [wall_thickness, 0],
             [wall_thickness, flare_z],
             [tower_inner_x, bar_bottom - tower_band],
             [tower_inner_x, height],
             [-tower_out, height]]);
  translate([-tower_out, 0, 0]) extrude_along_x(tower_out + wall_thickness) {
    for (side = [-1, 1]) {
      face = y + side * tower_length / 2;
      r = fillet_r(face);
      if (front && side < 0)
        front_curve();
      else
        translate([face, wall_top(face)]) mirror([side < 0 ? 1 : 0, 0])
          difference() {
            translate([-overlap, -r * slope - overlap]) square([r + overlap, r + r * slope + overlap]);
            translate([r, r]) circle(r = r);
          }
    }
  }
  translate([pin_x, y, bar_bottom - overlap]) chamfered_pin(pin_diameter, bar_thickness + key_height + overlap, pin_chamfer);
}

// The material under the front curve, in (y, z): from the lip's height at the
// end of the cutaway up to flare_z at the front tower's face.
module front_curve() {
  difference() {
    translate([cutaway_length, 0]) square([front_curve_length + overlap, flare_z]);
    translate([cutaway_length, flare_z]) scale([front_curve_length, front_curve_height]) circle(r = 1);
  }
}

// The pocket in the top of a tower that the bar's end sits in: round at the
// outer end, round the pin, and open towards the lane.
module pocket(y) {
  translate([0, 0, bar_bottom]) linear_extrude(bar_thickness + 1) hull() {
    translate([pin_x, y]) circle(d = pocket_width);
    translate([pin_x, y - pocket_width / 2]) square([tower_inner_x + 1 - pin_x, pocket_width]);
  }
}

// The socket under a tower, for the pin of the unit below, with a chamfered
// mouth.
module socket(y) {
  translate([pin_x, y, -overlap]) {
    cylinder(d = socket_d, h = socket_depth + overlap);
    cylinder(d1 = socket_d + 2 * socket_chamfer, d2 = socket_d, h = socket_chamfer + overlap);
  }
}

module base() {
  difference() {
    union() {
      floor_solid();
      difference() {
        low_wall();
        // Cutaway: the walls come down to the lip's height at the front,
        // then follow the front curve up to the front tower.
        translate([-1, 0, 0]) extrude_along_x(width + 2) difference() {
          translate([-1, lip_top]) square([tower_ys[0] - tower_length / 2 + 1, height]);
          front_curve();
        }
      }
      both_sides() for (i = [0 : 2]) tower(tower_ys[i], front = i == 0);
    }
    both_sides() for (y = tower_ys) {
      socket(y);
      pocket(y);
    }
    if (floor_slot_width > 0)
      translate([0, 0, -1]) linear_extrude(height + 2) hull()
        for (y = [wall_thickness + floor_slot_inset + floor_slot_width / 2,
                  unit_length - wall_thickness - floor_slot_inset - floor_slot_width / 2])
          translate([width / 2, y]) circle(d = floor_slot_width);
  }
}

// A bar, lying flat, with its holes on the X axis, the first at the origin.
// Its ends are rounded round the holes.
module bar() {
  linear_extrude(bar_thickness) difference() {
    hull() for (x = [0, pin_spacing]) translate([x, 0]) circle(d = bar_width);
    for (x = [0, pin_spacing]) translate([x, 0]) circle(d = pin_diameter + bar_hole_fit);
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
    color("wheat") base();
    for (y = tower_ys) color("peru") translate([pin_x, y, bar_bottom]) bar();
    if (show_eggs)
      for (n = [0 : eggs - 1]) %egg(n, 0);
  }
}

if (part == "base") base();
else if (part == "bar") bar();
else assembly();
