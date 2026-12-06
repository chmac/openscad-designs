// Replacement bin for the first lid printed, which has no ribs and slides
// about in the first bin. This is the bin from cup_holder_bin.scad, with
// upright ribs inside its top edge that grip the outside of that lid's
// skirt. Don't use it with a lid that has ribs. Axes as in
// cup_holder_bin.scad; printed the same way, bottom on the bed.
//
// Its lower section is also 2 mm bigger across than the first bin's, which
// was a little loose in the cup holder. The upper section is the same size
// as the first bin's, so the first lid still fits: the flare steps out 1 mm
// less to make up for it, and the upper section is 1 mm taller so the bin is
// the same height overall.
//
// The ribs start flush with the wall at the bottom of the rim's chamfer and
// grow inwards over the top half of the skirt's height, easing the lid in,
// then carry on down to just above the skirt's chamfer, where they slope
// back into the wall at 45 degrees so they print without support.
//
// The values below are what the first bin and lid were printed with, apart
// from the three changed for the bigger lower section. They're set here so
// that later changes to cup_holder_bin.scad don't change this bin; they
// aren't meant to be edited.

include <cup_holder_bin.scad>

// The bin as printed.
holder_depth = 75;
holder_bottom_diameter = 76.1;
holder_top_diameter = 84.9;
bottom_chamfer = 1.5;
fit_clearance = -1;         // 1 mm bigger all round than the first bin's lower section (0)
rise_above_rim = 10;
flare_out = 7;              // 1 mm less than the first bin's (8), so the upper section is the same size
upper_height = 66;          // 1 mm more than the first bin's (65), as the flare is 1 mm shorter
flare_angle = 45;
flare_fillet = 8;
wall_thickness = 1.6;
floor_thickness = 2;
floor_fillet = 6;
rim_chamfer = 1;

// The lid as printed: what sets the outside of its skirt.
skirt_height = 10;
skirt_clearance = 0.2;
skirt_chamfer = 1;

// Show nothing from cup_holder_bin.scad itself.
part = "none";
show_holder = false;

// The ribs inside the top edge.
ribs = 6;
rib_reach = 0.5;            // mm, how far the ribs reach past the outside of the lid's skirt
rib_round = 1;              // mm, the ribs are rounded, this radius

wall_in_r = upper_r - wall_thickness;           // inside of the bin's wall
rib_in_r = skirt_outer_r - rib_reach;           // inner edge of the ribs at full size
rib_top = bin_height - rim_chamfer;             // the bottom of the rim's chamfer
rib_full = bin_height - skirt_height / 2;       // where the ribs reach full size
rib_bottom = bin_height - skirt_height + skirt_chamfer; // just above the lid's skirt's chamfer
rib_end = wall_in_r - rib_in_r;                 // height of the 45 degree slope at the ribs' bottom ends

assert(rib_round * 2 > rib_reach + skirt_clearance, "the ribs must join the wall");
assert(rib_in_r + 2 * rib_round < upper_r, "the ribs would show through the outside of the wall");

bin();
intersection() {
    for (i = [0 : ribs - 1])
        rotate(i * 360 / ribs)
            translate([rib_in_r + rib_round, 0, rib_bottom])
                cylinder(r = rib_round, h = rib_top - rib_bottom, $fn = 24);
    rotate_extrude() polygon([
        [wall_in_r, rib_bottom],
        [upper_r, rib_bottom],
        [upper_r, rib_top],
        [wall_in_r, rib_top],
        [rib_in_r, rib_full],
        [rib_in_r, rib_bottom + rib_end],
    ]);
}
