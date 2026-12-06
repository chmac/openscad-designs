// Replacement lid for the first bin printed, which had a lid without ribs
// that slid about. This is the lid from cup_holder_bin.scad, with its ribs,
// sized for that bin. Axes as in cup_holder_bin.scad; printed upside down,
// its top face on the bed, like the lid there.
//
// The values below are what the first bin was printed with. They're set here
// so that later changes to cup_holder_bin.scad don't change this lid; they
// aren't meant to be edited.

include <cup_holder_bin.scad>

// The bin as printed: what sets the inside of its top edge.
holder_depth = 75;
holder_bottom_diameter = 76.1;
holder_top_diameter = 84.9;
fit_clearance = 0;
rise_above_rim = 10;
flare_out = 8;
wall_thickness = 1.6;

// The lid: as in cup_holder_bin.scad, with its ribs.
lid_thickness = 2;
lid_overhang = 1;
lid_edge_chamfer = 0.8;
lid_wall_thickness = 1.6;
skirt_height = 10;
skirt_clearance = 0.2;
skirt_chamfer = 1;
hole_diameter = 45;
funnel_angle = 45;
rib_count = 6;
rib_interference = 0.5;
rib_radius = 1;
rib_taper = 0.5;

// Show nothing from cup_holder_bin.scad itself.
part = "none";
show_holder = false;

rotate([180, 0, 0]) lid();
