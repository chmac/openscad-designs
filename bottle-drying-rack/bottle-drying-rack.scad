// Bottle drying rack: sits over the lip of a sink and holds an upside-down
// bottle with an oval cross-section. Modelled the right way up, with X across
// the width, Y from the front (y = 0) to the back (y = depth) and Z up.
// The back is one flat face at y = depth: a solid wall at the bottom, then a
// frame of two posts and a top rail. Flip the rack onto its back to print.
// Printed that way, layers build from the back towards the front, so every
// face that points backwards is kept at 45 degrees or steeper.
// The cross bar is a separate part that stops the bottle tipping forward. It
// curves round in front of the bottle and its ends plug into a honeycomb cell
// on each side. It's modelled in place; for printing it's lowered onto the
// bed as it is, with its bottom (the bar and the plugs' flat bottoms) flat.

// --- Part ---
part = "assembly";          // [rack, cross_bar, assembly] which part to show; assembly is the rack with the cross bar fitted

// --- Overall ---
inner_width = 80;           // mm, between the side walls
depth = 140;                // mm, front to back, including the back wall

// --- Base ---
foot_size = 10;             // mm, square section of the front and back feet, full width
plate_thickness = 3;        // mm, the sloping plate between the feet
slope_angle = 8;            // degrees, plate falls towards the front so water runs off
front_overhang = 15;        // mm, how far the plate sticks out in front of the front foot
drip_lip_height = 3;        // mm, how far the drip lip hangs below the plate's front edge
drip_lip_thickness = 2;     // mm, front to back

// --- Side walls (stand on the plate at each side, top flush with the arms' tops) ---
side_wall_thickness = 5;    // mm

// --- Back wall ---
back_wall_thickness = 3;    // mm

// --- Bars (rise from the side walls, then curve back to the back face) ---
bar_size = 5;               // mm, square section
bar_count = 2;              // per side, spread from the front to just in front of the back wall
bar_top_height = 230;       // mm, top of every bar, measured above the plate's top surface at the back
hex_size = 35;              // mm, honeycomb cell size across the flats (centre to centre), filling the space inside the front bar

// --- Arms (one from each side wall, back and front faces angled in at 45 degrees, hold the bottle's neck) ---
arm_distance = 80;          // mm, from the back face to an arm's back face where it leaves the side wall
arm_gap = 20;               // mm, between the arms' tips in the middle
arm_height = 33;            // mm, above the plate's top surface where they leave the side walls; they follow its slope
arm_tip_height = 8;         // mm, height of the tip; the underside rises at 45 degrees from the plate to the tip
arm_thickness = 0;          // mm, front to back at the tip; 0 brings the back and front faces to a point

// --- Cross bar (separate part, curves forward round the bottle, its ends plug into the honeycomb) ---
cross_bar_row = 4;          // which cell the ends plug into, counting from 0 up the column of whole cells just behind the front bar
cross_bar_reach = 25;       // mm, from the front of the front bars to the inside face of the cross bar at its middle
cross_bar_thickness = 5;    // mm, in plan, and of the legs along the outside of the side panels
cross_bar_height = 10;      // mm, height of the bar; level with the bottom of the plugs
plug_clearance = 0;         // mm, gap all round between a plug's wide end and its honeycomb cell; negative for a tighter fit
plug_taper = 1;             // mm, how much smaller each side of a plug is at its inner end, so it wedges into the cell

// --- Finish ---
fillet_radius = 3;          // mm, rounds the inside corners where walls, frame and honeycomb meet

// ============================================================
// Parameters end here. Nothing below this line is meant to be edited.
// ============================================================

$fn = 128;

width = inner_width + 2 * side_wall_thickness;
rise = depth * tan(slope_angle);    // how much higher the plate is at the back than the front
overlap = 0.01;             // avoids coincident faces in the union

// Height of the plate's top and bottom surfaces at a distance y from the front.
function plate_top(y) = foot_size + plate_thickness + rise * y / depth;
function plate_bottom(y) = foot_size + rise * y / depth;

// The bars end at the back face, so that is where their tops are measured from.
bar_top_z = plate_top(depth) + bar_top_height;

