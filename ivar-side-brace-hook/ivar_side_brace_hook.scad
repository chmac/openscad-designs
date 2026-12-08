// IVAR side brace hook: a clip that hooks over the top of the horizontal
// wooden brace on the side of an IVAR shelf unit, with a hook on the front.
//
// X runs across the brace, from the outside of the back arm (x = 0) to the
// front face, where the hook sticks out in +X. Y runs along the brace (the
// clip's width, y = 0 to clip_width). Z is up.
//
// Print it as exported, the way it hangs: the arm tips and the hook's leg sit
// on the bed and the U is printed upwards, bridging across the top. The inside
// top corners are chamfered to match the brace, which keeps the bridge short.

// --- Hook ---
hook_type = "j";            // what goes on the front face: "none" or "j"
hook_width = 3;             // mm, width of the hook along the brace, centred on the clip (2.6 fits a 3 mm hole)
hook_thickness = 4;         // mm, thickness of the hook's leg and its upturned lip
hook_reach = 10;            // mm, inside gap between the front face and the lip
hook_lip = 10;              // mm, height of the top of the lip above the bed
hook_rounding = 1.8;        // mm, rounding on the hook's top and side edges (capped just under half its width and thickness)
hook_fillet = 2;            // mm, fillet radius where the hook meets the clip and in the leg-lip corner

// --- Brace ---
brace_thickness = 10;       // mm, front-to-back thickness of the wooden brace
brace_chamfer = 2;          // mm, chamfer on the brace's top edges, copied inside the clip
clearance = 0;              // mm, extra gap between the arms at the top, over the brace thickness
arm_taper = 0.3;            // mm, how far each arm's inside face leans in at its tip, so the arms end up square once pushed open

// --- Clip ---
clip_height = 30;           // mm, outside height of the U, top to arm tips
clip_width = 20;            // mm, width of the clip along the brace
wall = 3;                   // mm, thickness of the arms and the top of the U
top_chamfer = 3;            // mm, chamfer on the front and back top edges, parallel to the inside chamfer
edge_chamfer = 0.5;         // mm, chamfer on all the clip's edges, and the hook's edges on the bed
lead_in = 1;                // mm, chamfer on the inside of each arm tip, to help it push on

// --- Grip ridges ---
// Ridges run up the inside of each arm, in the direction the clip slides on.
ridge_count = 3;            // number of ridges on each arm, spread across its width (0 for none)
ridge_height = 0.5;         // mm, how far each ridge sticks out from the arm
ridge_base = 1.5;           // mm, width of each ridge where it meets the arm
ridge_ramp = 2;             // mm, length of the ramp at each ridge's lower end
ridge_edge_margin = 3;      // mm, distance from the clip's side edges to the outer ridges

// ============================================================
// Parameters end here. Nothing below this line is meant to be edited.
// ============================================================

$fn = 64;

overlap = 0.01;             // avoids coincident faces in unions and differences

hook_types = ["none", "j"];

gap = brace_thickness + clearance;  // inside width of the U at the top of the arms
outer_depth = gap + 2 * wall;       // outside front-to-back size of the U
arm_length = clip_height - wall;    // inside height of the U, bed to underside of the top
taper_top = arm_length - brace_chamfer;  // height where the arms' taper starts, under the inside chamfer
bridge = gap - 2 * brace_chamfer;   // flat span printed across the top of the gap

ridge_low = lead_in;                        // ridges start at the top of the lead-in...
ridge_high = taper_top;                     // ...and stop where the inside chamfer starts
ridge_pitch = ridge_count > 1 ? (clip_width - 2 * ridge_edge_margin) / (ridge_count - 1) : 0;

// hook rounding actually used: kept just under half the hook's width and thickness
hook_r = min(hook_rounding, 0.45 * hook_width, 0.45 * hook_thickness);

assert(len([for (t = hook_types) if (t == hook_type) t]) == 1,
       str("hook_type must be one of ", hook_types));
assert(wall > 0 && clip_width > 0, "wall and clip_width must be positive");
assert(edge_chamfer > 0 && edge_chamfer < ridge_edge_margin - ridge_base / 2,
       "edge_chamfer would cut into the outer ridges");
assert(lead_in < wall, "lead_in must be smaller than wall");
assert(top_chamfer > edge_chamfer, "top_chamfer must be bigger than edge_chamfer");
assert((2 * wall + brace_chamfer - top_chamfer) / sqrt(2) >= wall,
       "top_chamfer is too big: the corner of the U would be thinner than wall");
