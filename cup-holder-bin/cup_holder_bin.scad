// Car cup holder bin: a round bin that drops into a tapered car cup holder,
// flares out above the holder's rim to hold more, and takes a lid with a
// funnel down to a hole in the middle. Things drop in through the hole; lift
// the lid off to empty it.
// Z runs up the bin's axis, with z = 0 at the bottom of the bin, which sits on
// the cup holder's floor; X and Y are across it. The bin is round, so which
// way it faces in the car doesn't matter. In the preview of the cup holder,
// X runs from the bin's hole towards the other hole.
//
// The lower section follows the cup holder's taper. Its sizes come from an
// insert known to fit (the round part of the outside of CupHolderInsert.STL);
// there are no fins or springs, it just sits snugly on the taper. Set
// fit_clearance to make it a little smaller all round.
//
// The lower section carries on at the same taper rise_above_rim past the top
// of the cup holder before the wall flares out at flare_angle, so the flare
// can't land on the rim and hold the bin up off the floor. The flare takes
// the wall flare_out further out all round, then the upper section goes
// straight up for upper_height. Both bends of the flare are rounded, and
// inside, the floor curves up into the wall so nothing gets stuck in the
// corner.
//
// The lid's lip sits on the top of the wall, standing out lid_overhang past
// it all round to hide the seam, and a skirt under it drops inside the wall
// to hold it on. Inside the skirt a cone funnels down to the
// hole. Chamfers on the inside of the bin's rim and the outside of the
// skirt's bottom edge guide the lid on. Upright ribs round the outside of the
// skirt reach rib_interference past the inside of the bin's wall, so the lid
// has to be pushed on and is held firmly, without rattling. The ribs grow out
// of the skirt over the bottom part of it, so they ease the lid in.
//
// Printing: the bin as modelled, bottom on the bed. The flare and the funnel
// are no shallower than 40 degrees, so nothing needs support. The edges on
// the bed are chamfered rather than rounded, which would droop. The lid prints
// upside down, its top face on the bed: part = "lid" turns it that way.
// part = "test" is just the lower section with a thin wall and no floor, to
// check the fit in the car before printing the whole bin.

// --- Part ---
part = "assembly";          // [bin, lid, test, assembly] which part to show; assembly has the lid fitted; export bin and lid separately for printing
show_holder = true;         // show a see-through cup holder around the bin in preview

// --- Cup holder ---
holder_depth = 75;          // mm, floor to rim
holder_bottom_diameter = 76.1; // mm, inside the cup holder at its floor
holder_top_diameter = 84.9; // mm, inside the cup holder at its rim
bottom_chamfer = 1.5;       // mm, 45 degree chamfer round the bin's bottom edge, clears the corner at the bottom of the cup holder

// --- Cup holder: the rest, only for the preview ---
other_gap_bottom = 60.7;    // mm, from the centre of the bin's hole to the nearest wall of the other main hole, at the floor; the other hole is the same size
other_gap_top = 54.3;       // mm, the same at the rim
middle_offset = 48.75;      // mm, from the centre of the bin's hole to the centre of the smaller middle hole
middle_floor_height = 15.5; // mm, the middle hole's floor, above the main holes' floor
middle_bottom_diameter = 51.9; // mm, the middle hole at its floor
middle_top_diameter = 57.2; // mm, the middle hole at the rim

// --- Fit ---
fit_clearance = 0;          // mm, makes the lower section this much smaller all round than the cup holder

// --- Upper section ---
rise_above_rim = 10;        // mm, the lower section carries on this far above the rim before the flare starts
flare_out = 8;              // mm, how far the upper section stands out past the lower section, all round
upper_height = 65;          // mm, height of the straight-sided upper section, above the flare
flare_angle = 45;           // degrees from horizontal, the slope from the lower section out to the upper section
flare_fillet = 8;           // mm, radius rounding both bends of the flare, on the outside; 0 leaves them sharp

// --- Walls ---
wall_thickness = 1.6;       // mm, the bin's wall
floor_thickness = 2;        // mm, the bin's floor
floor_fillet = 6;           // mm, radius where the floor curves up into the wall, inside; 0 leaves a sharp corner
rim_chamfer = 1;            // mm, 45 degree chamfer round the inside of the bin's top edge, guides the lid on
test_wall_thickness = 0.8;  // mm, the test ring's wall