// The side walls' tops are flush with the arms' tops, and the back wall comes
// up to meet them at the back.
side_wall_height = arm_height;
back_wall_height = plate_top(depth) + side_wall_height;

// Each arm's back face leaves the side wall's inner face at arm_root_y and
// runs inwards and forwards at 45 degrees, so it comes as far forward as it
// reaches inwards.
arm_root_y = depth - arm_distance;
arm_reach = (inner_width - arm_gap) / 2;
arm_tip_x = side_wall_thickness + arm_reach;
arm_tip_back_y = arm_root_y - arm_reach;
arm_tip_front_y = arm_tip_back_y - arm_thickness;
// The front face mirrors the back face, running back inwards at 45 degrees
// from the side wall to the tip.
arm_front_root_y = arm_tip_front_y - arm_reach;

// The first bar is flush with the front, the last sits against the back wall.
first_bar_y = bar_size / 2;
last_bar_y = depth - back_wall_thickness - bar_size / 2;
function bar_y(i) =
  bar_count == 1 ? first_bar_y
                 : first_bar_y + i * (last_bar_y - first_bar_y) / (bar_count - 1);

// How far back a 45 degree chamfer starting at (y, z) runs before it meets
// the underside of the plate, which rises towards the back.
function chamfer_run(y, z) = (plate_bottom(y) - z) / (1 - rise / depth);

lip_chamfer_end = drip_lip_thickness + chamfer_run(drip_lip_thickness, plate_bottom(0) - drip_lip_height);
foot_chamfer_end = front_overhang + foot_size + chamfer_run(front_overhang + foot_size, 0);
// The back foot's front face mirrors it, running forwards at 45 degrees up to
// the plate.
back_foot_chamfer_start = depth - foot_size - plate_bottom(depth - foot_size) / (1 + rise / depth);

// The front bar has the largest bend, so its straight part is the shortest.
assert(bar_top_z - bar_size / 2 - (depth - first_bar_y) > plate_top(first_bar_y) + side_wall_height,
       "bar_top_height is too low: the front bar would bend before it clears the side wall");
assert(lip_chamfer_end < front_overhang, "the drip lip's chamfer runs into the front foot: reduce drip_lip_height");
assert(foot_chamfer_end < back_foot_chamfer_start, "the feet's chamfers run into each other");
assert(drip_lip_height < foot_size, "drip_lip_height must be less than foot_size, or the lip reaches the ground");
assert(arm_tip_height > 0 && arm_tip_height <= arm_height, "arm_tip_height must be more than 0 and at most arm_height");
assert(arm_gap >= 0 && arm_gap < inner_width, "arm_gap must be between 0 and inner_width");
assert(arm_front_root_y >= 0,
       "the arms run out past the front of the rack: increase arm_gap, reduce arm_thickness or reduce arm_distance");

// Extrudes a 2D shape drawn in (y, z) along +X.
module extrude_along_x(length) {
  rotate([90, 0, 90]) linear_extrude(length) children();
}

// Shears children built on a flat plate (z = 0) so that z = 0 lands on the
// plate's top surface; vertical faces stay vertical.
module on_plate() {
  multmatrix([[1, 0, 0, 0],
              [0, 1, 0, 0],
              [0, rise / depth, 1, plate_top(0)],
              [0, 0, 0, 1]])
    children();
}

// 2D fillet for an inside corner at the origin, with the two faces it joins
// running along the negative x and y sides; it fills the corner out to r.
module fillet_2d(r) {
  difference() {
    translate([-overlap, -overlap]) square(r + overlap);
    translate([r, r]) circle(r = r);
  }
}

// Feet and sloping plate as one profile. The back foot is taller than the
// front one because the plate is higher at the back. The plate overhangs the
// front foot, and a lip hangs down from its front edge as a drip edge, so
// water drips off there instead of creeping back under the plate. The back
// faces of the lip and the front foot are chamfered at 45 degrees up to the
// plate, so they print without support on the rack's back, and the back
// foot's front face is chamfered the same way to match.
module base() {
  extrude_along_x(width)
    polygon([
      [0, plate_bottom(0) - drip_lip_height],
      [drip_lip_thickness, plate_bottom(0) - drip_lip_height],
      [lip_chamfer_end, plate_bottom(lip_chamfer_end)],
      [front_overhang, plate_bottom(front_overhang)],
      [front_overhang, 0],
      [front_overhang + foot_size, 0],
      [foot_chamfer_end, plate_bottom(foot_chamfer_end)],
      [back_foot_chamfer_start, plate_bottom(back_foot_chamfer_start)],
      [depth - foot_size, 0],
      [depth, 0],
      [depth, plate_top(depth)],
      [0, plate_top(0)],
    ]);
}

