# `make` exports each part of egg-tray.scad to its own file in stl/ (needs the
# openscad CLI): the tray itself to egg-tray.stl, and its gate to
# egg-tray_gate.stl.
# `make dist` bundles each top-level .scad file and its lib/ dependencies into
# a single self-contained file in dist/, for sites that take one .scad file
# (needs uv: https://docs.astral.sh/uv/).
SCADS := $(wildcard *.scad)
STLS := stl/egg-tray.stl stl/egg-tray_gate.stl
DISTS := $(patsubst %.scad,dist/%.scad,$(SCADS))

all: $(STLS)

dist: $(DISTS)

stl/egg-tray.stl: egg-tray.scad $(wildcard lib/*.scad)
	openscad -D 'part="unit"' -D show_eggs=false -o $@ $<

stl/egg-tray_%.stl: egg-tray.scad $(wildcard lib/*.scad)
	openscad -D 'part="$*"' -D show_eggs=false -o $@ $<

dist/%.scad: %.scad $(wildcard lib/*.scad)
	mkdir -p dist
	uvx openscad-packer pack $< -o $@
