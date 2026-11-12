# `make` exports each part of egg-tray.scad to its own file in stl/ (needs the
# openscad CLI): the base, and one bar (print three per unit).
# `make dist` bundles each top-level .scad file and its lib/ dependencies into
# a single self-contained file in dist/, for sites that take one .scad file
# (needs uv: https://docs.astral.sh/uv/).
SCADS := $(wildcard *.scad)
PARTS := base bar
STLS := $(patsubst %,stl/egg-tray_%.stl,$(PARTS))
DISTS := $(patsubst %.scad,dist/%.scad,$(SCADS))

all: $(STLS)

dist: $(DISTS)

stl/egg-tray_%.stl: egg-tray.scad $(wildcard lib/*.scad)
	openscad -D 'part="$*"' -D show_eggs=false -o $@ $<

dist/%.scad: %.scad $(wildcard lib/*.scad)
	mkdir -p dist
	uvx openscad-packer pack $< -o $@