// A wall with its bottom and top both following the slope of the plate.
module side_wall() {
  extrude_along_x(side_wall_thickness)
    polygon([
      [0, plate_top(0) - overlap],
      [depth, plate_top(depth) - overlap],
      [depth, plate_top(depth) + side_wall_height],
      [0, plate_top(0) + side_wall_height],
    ]);
}

module back_wall() {
  translate([0, depth - back_wall_thickness, 0])
    cube([width, back_wall_thickness, back_wall_height]);
}

// Frame in the back plane above the wall: a post over each side wall, rising
// to the tops of the bars, and a rail across the top where the bars end.
module back_frame() {
  for (x = [side_wall_thickness / 2, width - side_wall_thickness / 2])
    translate([x - bar_size / 2, depth - bar_size, 0])
      cube([bar_size, bar_size, bar_top_z]);
  translate([side_wall_thickness / 2 - bar_size / 2, depth - bar_size, bar_top_z - bar_size])
    cube([width - side_wall_thickness + bar_size, bar_size, bar_size]);
}

// One bar centred at (x, y): straight up from inside the side wall, then a
// quarter-circle bend that ends horizontal, with its end face on the back
// face (y = depth).
module bar(x, y) {
  bend_radius = depth - y;
  bend_z = bar_top_z - bar_size / 2 - bend_radius;   // height of the bend's centre
  start_z = plate_top(y);

  translate([x - bar_size / 2, y - bar_size / 2, start_z])
    cube([bar_size, bar_size, bend_z - start_z + overlap]);

  // rotate_extrude sweeps from +X towards +Y; the matrix maps +X to -Y and
  // +Y to +Z, so the sweep starts at the top of the straight part and ends
  // pointing at the back face.
  translate([x, depth, bend_z])
    multmatrix([[0, 0, -1, 0],
                [-1, 0, 0, 0],
                [0, 1, 0, 0],
                [0, 0, 0, 1]])
      rotate_extrude(angle = 90)
        translate([bend_radius - bar_size / 2, -bar_size / 2])
          square(bar_size);
}

// Outline of the front bar's outside edge in (y, z), closed along the plate
// and the back face: the area the honeycomb is trimmed to.
module front_bar_outline() {
  outer_radius = depth - first_bar_y + bar_size / 2;
  bend_z = bar_top_z - bar_size / 2 - (depth - first_bar_y);
  polygon(concat(
    [[depth, plate_top(depth)], [0, plate_top(0)]],
    [for (a = [0 : 2 : 90]) [depth - outer_radius * cos(a), bend_z + outer_radius * sin(a)]]
  ));
}

// Honeycomb filling the front bar's outline, its walls bar_size wide. Seen
// from the side the cells are pointy at the front and back, with flat edges
// along the top and bottom, so printed on the rack's back no edge is flat.
column_pitch = hex_size * sqrt(3) / 2;
honeycomb_hole_radius = (hex_size - bar_size) / sqrt(3);

// One honeycomb hole in (y, z), pointy at the front and back, corners rounded.
module honeycomb_cell() {
  offset(r = fillet_radius) offset(delta = -fillet_radius)
    circle(r = honeycomb_hole_radius, $fn = 6);
}

module honeycomb(x) {
  translate([x - bar_size / 2, 0, 0])
    extrude_along_x(bar_size)
      difference() {
        front_bar_outline();
        for (col = [-1 : ceil(depth / column_pitch) + 1], row = [-1 : ceil(bar_top_z / hex_size) + 1])
          translate([col * column_pitch, (row + (col % 2) / 2) * hex_size])
            honeycomb_cell();
      }
}

module bars() {
  for (x = [side_wall_thickness / 2, width - side_wall_thickness / 2])
    for (i = [0 : bar_count - 1])
      bar(x, bar_y(i));
}

