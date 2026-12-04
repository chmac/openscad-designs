# `make` exports each part of cup_holder_bin.scad to its own file in stl/
# (needs the openscad CLI): the bin, the lid, and the fit test ring.
# `make dist` bundles each top-level .scad file and any lib/ dependencies into
# a single self-contained file in dist/, for sites that take one .scad file
# (needs uv: https://docs.astral.sh/uv/).
SCADS := $(wildcard *.scad)
PARTS := bin lid test
STLS := $(patsubst %,stl/cup_holder_bin_%.stl,$(PARTS))
DISTS := $(patsubst %.scad,dist/%.scad,$(SCADS))

all: $(STLS)

dist: $(DISTS)

stl/cup_holder_bin_%.stl: cup_holder_bin.scad $(wildcard lib/*.scad)
	openscad -D 'part="$*"' -D show_holder=false -o $@ $<

dist/%.scad: %.scad $(wildcard lib/*.scad)
	mkdir -p dist
	uvx openscad-packer pack $< -o $@