// --- Lid ---
lid_thickness = 2;          // mm, the flat lip that sits on top of the bin's wall
lid_overhang = 1;           // mm, how far the lip stands out past the bin's wall, all round; hides the seam
lid_edge_chamfer = 0.8;     // mm, 45 degree chamfer round the lid's top outer edge, which is on the bed
lid_wall_thickness = 1.6;   // mm, the skirt and the funnel
skirt_height = 10;          // mm, how far the skirt reaches down inside the bin's wall
skirt_clearance = 0.2;      // mm, gap between the skirt and the inside of the bin's wall, per side
skirt_chamfer = 1;          // mm, 45 degree chamfer round the outside of the skirt's bottom edge, guides the lid on
hole_diameter = 45;         // mm, the hole at the bottom of the funnel
funnel_angle = 45;          // degrees from horizontal, the slope of the funnel
rib_count = 6;              // upright ribs round the outside of the skirt, which grip the inside of the bin's wall; 0 for none
rib_interference = 0.5;     // mm, how far the ribs reach past the inside of the bin's wall; the ribs and the wall give by this much
rib_radius = 1;             // mm, the ribs are rounded, this radius
rib_taper = 0.5;            // fraction of the skirt's height, from its bottom, over which the ribs grow to full size

// ============================================================
// Parameters end here. Nothing below this line is meant to be edited.
// ============================================================

$fn = 128;

overlap = 0.01;             // avoids coincident faces in unions and differences
big = 1000;                 // mm, bigger than anything in the model

function unit(v) = v / norm(v);

// The corner b of a path a, b, c, rounded with radius r: the points of the
// arc that replaces it, from the a side to the c side. Works whichever way
// the corner turns.
function corner_angle(a, b, c) = acos(unit(a - b) * unit(c - b));
function corner_cut(a, b, c, r) = r / tan(corner_angle(a, b, c) / 2);
function round_corner(a, b, c, r, n = 16) =
    r <= 0 ? [b] :
    let(
        u = unit(a - b),
        v = unit(c - b),
        half = corner_angle(a, b, c) / 2,
        p1 = b + u * corner_cut(a, b, c, r),
        p2 = b + v * corner_cut(a, b, c, r),
        centre = b + unit(u + v) * (r / sin(half)),
        a1 = atan2(p1[1] - centre[1], p1[0] - centre[0]),
        a2 = atan2(p2[1] - centre[1], p2[0] - centre[0]),
        d = a2 - a1,
        sweep = d > 180 ? d - 360 : (d < -180 ? d + 360 : d)
    )
    [for (i = [0 : n]) centre + r * [cos(a1 + sweep * i / n), sin(a1 + sweep * i / n)]];

// Radius of the inside of the cup holder at height z; above the rim it
// carries on at the same taper.
function holder_r(z) = (holder_bottom_diameter
    + (holder_top_diameter - holder_bottom_diameter) * z / holder_depth) / 2;

// The lower section's outside at height z.
function lower_r(z) = holder_r(z) - fit_clearance;

flare_bottom = holder_depth + rise_above_rim;
upper_r = lower_r(flare_bottom) + flare_out;
flare_top = flare_bottom + flare_out * tan(flare_angle);
bin_height = flare_top + upper_height;

// The corners of the bin's outside profile, as (r, z), either side of the
// flare.
chamfer_top = [lower_r(bottom_chamfer), bottom_chamfer];
flare_start = [lower_r(flare_bottom), flare_bottom];
flare_end = [upper_r, flare_top];
rim_outside = [upper_r, bin_height];

// Lid, with z = 0 on its top face, going down.
skirt_outer_r = upper_r - wall_thickness - skirt_clearance;
skirt_inner_r = skirt_outer_r - lid_wall_thickness;
hole_r = hole_diameter / 2;
funnel_drop = (skirt_inner_r - hole_r) * tan(funnel_angle);