// The left arm in plan, before trimming: its back and front faces carried
// on far past the side wall, so insetting it only moves those two faces and
// the tip.
module arm_plan_untrimmed() {
  far = depth;
  polygon(concat(
    [[side_wall_thickness - far, arm_root_y + far], [arm_tip_x, arm_tip_back_y]],
    arm_thickness > 0 ? [[arm_tip_x, arm_tip_front_y]] : [],
    [[side_wall_thickness - far, arm_front_root_y - far]]
  ));
}

// The left arm in plan: a wedge pointing in from the side wall's inner face,
// its back face running inwards and forwards at 45 degrees and its front face
// mirroring it, inwards and backwards, to a tip arm_gap / 2 from the middle
// (with a face arm_thickness long there, if any). The root carries on into
// the side wall, trimmed at its outer face and the front of the rack.
module arm_profile() {
  intersection() {
    arm_plan_untrimmed();
    square([width, depth]);
  }
}

// The left arm's outer shape on a flat plate (z = 0): the wedge in plan,
// arm_height tall, with its underside cut away at 45 degrees, rising from the
// plate towards the side wall up to arm_tip_height below the top at the tip.
module left_arm_envelope_flat() {
  tip_bottom_z = arm_height - arm_tip_height;
  intersection() {
    translate([0, 0, -overlap])
      linear_extrude(arm_height + overlap) arm_profile();
    // everything above the 45 degree line through the tip's bottom corner, drawn in (x, z)
    translate([0, depth + 1, 0])
      rotate([90, 0, 0])
        linear_extrude(depth + 2)
          polygon([
            [-1, -overlap],
            [arm_tip_x - tip_bottom_z - overlap, -overlap],
            [arm_tip_x + 1, tip_bottom_z + 1],
            [arm_tip_x + 1, arm_height + 1],
            [-1, arm_height + 1],
          ]);
  }
}

// Rounds the corners of a window cut out of a panel, the same way the
// honeycomb cells are rounded, so the bars left round it blend into each
// other and into the walls.
module rounded_window() {
  offset(r = fillet_radius) offset(delta = -fillet_radius) children();
}

// The opening through the arm's top, in plan: the wedge inset bar_size from
// its back and front faces and tip, running right up to the side wall.
module arm_top_window() {
  rounded_window()
    intersection() {
      offset(delta = -bar_size) arm_plan_untrimmed();
      translate([side_wall_thickness, 0]) square([width, depth]);
    }
}

// The arm's back face, drawn flat in (u, v): u runs along the face from the
// side wall to the tip, v is height above the plate. The face is carried on
// past the side wall (u < 0) and below the plate (v < 0) before insetting,
// so its window runs right up to both.
module arm_back_panel_2d() {
  face_length = arm_reach * sqrt(2);
  tip_bottom_z = arm_height - arm_tip_height;
  far = depth;
  face = [
    [-far, arm_height],
    [face_length, arm_height],
    [face_length, tip_bottom_z],
    [face_length - (tip_bottom_z + far) * sqrt(2), -far],   // the underside, rising 1 in sqrt(2) along the face
    [-far, -far],
  ];
  difference() {
    intersection() {
      polygon(face);
      translate([-side_wall_thickness * sqrt(2), 0])
        square([face_length + side_wall_thickness * sqrt(2), arm_height]);
    }
    rounded_window()
      intersection() {
        offset(delta = -bar_size) polygon(face);
        square([face_length, arm_height]);
      }
  }
}

// The back panel in place: bar_size thick, its outside face on the arm's
// back face, running in from the side wall.
module arm_back_panel() {
  translate([side_wall_thickness, arm_root_y, 0])
    rotate([0, 0, -45])
      rotate([90, 0, 0])
        linear_extrude(bar_size) arm_back_panel_2d();
}

