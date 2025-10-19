.PHONY: clean all

SOURCES=$(wildcard *.scad)
TARGETS=$(patsubst %.scad, %.stl, $(SOURCES))

all: $(TARGETS) glue_jig_single_sided.stl

%.stl: %.scad Makefile
	openscad -o $@ $<

glue_jig_single_sided.stl: glue_jig.scad Makefile
	openscad -D two_sided=false -o glue_jig_single_sided.stl $<

clean:
	rm -f *.stl