assert(holder_top_diameter >= holder_bottom_diameter, "the cup holder should be wider at the rim than at the floor");
assert(bottom_chamfer < lower_r(0) - wall_thickness, "bottom_chamfer is too big");
assert(rise_above_rim >= 0, "rise_above_rim can't be negative");
assert(flare_out > 0, "flare_out must be more than 0");
assert(flare_angle >= 40, "flare_angle under 40 degrees won't print without support");
assert(funnel_angle >= 40, "funnel_angle under 40 degrees won't print without support");
assert(lid_overhang >= 0, "lid_overhang can't be negative");
assert(corner_cut(chamfer_top, flare_start, flare_end, flare_fillet)
     + corner_cut(flare_start, flare_end, rim_outside, flare_fillet) <= norm(flare_end - flare_start),
    "flare_fillet is too big for the flare; make it smaller or flare_out bigger");
assert(flare_fillet == 0 || flare_fillet > wall_thickness, "flare_fillet must be 0 or more than wall_thickness");
assert(floor_fillet >= 0 && floor_fillet < lower_r(floor_thickness) - wall_thickness, "floor_fillet is too big");
assert(rim_chamfer >= 0 && rim_chamfer < wall_thickness, "rim_chamfer must be less than wall_thickness");
assert(skirt_chamfer >= 0 && skirt_chamfer < lid_wall_thickness && skirt_chamfer < skirt_height, "skirt_chamfer must be less than lid_wall_thickness and skirt_height");
assert(lid_edge_chamfer >= 0 && lid_edge_chamfer < lid_thickness, "lid_edge_chamfer must be less than lid_thickness");
assert(hole_r < skirt_inner_r - lid_wall_thickness, "hole_diameter is too big for the lid");
assert(rib_radius > skirt_clearance + rib_interference, "rib_radius must be more than skirt_clearance + rib_interference, so the ribs join the skirt");
assert(rib_taper * skirt_height > skirt_chamfer && rib_taper <= 1, "rib_taper must reach above skirt_chamfer and be no more than 1");

// Half of the bin's outside, as (r, z), for rotate_extrude, with both bends
// of the flare rounded.
module bin_profile() {
    polygon(concat(
        [[0, 0], [lower_r(0) - bottom_chamfer, 0], chamfer_top],
        round_corner(chamfer_top, flare_start, flare_end, flare_fillet),
        round_corner(flare_start, flare_end, rim_outside, flare_fillet),
        [rim_outside, [0, bin_height]]
    ));
}

// The hollow inside of the bin, as a full cross-section through the axis:
// the outside, mirrored about the axis and carried on past the top (and past
// the bottom when floor < 0), shrunk by the wall's thickness. The flare's
// rounded bends carry through to the inside.
module bin_hollow_2d(wall, floor) {
    intersection() {
        offset(delta = -wall) union() {
            bin_profile();
            mirror([1, 0]) bin_profile();
            translate([-upper_r, bin_height - overlap])
                square([2 * upper_r, wall + 1]);
            if (floor < 0)
                translate([-upper_r, -wall - 1]) square([2 * upper_r, wall + 1 + overlap]);
        }
        translate([-upper_r, floor]) square([2 * upper_r, bin_height + 2]);
    }
}

// The bin's wall and floor, as (r, z). Below the flare the hollow's corners
// are rounded by floor_fillet, which only catches the corners where the
// floor meets the wall.
module bin_shell_2d(wall, floor) {
    difference() {
        bin_profile();
        if (floor < 0 || floor_fillet == 0) {
            bin_hollow_2d(wall, floor);
        } else {
            intersection() {
                offset(r = floor_fillet) offset(delta = -floor_fillet) bin_hollow_2d(wall, floor);
                translate([-upper_r, -1]) square([2 * upper_r, flare_bottom + 1]);
            }
            intersection() {
                bin_hollow_2d(wall, floor);
                translate([-upper_r, flare_bottom - overlap]) square([2 * upper_r, big]);
            }
        }
        // Chamfer round the inside of the top edge.
        r_in = upper_r - wall;
        polygon([
            [r_in - overlap, bin_height - rim_chamfer - overlap],
            [r_in + rim_chamfer + overlap, bin_height + overlap],
            [r_in - overlap, bin_height + overlap],
        ]);
    }
}

