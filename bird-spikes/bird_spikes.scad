// Main part file. Open in OpenSCAD: F5 preview, F6 render.
// Viewed from above, X is to the right (width) and Y is away from you (length).
// The front and back edges run along the width; the left and right edges run
// along the length.
//
// Notes:
// - Keep edge_band below the edge margin + bottom_diameter / 2 + pitch, or a
//   second row of spikes leans too.
// - An elliptical plate always leans all the way round; the lean_*_edges
//   options only apply to rectangles.
// - Keep comments on parameters to a single line: the single-file build
//   (make dist) drops comments that continue over several lines.
use <lib/spike.scad>
use <lib/layout.scad>

/* [Plate] */
elliptical_plate = true;  // oval (or circle, if width = length) instead of a rectangle
plate_width      = 205;    // mm, along X
plate_length     = 205;    // mm, along Y
plate_thickness  = 1;      // mm

/* [Spikes] */
bottom_diameter = 10;       // mm
top_diameter    = 5;       // mm, 0 = cone
height          = 60;      // mm
pitch           = 30;      // mm, minimum centre-to-centre spacing (>= bottom_diameter)
stagger         = false;   // offset alternate rows
fillet_radius   = 3;       // mm, rounds the corner where each spike meets the plate, 0 = sharp

/* [Edge distance] */
edge_margin_front_back = 1; // mm, gap from the front and back edges to the outermost spike bases
edge_margin_left_right = 1; // mm, gap from the left and right edges to the outermost spike bases

/* [Edge lean] */
lean_angle            = 25;    // degrees from vertical, 0 = no lean
edge_band             = 30;    // mm, spikes with their centre this close to the edge lean outwards
lean_front_back_edges = true;  // rectangle only, lean spikes along the front and back edges
lean_left_right_edges = true;  // rectangle only, lean spikes along the left and right edges

/* [Hidden] */
$fn = 48;

module plate_2d() {
    if (elliptical_plate) scale([plate_width / 2, plate_length / 2]) circle(r = 1);
    else square([plate_width, plate_length], center = true);
}

assert(fillet_radius >= 0 && fillet_radius < height, "fillet_radius must be between 0 and height");

overlap = 0.01;  // mm, so touching parts union into one solid

points = spike_points(elliptical_plate, plate_width, plate_length, pitch, bottom_diameter / 2,
                      edge_margin_front_back, edge_margin_left_right, stagger);

function lean_dir_at(p) = edge_dir(elliptical_plate, p[0], p[1], plate_width, plate_length, edge_band,
                                   lean_front_back_edges, lean_left_right_edges);

linear_extrude(plate_thickness) plate_2d();

for (p = points)
    translate([p[0], p[1], plate_thickness - overlap])
        spike(bottom_diameter, top_diameter, height + overlap, lean_angle, lean_dir_at(p));

// Fillets are trimmed to the plate outline so they don't hang over the edge.
intersection() {
    translate([0, 0, plate_thickness - overlap])
        linear_extrude(fillet_radius + overlap) plate_2d();
    for (p = points)
        translate([p[0], p[1], plate_thickness - overlap])
            spike_fillet(bottom_diameter, top_diameter, height + overlap, lean_angle, lean_dir_at(p),
                         fillet_radius);
}
