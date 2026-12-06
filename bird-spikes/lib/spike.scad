// A single spike standing on the XY plane, centred on the origin.
// top_diameter = 0 makes it a cone.
// lean_angle tilts the spike away from vertical, towards the unit vector
// lean_dir ([x, y]). The base stays flat on the plate (the spike is sheared,
// not rotated), so `height` is still the vertical rise.
module spike(bottom_diameter = 8, top_diameter = 0, height = 40, lean_angle = 0, lean_dir = [0, 0]) {
    spike_shear(lean_angle, lean_dir)
        cylinder(d1 = bottom_diameter, d2 = top_diameter, h = height);
}

// The concave fillet that blends a spike into the plate, removing the sharp
// corner at its base where it would otherwise snap. It is tangent to the
// plate and to the tapered side of the spike, and is sheared with the spike
// so it follows the lean (an affine shear keeps the tangency). Same
// parameters as spike(), plus the fillet radius in mm. It includes a solid
// core inside the spike, so union it with the spike.
module spike_fillet(bottom_diameter = 8, top_diameter = 0, height = 40, lean_angle = 0, lean_dir = [0, 0],
                    radius = 3) {
    rb = bottom_diameter / 2;
    k  = (rb - top_diameter / 2) / height;  // taper: radius lost per mm of height
    s  = sqrt(1 + k * k);
    cr = rb - k * radius + radius * s;      // centre of the fillet circle, at z = radius
    tangent = [cr - radius / s, radius - radius * k / s];  // where the fillet meets the spike
    if (radius > 0)
        spike_shear(lean_angle, lean_dir)
            rotate_extrude()
                difference() {
                    polygon([[0, 0], [cr, 0], tangent, [0, tangent[1]]]);
                    translate([cr, radius]) circle(r = radius);
                }
}

module spike_shear(lean_angle, lean_dir) {
    t = tan(lean_angle);
    multmatrix([[1, 0, lean_dir[0] * t, 0],
                [0, 1, lean_dir[1] * t, 0],
                [0, 0, 1,               0]])
        children();
}