module bin() {
    rotate_extrude() bin_shell_2d(wall_thickness, floor_thickness);
}

// The lower section alone, up to the rim, with a thin wall and no floor.
module test_ring() {
    rotate_extrude() intersection() {
        bin_shell_2d(test_wall_thickness, -1);
        square([upper_r, holder_depth]);
    }
}

// The lid as it sits on the bin, with z = 0 on its top face.
module lid() {
    // Lip, sitting on top of the bin's wall, chamfered round its top outer
    // edge.
    lip_r = upper_r + lid_overhang;
    rotate_extrude() polygon([
        [skirt_inner_r, -lid_thickness],
        [lip_r, -lid_thickness],
        [lip_r, -lid_edge_chamfer],
        [lip_r - lid_edge_chamfer, 0],
        [skirt_inner_r, 0],
    ]);
    // Skirt, inside the bin's wall, chamfered round the outside of its
    // bottom edge.
    skirt_bottom = -lid_thickness - skirt_height;
    rotate_extrude() polygon([
        [skirt_inner_r, skirt_bottom],
        [skirt_outer_r - skirt_chamfer, skirt_bottom],
        [skirt_outer_r, skirt_bottom + skirt_chamfer],
        [skirt_outer_r, -lid_thickness + overlap],
        [skirt_inner_r, -lid_thickness + overlap],
    ]);
    // Ribs round the outside of the skirt. They start flush with the skirt
    // at the top of its chamfer and grow to full size rib_taper of the way
    // up, then carry on up to the lip.
    rib_outer_r = upper_r - wall_thickness + rib_interference;
    if (rib_count > 0)
        intersection() {
            for (i = [0 : rib_count - 1])
                rotate(i * 360 / rib_count)
                    translate([rib_outer_r - rib_radius, 0, skirt_bottom])
                        cylinder(r = rib_radius, h = skirt_height, $fn = 24);
            rotate_extrude() polygon([
                [0, skirt_bottom],
                [skirt_outer_r - skirt_chamfer, skirt_bottom],
                [skirt_outer_r, skirt_bottom + skirt_chamfer],
                [rib_outer_r, skirt_bottom + rib_taper * skirt_height],
                [rib_outer_r, -lid_thickness + overlap],
                [0, -lid_thickness + overlap],
            ]);
        }
    // Funnel, from the inside of the skirt at the top face down to the
    // hole. Its slope is lid_wall_thickness thick, measured square to it.
    rotate_extrude() polygon([
        [skirt_inner_r + overlap, 0],
        [hole_r, -funnel_drop],
        [hole_r, -funnel_drop - lid_wall_thickness / cos(funnel_angle)],
        [skirt_inner_r + overlap, -lid_wall_thickness / cos(funnel_angle)],
    ]);
}

// See-through cup holder, for preview: a block with the bin's hole, the
// other main hole and the middle hole in it. The other hole doesn't stay
// parallel to the bin's, so it's a hull of its floor and rim.
module holder() {
    other_x = function(z) other_gap_bottom + (other_gap_top - other_gap_bottom) * z / holder_depth + holder_r(z);
    edge = holder_r(holder_depth) + 5;
    % difference() {
        translate([-edge, -edge, -3])
            cube([other_x(holder_depth) + 2 * edge, 2 * edge, holder_depth + 3]);
        cylinder(r1 = holder_r(0), r2 = holder_r(holder_depth), h = holder_depth + overlap);
        hull() {
            translate([other_x(0), 0, 0]) cylinder(r = holder_r(0), h = overlap);
            translate([other_x(holder_depth), 0, holder_depth]) cylinder(r = holder_r(holder_depth), h = overlap);
        }
        translate([middle_offset, 0, middle_floor_height])
            cylinder(d1 = middle_bottom_diameter, d2 = middle_top_diameter,
                     h = holder_depth - middle_floor_height + overlap);
    }
}

if (part == "bin") {
    bin();
} else if (part == "lid") {
    rotate([180, 0, 0]) lid();
} else if (part == "test") {
    test_ring();
} else if (part == "assembly") {
    bin();
    translate([0, 0, bin_height + lid_thickness]) lid();
}

if (show_holder && part != "lid")
    holder();
