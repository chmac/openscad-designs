# AGENTS.md

- Never commit in this repo. Do not run `git commit`, or commands that create commits (`git subtree add`, `git merge`, etc.). Leave changes uncommitted for the user.

## Repo layout

- Each design lives in its own top-level folder, named in kebab-case (e.g. `donation-box/`).
- `_template/` is the starting point for a new design. Copy the whole folder and
  rename `design_name.scad`:
  - `Makefile`: `make` exports every top-level `.scad` to `stl/`, and `make dist`
    bundles any `lib/` files into one `.scad` in `dist/` (via `uvx openscad-packer`).
    For a model with several parts selected by a `part` variable, export one STL
    per part instead (see `donation-box/Makefile`).
  - `.gitignore`: ignores `stl/` contents and `dist/`. `stl/.gitkeep` keeps the folder.
  - `README.md`: what the design is, how it prints, and a table of every parameter.
- Every design folder must have a `Makefile`, `.gitignore`, `README.md` and `stl/.gitkeep`.
- Shared modules for a design go in that design's `lib/`, pulled in with `use <lib/...>`.
- The licence is the root `LICENSE`; don't add per-project licences.

## Writing .scad files

- Parameters go at the top, grouped under `// --- Group ---` headings, each with a
  one-line comment giving units and meaning. Then the
  "Parameters end here" divider, then derived values and modules.
- Start the file with a comment saying which way the axes run and how the part is
  oriented for printing.
- Use an `overlap` constant to avoid coincident faces in unions and differences.
- Use `assert()` for parameter combinations that would produce a broken model.
