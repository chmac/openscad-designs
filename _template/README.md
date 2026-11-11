# Design name

One or two sentences: what it is, what it fits, and how it prints (which face
goes on the bed, whether it needs supports).

## Usage

Open `design_name.scad` in OpenSCAD, edit the parameters at the top, F5 to
preview, F6 to render. Or from the command line:

```sh
make        # exports stl/design_name.stl (needs the openscad CLI)
make dist   # bundles lib/ into dist/design_name.scad (needs uv)
```

## Parameters

| Parameter | Meaning |
| --- | --- |
| `example` | What it controls, with units |
