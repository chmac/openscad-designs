# ivar-side-brace-hook

A clip that hooks over the horizontal wooden brace on the side of an IVAR shelf
unit, with a hook on the front. The clip is an upside-down U that drops over
the top of the brace and down both sides of it. Small ridges up the inside of
both arms make it a tight fit on the wood, so it stays where you put it. The
clip is always the same width (20 mm, so it doesn't wobble along the brace);
the hook on the front is picked with `hook_type` and can be any width up to
that, centred on the clip.

It prints the way it hangs: the arm tips and the hook's leg sit on the bed and
the U is printed upwards. No supports. Every edge of the clip has the same
small chamfer (which also stops the first layer's squish leaving a lip on the
bed), except the front and back top edges, which have a bigger chamfer
parallel to the inside one; only the hook is rounded. The inside top
corners are chamfered to match the 2 mm chamfer on the brace, which also keeps
the bridge across the top of the gap to about 6 mm.

## Fitting

At the top, the arms are `brace_thickness + clearance` apart (10 mm by
default). Below that, each arm's inside face leans in by up to `arm_taper`
(0.3 mm) at the tip, so the arms are 9.4 mm apart at the bottom. Pushing the
clip on springs the arms open, and the taper means they end up square to the
wood instead of splayed out at the bottom. If the bottom of an arm still
stands off the wood, raise `arm_taper` by about that gap; if the arms now
pinch in at the bottom, lower it. The slicer handles a taper this fine
without trouble: each layer just steps in by a tiny amount.

Each arm also has ridges that stick out `ridge_height` (0.5 mm) into the gap
and grip the wood. They run up the arms, in the direction the clip slides on,
follow the taper, and ramp up from nothing at their lower ends; with the
chamfers on the inside of the arm tips, that helps it start. If it's too tight
to push on, lower `ridge_height` or raise `clearance`. If it slides about, do
the opposite.

## Hooks

- `"none"`: just the clip.
- `"j"`: a leg straight out from the bottom of the front face, then a lip
  turned up at the end. Scissors or anything with a hole hang on the leg. For
  something with a narrow hole, set `hook_width` a little under the hole's
  width (2.6 mm for a 3 mm hole). Every edge off the bed is rounded, the
  edges on the bed get the same small chamfer as the clip, and the leg is
  filleted onto the front face round its top and both sides.

## Usage

Open `ivar_side_brace_hook.scad` in OpenSCAD, edit the parameters at the top,
F5 to preview, F6 to render. Or from the command line:

```sh
make        # exports stl/ivar_side_brace_hook.stl (needs the openscad CLI)
make dist   # bundles lib/ into dist/ivar_side_brace_hook.scad (needs uv)
openscad -D hook_width=2.6 -o stl/narrow.stl ivar_side_brace_hook.scad
```

## Parameters

| Parameter | Meaning |
| --- | --- |
| `hook_type` | What goes on the front face: `"none"` or `"j"` |
| `hook_width` | Width of the hook along the brace, centred on the clip, mm |
| `hook_thickness` | Thickness of the hook's leg and lip, mm |
| `hook_reach` | Inside gap between the front face and the lip, mm |
| `hook_lip` | Height of the top of the lip above the bed, mm |
| `hook_rounding` | Rounding on the hook's top and side edges, mm. Capped just under half of `hook_width` and `hook_thickness`, so a narrow hook is fully rounded |
| `hook_fillet` | Fillet radius where the hook meets the clip (top and sides) and in the leg-lip corner, mm |
| `brace_thickness` | Front-to-back thickness of the wooden brace, mm |
| `brace_chamfer` | Chamfer on the brace's top edges, copied inside the clip, mm |
| `clearance` | Extra gap between the arms at the top, on top of `brace_thickness`, mm |
| `arm_taper` | How far each arm's inside face leans in at its tip, so the arms end up square once pushed open, mm |
| `clip_height` | Outside height of the U, from the top to the arm tips, mm |
| `clip_width` | Width of the clip along the brace, mm |
| `wall` | Thickness of the arms and the top of the U, mm |
| `top_chamfer` | Chamfer on the front and back top edges, parallel to the inside chamfer, mm |
| `edge_chamfer` | Chamfer on all the clip's edges, and on the hook's edges on the bed, mm |
| `lead_in` | Chamfer on the inside of each arm tip, mm |
| `ridge_count` | Number of grip ridges on each arm, spread across its width (0 for none) |
| `ridge_height` | How far each ridge sticks out from the arm, mm |
| `ridge_base` | Width of each ridge where it meets the arm, mm |
| `ridge_ramp` | Length of the ramp at each ridge's lower end, mm |
| `ridge_edge_margin` | Distance from the clip's side edges to the outer ridges, mm |
