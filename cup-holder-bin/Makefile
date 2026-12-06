# `make` exports each part of cup_holder_bin.scad to its own file in stl/
# (needs the openscad CLI): the bin, the lid, and the fit test ring. It also
# exports the replacement bin and lid, which match the first parts printed.
# `make dist` bundles each top-level .scad file and any lib/ dependencies into
# a single self-contained file in dist/, for sites that take one .scad file
# (needs uv: https://docs.astral.sh/uv/).
SCADS := $(wildcard *.scad)
PARTS := bin lid test
REPLACEMENTS := bin lid
STLS := $(patsubst %,stl/cup_holder_bin_%.stl,$(PARTS)) $(patsubst %,stl/replacement_%.stl,$(REPLACEMENTS))
DISTS := $(patsubst %.scad,dist/%.scad,$(SCADS))

all: $(STLS)

dist: $(DISTS)

stl/cup_holder_bin_%.stl: cup_holder_bin.scad $(wildcard lib/*.scad)
	openscad -D 'part="$*"' -D show_holder=false -o $@ $<

stl/replacement_%.stl: replacement_%.scad cup_holder_bin.scad
	openscad -o $@ $<

dist/%.scad: %.scad $(wildcard lib/*.scad)
	mkdir -p dist
	uvx openscad-packer pack $< -o $@