assert(bridge > 0, "brace_chamfer is too big for the gap");
assert(ridge_high - ridge_low > ridge_ramp, "clip_height is too short for the ridges");
assert(arm_taper >= 0, "arm_taper can't be negative");
assert(2 * (ridge_height + arm_taper) < gap, "ridges would close the gap");
assert(ridge_count < 2 || ridge_pitch >= ridge_base,
       "ridges overlap: lower ridge_count or ridge_base");
assert(hook_type == "none" || hook_rounding > 0, "hook_rounding must be positive");
assert(edge_chamfer <= lead_in, "edge_chamfer must be no bigger than lead_in");
assert(hook_type == "none" || edge_chamfer < hook_r,
       "edge_chamfer must be smaller than the hook's rounding");
assert(hook_type == "none" || hook_width + 2 * hook_fillet <= clip_width - 2 * edge_chamfer,
       "hook_width plus its fillets is wider than the flat part of the front face");
assert(hook_type == "none" || hook_lip > hook_thickness + hook_fillet,
       "hook_lip is too low to rise above the leg");
assert(hook_type == "none" || hook_reach > 2 * hook_fillet, "hook_reach is too short for the fillets");
assert(hook_type == "none" || hook_thickness + hook_fillet < arm_length,
       "the hook's root fillet would reach past the front arm");

// --- Helpers ---

// Extrude a 2D shape drawn in the XZ plane (2D y is up) across y0 .. y0 + thick.
module xz_slab(y0, thick) {
    translate([0, y0 + thick, 0]) rotate([90, 0, 0]) linear_extrude(thick) children();
}

// Extrude a 2D shape drawn in the YZ plane (2D y is up) across x0 .. x0 + thick.
module yz_slab(x0, thick) {
    translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(thick) children();
}

// --- Clip ---

// Side view of the outside of the clip, in the XZ plane: a rectangle with
// big chamfers on its top corners, parallel to the inside chamfers.
module outer_profile() {
    t = top_chamfer;
    polygon([
        [0, 0],
        [outer_depth, 0],
        [outer_depth, clip_height - t],
        [outer_depth - t, clip_height],
        [t, clip_height],
        [0, clip_height - t],
    ]);
}

// Outside of the clip: the side view extruded across the width, with every
// edge chamfered by edge_chamfer. The side faces are the side view shrunk by
// edge_chamfer, hulled to the full side view edge_chamfer in from each side.
module outer_body() {
    k = edge_chamfer;
    hull() {
        xz_slab(k, clip_width - 2 * k) outer_profile();
        xz_slab(0, clip_width) hull() {
            offset(delta = -k) outer_profile();
            translate([k, 0]) square([outer_depth - 2 * k, overlap]);
        }
    }
}

// How far an arm's inside face is leaning in at height z.
function taper_at(z) = arm_taper * (1 - z / taper_top);

// The gap the brace goes into, in the XZ plane, with its top corners
// chamfered to match the brace, and narrowing towards the arm tips by
// arm_taper on each side. It's convex, so it can be hulled.
module gap_profile() {
    t = taper_at(-overlap);
    polygon([
        [wall + t, -overlap],
        [wall, taper_top],
        [wall + brace_chamfer, arm_length],
        [wall + gap - brace_chamfer, arm_length],
        [wall + gap, taper_top],
        [wall + gap - t, -overlap],
    ]);
}

// Lead-in chamfers on the inside of the arm tips, in the XZ plane.
module lead_in_profile() {
    for (x = [wall + arm_taper, wall + gap - arm_taper])
        translate([x, 0]) rotate(45) square(lead_in * sqrt(2), center = true);
}

// The gap, with its edges on both side faces chamfered, and the lead-ins.
module gap_cut() {
    e = edge_chamfer;
    xz_slab(-overlap, clip_width + 2 * overlap) {
        gap_profile();
        lead_in_profile();
    }
    for (side = [0, 1]) hull() {
        // the chamfer narrows from the side face to the plain gap e inside it
        xz_slab(side == 0 ? -overlap : clip_width - e, e + overlap) gap_profile();
        xz_slab(side == 0 ? -overlap : clip_width, overlap) offset(delta = e) gap_profile();
    }
}

// Triangular cross-section of a ridge on an arm face at x, sticking out by
// height (negative to point in -X).
module ridge_section(x, y, height) {
    polygon([
        [x, y - ridge_base / 2],
        [x + height, y],
        [x, y + ridge_base / 2],
    ]);
}