// The left arm on a flat plate: four panels bar_size thick, one in each face
// of the outer shape (top, back, front and underside), each with a rounded
// window cut out of it. Where they overlap they leave four bars meeting at
// the tip, along the top of the back and front faces and the two edges of the
// underside, with rounded corners where they meet the side wall, the plate
// and each other. Printed on the rack's back, the upper bars lean at 45
// degrees and the lower bars at about 55 degrees off vertical; nothing
// bridges.
module left_arm_flat() {
  tip_bottom_z = arm_height - arm_tip_height;
  underside_x = arm_tip_x - tip_bottom_z;    // where the underside meets the plate
  mid_y = arm_tip_back_y - arm_thickness / 2;
  intersection() {
    left_arm_envelope_flat();
    union() {
      // top
      translate([0, 0, arm_height - bar_size])
        linear_extrude(bar_size + overlap)
          difference() { arm_profile(); arm_top_window(); }
      // underside: a slab bar_size thick above the cut, under the top's frame
      intersection() {
        translate([0, 0, -1])
          linear_extrude(arm_height + 2)
            difference() { arm_profile(); arm_top_window(); }
        translate([0, depth + 1, 0])
          rotate([90, 0, 0])
            linear_extrude(depth + 2)
              polygon([
                [underside_x - 1, -1],
                [arm_tip_x + 1, tip_bottom_z + 1],
                [arm_tip_x + 1, tip_bottom_z + 1 + bar_size * sqrt(2)],
                [underside_x - 1, -1 + bar_size * sqrt(2)],
              ]);
      }
      // back, and the front mirroring it about the tip
      arm_back_panel();
      translate([0, 2 * mid_y, 0]) mirror([0, 1, 0]) arm_back_panel();
    }
  }
}

// Both arms, built flat and then sheared onto the plate.
module arms() {
  on_plate() {
    left_arm_flat();
    translate([width, 0, 0]) mirror([1, 0, 0]) left_arm_flat();
  }
}

// Fillets on the left half, built flat and sheared onto the plate: along the
// foot of the side wall's inner face, along the foot of the back wall, and up
// the inside corner where the two walls meet.
module left_wall_fillets_flat() {
  back_wall_front_y = depth - back_wall_thickness;
  // side wall to plate, running front to back
  translate([side_wall_thickness, back_wall_front_y, 0])
    rotate([90, 0, 0])
      linear_extrude(back_wall_front_y) fillet_2d(fillet_radius);
  // back wall to plate, running across to the middle
  translate([side_wall_thickness, 0, 0])
    extrude_along_x(inner_width / 2)
      translate([back_wall_front_y, 0]) mirror([1, 0]) fillet_2d(fillet_radius);
  // side wall to back wall, running up the corner
  translate([side_wall_thickness, back_wall_front_y, 0])
    linear_extrude(side_wall_height)
      mirror([0, 1]) fillet_2d(fillet_radius);
}

// Fillets in the left half of the back frame, in the plane of the back face:
// where the post's inner face meets the top of the back wall, and where it
// meets the underside of the top rail.
module left_frame_fillets() {
  post_inner_x = side_wall_thickness / 2 + bar_size / 2;
  translate([post_inner_x, depth, back_wall_height])
    rotate([90, 0, 0])
      linear_extrude(back_wall_thickness) fillet_2d(fillet_radius);
  translate([post_inner_x, depth, bar_top_z - bar_size])
    rotate([90, 0, 0])
      linear_extrude(bar_size) mirror([0, 1]) fillet_2d(fillet_radius);
}

module fillets() {
  on_plate() {
    left_wall_fillets_flat();
    translate([width, 0, 0]) mirror([1, 0, 0]) left_wall_fillets_flat();
  }
  left_frame_fillets();
  translate([width, 0, 0]) mirror([1, 0, 0]) left_frame_fillets();
}

module rack() {
  base();
  side_wall();
  translate([width - side_wall_thickness, 0, 0]) side_wall();
  back_wall();
  back_frame();
  bars();
  for (x = [side_wall_thickness / 2, width - side_wall_thickness / 2]) honeycomb(x);
  arms();
  fillets();
}

// --- Cross bar ---

// Front and back faces of the front bar at height z: straight up to the
// bend, then following its quarter circle back.
front_bar_bend_z = bar_top_z - bar_size / 2 - (depth - first_bar_y);
function front_bar_front_y(z) =
  z <= front_bar_bend_z ? first_bar_y - bar_size / 2
    : depth - sqrt(pow(depth - first_bar_y + bar_size / 2, 2) - pow(z - front_bar_bend_z, 2));
