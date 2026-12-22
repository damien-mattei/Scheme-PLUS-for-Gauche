#!/bin/bash
# run-benchmarks.sh : the benchmarks of Scheme+ for Gauche (translated from examples/benchmarks of Scheme+ for Racket) :
# the four programs written five times (bench-scheme.scm , bench-scheme+.scm , bench-annotated+.scm , bench-infix+.scm ,
# bench-infix-annotated+.scm) , the files of Scheme+ converted by curly-infix2prefix4gauche , each program run by gosh ; a table
# of the times (the median of 3 elapsed times in ms , bench-common.sld) by benchmark and version , and the check that all the
# versions give the same results.
# Usage : ./run-benchmarks.sh [version ...]   (default : the five versions ; ex. : ./run-benchmarks.sh bench-annotated+)
#         BENCH=matrices ./run-benchmarks.sh  : only one benchmark (floats , matrices , integers , trapezoids)
# To run on a machine at rest ; on a processor with performance and efficiency cores , on a performance core
# (taskset -c 4 ./run-benchmarks.sh , see lscpu -e).
# make must have been run in the repository ; Gauche is the one given to make , or GOSH=/path/of/gosh
B=$(cd "$(dirname "$0")" && pwd)
R=$(cd "$B/../.." && pwd)                 # the directory of Scheme+ for Gauche
GOSH=${GOSH:-$(cat "$R/.gosh" 2>/dev/null || echo gosh)}
T=$(mktemp -d)
trap 'rm -rf $T' EXIT
VERSIONS=${*:-bench-scheme bench-scheme+ bench-annotated+ bench-infix+ bench-infix-annotated+}
cp "$B/bench-common.sld" "$B/bench-scheme.scm" $T/
for v in $VERSIONS; do
  case $v in *+) "$R/curly-infix2prefix4gauche" "$B/$v.scm" > "$T/$v.scm" 2> "$T/$v.log" ||
                   { echo "$v : the conversion failed"; cat "$T/$v.log"; exit 1; } ;; esac
done
for v in $VERSIONS; do
  (cd $T && "$GOSH" -r7 -I "$R" -I . "$v.scm" < /dev/null) > $T/out.txt 2>&1
  [ $? = 0 ] && grep -q " ; " $T/out.txt || { echo "$v failed"; cat $T/out.txt; exit 1; }
  grep " ; " $T/out.txt >> $T/times.txt
done
echo "times in ms :"
awk -F' ; ' '
  { if (!($2 in seen)) { seen[$2] = 1; b[++nb] = $2 }
    if (!($1 in seenv)) { seenv[$1] = 1; v[++nv] = $1 }
    t[$2, $1] = $3 ; r[$2, $1] = $4 }
  END {
    for (i = 1; i <= nb; i++) {
      printf "  %s :\n", b[i]; same = "#t"
      for (j = 1; j <= nv; j++) { printf "    %-26s %6d\n", v[j], t[b[i], v[j]]; if (r[b[i], v[j]] != r[b[i], v[1]]) same = "#f" }
      printf "    same results : %s (%s)\n", same, r[b[i], v[1]]
    } }' $T/times.txt