// One ridge up an arm face, ramping up from nothing at its lower end. x is
// where the face is at the bed; the ridge is sheared to follow the face's
// lean. dir is +1 on the back arm, -1 on the front arm.
module ridge(x, y, dir) {
    multmatrix([[1, 0, -dir * arm_taper / taper_top, 0], [0, 1, 0, 0], [0, 0, 1, 0]]) hull() {
        translate([0, 0, ridge_low])
            linear_extrude(overlap) ridge_section(x - dir * overlap, y, dir * 2 * overlap);
        translate([0, 0, ridge_low + ridge_ramp])
            linear_extrude(ridge_high - ridge_low - ridge_ramp)
                ridge_section(x - dir * overlap, y, dir * (ridge_height + overlap));
    }
}

module clip() {
    difference() {
        outer_body();
        gap_cut();
    }
    if (ridge_count > 0) for (i = [0 : ridge_count - 1]) {
        y = ridge_count > 1 ? ridge_edge_margin + i * ridge_pitch : clip_width / 2;
        ridge(wall + arm_taper, y, 1);
        ridge(wall + gap - arm_taper, y, -1);
    }
}

// --- Hooks ---
// Each type is built against the front face at x = 0, centred on y = 0, with
// its underside on the bed at z = 0, and sticks out in +X.

// Cross-section of a hook's leg in the YZ plane: flat underside, top edges
// rounded with radius r, grown by o all round except underneath.
module leg_section(w, t, r, o) {
    intersection() {
        hull() {
            translate([-(w / 2 + o), 0]) square([w + 2 * o, t - r]);
            for (y = [-(w / 2 - r), w / 2 - r])
                translate([y, t - r]) circle(r + o);
        }
        // keep it above the bed
        translate([-(w / 2 + o + 1), 0]) square([w + 2 * o + 2, t + o + 1]);
    }
}

// Concave fillet round the root of a leg where it meets the front face, made
// of thin slices that grow out towards the face along a quarter circle.
module root_fillet(w, t, r, f, steps = 16) {
    function grow(d) = f - sqrt(f * f - (f - d) * (f - d));
    // a slice inside the face, so the fillet meets it with no seam
    hull() {
        yz_slab(-wall / 2, overlap) leg_section(w, t, r, f);
        yz_slab(0, overlap) leg_section(w, t, r, f);
    }
    for (k = [0 : steps - 1]) hull() {
        yz_slab(f * k / steps, overlap) leg_section(w, t, r, grow(f * k / steps));
        yz_slab(f * (k + 1) / steps, overlap) leg_section(w, t, r, grow(f * (k + 1) / steps));
    }
}

// Side view of the J in the XZ plane, with the leg-lip corner filleted. It
// starts inside the front wall, and its underside is dropped by r so that
// after rounding with hook_kernel() the underside lands back on the bed.
module j_profile(r) {
    f = hook_fillet;
    drop = r;
    offset(r = -f) offset(delta = f) union() {
        translate([-wall / 2, -drop])
            square([wall / 2 + hook_reach + hook_thickness, hook_thickness + drop]);
        translate([hook_reach, -drop]) square([hook_thickness, hook_lip + drop]);
    }
}

// Shape the hook is rounded with: the top half of a ball, so the top and
// side edges come out rounded and the underside stays flat.
module hook_kernel(r) {
    intersection() {
        sphere(r, $fn = 32);
        translate([-r, -r, 0]) cube(2 * r);
    }
}

// J hook: a leg straight out along the bed, then a lip turned up at the end.
// Every edge off the bed is rounded, and it's filleted onto the front face.
module j_hook() {
    r = hook_r;
    w = hook_width;
    minkowski() {
        xz_slab(-(w / 2 - r), w - 2 * r) offset(delta = -r) j_profile(r);
        hook_kernel(r);
    }
    root_fillet(w, hook_thickness, r, hook_fillet);
}

module hook() {
    if (hook_type == "j") j_hook();
}

// --- Whole part ---

module unchamfered() {
    clip();
    translate([outer_depth - overlap, clip_width / 2, 0]) hook();
}

// Chamfer every edge on the bed in one go, so the chamfer runs on unbroken
// where the hook meets the clip. The part's walls are upright for the first
// edge_chamfer above the bed, so its outline there is taken at that height
// and shrunk back at 45 degrees towards the bed.
module bed_chamfered() {
    c = edge_chamfer;
    big = 1000;
    intersection() {
        unchamfered();
        union() {
            translate([-big / 2, -big / 2, c]) cube(big);
            minkowski() {
                linear_extrude(overlap) offset(delta = -c)
                    projection(cut = true) translate([0, 0, -c]) unchamfered();
                cylinder(h = c, r1 = 0, r2 = c, $fn = 16);
            }
        }
    }
}

bed_chamfered();
