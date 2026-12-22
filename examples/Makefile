# Makefile of the examples of Scheme+ for Gauche
# author: Damien Mattei

# make : converts the Scheme+ files of this directory (*+.scm) in output_files_directory/ (the files *-sweet+.scm , written
#        in sweet-expressions (SRFI 110) , with sweet-infix2prefix4gauche , the other ones with curly-infix2prefix4gauche) : a
#        program NAME+.scm gives output_files_directory/NAME.scm , the library matrix-by-vectors+.scm gives
#        output_files_directory/lib/matrix-by-vectors.sld
# make sssdyna : runs the program SssDyna (the subset sum problem)
# make sweet   : runs the program example-sweet (written in sweet-expressions , SRFI 110)
# make retro   : runs the program of the back propagation v3 (by vectors , translated from Scheme+ for Racket , the library
#                of matrices (matrix-by-vectors) , a record , a fixed seed)
# make clean
# make must have been run first in the directory SCHEME_PLUS_FOR_GAUCHE :
#   make SCHEME_PLUS_FOR_GAUCHE=/path/to/Scheme+/for/Gauche
# The benchmarks are in benchmarks/ (benchmarks/run-benchmarks.sh).

SHELL := /bin/bash

# the directory of Scheme+ for Gauche
SCHEME_PLUS_FOR_GAUCHE = ..
SP := $(abspath $(SCHEME_PLUS_FOR_GAUCHE))

# the gosh given to make in the directory of Scheme+ (written in .gosh)
GOSH ?= $(or $(shell cat $(SP)/.gosh 2>/dev/null),gosh)

PARSER = $(SP)/curly-infix2prefix4gauche
SWEET_PARSER = $(SP)/sweet-infix2prefix4gauche

# sub directory where the converted files are written
OUT = output_files_directory

PROGRAMS = SssDyna example-sweet exo_retropropagationNhidden_layers_matrix_v3_by_vectors4gauche
RETRO = exo_retropropagationNhidden_layers_matrix_v3_by_vectors4gauche
LIBRARY = matrix-by-vectors

all: $(OUT)/lib/$(LIBRARY).sld $(addprefix $(OUT)/,$(addsuffix .scm,$(PROGRAMS)))

# the converted files are kept , an empty file after an error is not
.SECONDARY:
.DELETE_ON_ERROR:

$(OUT)/lib:
	mkdir -p $@

# a file in sweet-expressions (the rule with the shorter stem is chosen by make)
$(OUT)/%-sweet.scm: %-sweet+.scm | $(OUT)/lib
	@echo CONVERTING $< :
	$(SWEET_PARSER) $< > $@

$(OUT)/%.scm: %+.scm | $(OUT)/lib
	@echo CONVERTING $< :
	$(PARSER) $< > $@

$(OUT)/lib/%.sld: %+.scm | $(OUT)/lib
	@echo CONVERTING $< :
	$(PARSER) $< > $@

# Gauche finds the libraries of Scheme+ (-I $(SP)) and the library of matrices (-I $(OUT)/lib)
RUN = $(GOSH) -r7 -I $(SP) -I $(OUT)/lib $< < /dev/null

sssdyna: $(OUT)/SssDyna.scm
	$(RUN)

sweet: $(OUT)/example-sweet.scm
	$(RUN)

retro: $(OUT)/$(RETRO).scm $(OUT)/lib/$(LIBRARY).sld
	$(RUN)

clean:
	rm -rf $(OUT)

.PHONY: all clean sssdyna sweet retro
