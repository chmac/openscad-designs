# `make` exports each part of bottle-drying-rack.scad to its own file in stl/
# (needs the openscad CLI).
# `make dist` bundles each top-level .scad file and its lib/ dependencies into
# a single self-contained file in dist/, for sites that take one .scad file
# (needs uv: https://docs.astral.sh/uv/).
SCADS := $(wildcard *.scad)
PARTS := rack cross_bar
STLS := $(patsubst %,stl/bottle-drying-rack_%.stl,$(PARTS))
DISTS := $(patsubst %.scad,dist/%.scad,$(SCADS))

all: $(STLS)

dist: $(DISTS)

stl/bottle-drying-rack_%.stl: bottle-drying-rack.scad $(wildcard lib/*.scad)
	openscad -D 'part="$*"' -o $@ $<

dist/%.scad: %.scad $(wildcard lib/*.scad)
	mkdir -p dist
	uvx openscad-packer pack $< -o $@
