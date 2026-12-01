# `make` exports each part of each version to its own file in stl/ (needs the
# openscad CLI): the tray itself to <version>.stl, for egg-tray-compact and
# egg-tray-bigger, and the compact version's gate to egg-tray-compact_gate.stl
# (the bigger version has no gate).
# `make dist` bundles each top-level .scad file and its lib/ dependencies into
# a single self-contained file in dist/, for sites that take one .scad file
# (needs uv: https://docs.astral.sh/uv/).
SCADS := $(wildcard *.scad)
GATED := egg-tray-compact
STLS := $(foreach v,$(basename $(SCADS)),stl/$(v).stl) $(foreach v,$(GATED),stl/$(v)_gate.stl)
DISTS := $(patsubst %.scad,dist/%.scad,$(SCADS))

all: $(STLS)

dist: $(DISTS)

# The gate rule comes first, so make picks it for the _gate files.
stl/%_gate.stl: %.scad $(wildcard lib/*.scad)
	openscad -D 'part="gate"' -D show_eggs=false -o $@ $<

stl/%.stl: %.scad $(wildcard lib/*.scad)
	openscad -D 'part="unit"' -D show_eggs=false -o $@ $<

dist/%.scad: %.scad $(wildcard lib/*.scad)
	mkdir -p dist
	uvx openscad-packer pack $< -o $@
