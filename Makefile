# Makefile of Scheme+ for Gauche (Gauche 0.9.15)
# author: Damien Mattei

# make           : loads every library of Scheme+ in the order of their dependencies , and tells the ones that Gauche can not
#                  load (Gauche compiles a library when a program imports it : there is no compiled file)
#                  make GOSH=/path/bin/gosh the first time when gosh is not in the PATH (the path is kept in .gosh)
# make test      : the tests (tests/run-tests.sh , tests/annotation.sh , tests/errors.sh , the test suite of the
#                  sweet-expressions)
# make examples  : converts the examples (examples/Makefile)
# make clean     : removes the converted examples and .gosh

SHELL := /bin/bash

GOSH := $(or $(GOSH),$(shell cat .gosh 2>/dev/null),gosh)

# the libraries of Scheme+ , then the libraries of the parser (SRFI 105) and the reader of SRFI 110 , each one after the
# libraries it imports
LIBRARIES= \
	Scheme+/gauche-names.sld \
	Scheme+/gauche-compat.sld \
	Scheme+/match.sld \
	Scheme+/syntax-case-expander.sld \
	Scheme+/syntax-case.sld \
	Scheme+/defvar.sld \
	Scheme+/alternating-parameters.sld \
	Scheme+/atom.sld \
	Scheme+/bitwise.sld \
	Scheme+/block.sld \
	Scheme+/condx.sld \
	Scheme+/conjunction.sld \
	Scheme+/declare.sld \
	Scheme+/disjunction.sld \
	Scheme+/exponential.sld \
	Scheme+/exponentiation.sld \
	Scheme+/factorial.sld \
	Scheme+/flonum-fixnum.sld \
	Scheme+/increment.sld \
	Scheme+/insert.sld \
	Scheme+/int.sld \
	Scheme+/list.sld \
	Scheme+/little-greater-or-equal.sld \
	Scheme+/map-nested.sld \
	Scheme+/modulo.sld \
	Scheme+/multiply.sld \
	Scheme+/not-equal.sld \
	Scheme+/overload-for-syntax.sld \
	Scheme+/overload.sld \
	Scheme+/recursive-apply.sld \
	Scheme+/replace.sld \
	Scheme+/return.sld \
	Scheme+/set-values-plus.sld \
	Scheme+/slice.sld \
	Scheme+/source-locations.sld \
	Scheme+/square-and-cubic-root.sld \
	Scheme+/syntax.sld \
	Scheme+/when-unless.sld \
	Scheme+/while-do.sld \
	Scheme+/for-next-step.sld \
	Scheme+/lambda+.sld \
	Scheme+/def-function.sld \
	Scheme+/defun.sld \
	Scheme+/operators-list.sld \
	Scheme+/infix.sld \
	Scheme+/if-parser.sld \
	Scheme+/range.sld \
	Scheme+/array.sld \
	Scheme+/superscript.sld \
	Scheme+/program-type.sld \
	Scheme+/operators.sld \
	Scheme+/if-then-else.sld \
	Scheme+/type.sld \
	Scheme+/superscript-parser.sld \
	Scheme+/plus-minus-parser.sld \
	Scheme+/parser-declarations.sld \
	Scheme+/n-arity.sld \
	Scheme+/infix-prefix.sld \
	Scheme+/infix-prefix-postfix.sld \
	Scheme+/in-equalities.sld \
	Scheme+/pratt-infix-parser.sld \
	Scheme+/infix-with-precedence-to-prefix.sld \
	Scheme+/parse-square-brackets.sld \
	Scheme+/nfx.sld \
	Scheme+/care-of-quotes.sld \
	Scheme+/bracket-apply-for-syntax.sld \
	Scheme+/bracket-apply.sld \
	Scheme+/repeat-until.sld \
	Scheme+/def.sld \
	Scheme+/def-nfx.sld \
	Scheme+/assignment.sld \
	Scheme+.sld \
	SRFI-105/scheme-types.sld \
	SRFI-105/racket-types.sld \
	SRFI-105/loops.sld \
	SRFI-105/SRFI-105-curly-infix.sld \
	SRFI-105/annot+.sld \
	SRFI-105/gauche-types.sld \
	SRFI-105/parser-common.sld \
	SRFI-105/gauche-writer.sld \
	SRFI-110/kernel.sld

all: .gosh
	@$(GOSH) -r7 -I . tools/check-libraries.scm $(LIBRARIES) < /dev/null

.gosh:
	@$(GOSH) -V | grep -q "version 0.9.15" || { echo "Gauche 0.9.15 is required"; exit 1; }
	@echo "$(GOSH)" > .gosh

test: all
	tests/annotation.sh $(GOSH)
	tests/errors.sh
	GOSH=$(GOSH) tests/run-tests.sh
	cd tests && $(GOSH) -r7 -I .. run-sweet-testsuite.scm < /dev/null

examples: all
	$(MAKE) -C examples

clean:
	$(MAKE) -C examples clean
	rm -f .gosh

.PHONY: all test examples clean