function front_bar_back_y(z) =
  z <= front_bar_bend_z ? first_bar_y + bar_size / 2
    : depth - sqrt(pow(depth - first_bar_y - bar_size / 2, 2) - pow(z - front_bar_bend_z, 2));

// The cell each end plugs into: in the honeycomb's second column (the first
// is cut off by the front bar), cross_bar_row cells up.
plug_y = column_pitch;
plug_z = (cross_bar_row + 0.5) * hex_size;
cross_bar_bottom_z = plug_z - (hex_size - bar_size) / 2 + plug_clearance;
// The left side panel's outer face; the legs run along the outside of the panels.
panel_outer_x = side_wall_thickness / 2 - bar_size / 2;

// The bar is half an ellipse, from one leg round to the other, starting level
// with the front bar's front face.
cross_bar_start_y = front_bar_front_y(cross_bar_bottom_z);
cross_bar_rx = width / 2 - panel_outer_x + cross_bar_thickness / 2;
cross_bar_ry = cross_bar_reach + cross_bar_thickness / 2;

assert(cross_bar_reach > 0, "cross_bar_reach must be more than 0");
assert(plug_taper >= 0 && plug_clearance + plug_taper < (hex_size - bar_size) / 4,
       "plug_clearance plus plug_taper is too big: the plugs' inner ends would be tiny");
assert(cross_bar_row >= 0
         && front_bar_back_y(plug_z) < plug_y - honeycomb_hole_radius
         && front_bar_back_y(plug_z + (hex_size - bar_size) / 2) < plug_y - honeycomb_hole_radius / 2,
       "the front bar leans back into the cross bar's cell, so it isn't whole: lower cross_bar_row");

// A plug in (y, z): its cell, less the clearance, and shrunk by a further
// `shrink` on every side except the bottom, which stays put.
module plug_2d(shrink = 0) {
  translate([plug_y, plug_z - shrink]) offset(delta = -plug_clearance - shrink) honeycomb_cell();
}

// A leg seen from the side: the plug's hexagon, and the bar running forward
// from it to the front bar, filleted where they meet.
module leg_2d() {
  offset(r = -fillet_radius) offset(r = fillet_radius)
    union() {
      plug_2d();
      translate([cross_bar_start_y - overlap, cross_bar_bottom_z])
        square([plug_y - cross_bar_start_y + overlap, cross_bar_height]);
    }
}

// The left leg against the outside of the side panel, with its plug through
// the panel, flush with the inside. The plug tapers towards its inner end,
// so it wedges into the cell even if the cell isn't printed quite true. Its
// bottom stays flat, so it still sits flat on the bed when printing.
module left_leg() {
  translate([panel_outer_x - cross_bar_thickness, 0, 0]) extrude_along_x(cross_bar_thickness) leg_2d();
  hull() {
    translate([panel_outer_x - overlap, 0, 0]) extrude_along_x(2 * overlap) plug_2d();
    translate([panel_outer_x + bar_size - overlap, 0, 0]) extrude_along_x(overlap) plug_2d(plug_taper);
  }
}

// The half ellipse in front, the same thickness all round.
module cross_bar_arc() {
  translate([0, 0, cross_bar_bottom_z])
    linear_extrude(cross_bar_height)
      intersection() {
        translate([width / 2, cross_bar_start_y])
          difference() {
            offset(delta = cross_bar_thickness / 2) scale([cross_bar_rx, cross_bar_ry]) circle(r = 1);
            offset(delta = -cross_bar_thickness / 2) scale([cross_bar_rx, cross_bar_ry]) circle(r = 1);
          }
        translate([-width, cross_bar_start_y - cross_bar_ry - cross_bar_thickness])
          square([3 * width, cross_bar_ry + cross_bar_thickness]);
      }
}

module cross_bar() {
  cross_bar_arc();
  left_leg();
  translate([width, 0, 0]) mirror([1, 0, 0]) left_leg();
}

if (part == "rack" || part == "assembly") rack();
if (part == "cross_bar") translate([0, 0, -cross_bar_bottom_z]) cross_bar();
if (part == "assembly") color("orange") cross_bar();
