#!/bin/bash
# annotation.sh [GOSH] : the program annotation/prog+.scm (ANNOTATION-ON) and its library , converted , then run by Gauche ,
# must print expected.txt
D=$(cd "$(dirname "$0")" && pwd); R=$(dirname "$D"); G=${1:-$(cat "$R/.gosh")}
T=$(mktemp -d); trap 'rm -rf "${T:?}"' EXIT; cd "$T" || exit 1; mkdir -p lib/my
"$R/curly-infix2prefix4gauche" "$D/annotation/lib+.sld" > lib/my/lib.sld && "$R/curly-infix2prefix4gauche" "$D/annotation/prog+.scm" > prog.scm || exit 1
timeout 100 "$G" -r7 -I "$R" -I lib prog.scm < /dev/null > out 2>&1
if diff "$D/annotation/expected.txt" out > d; then echo "annotation : ok"; else echo "annotation : FAILED"; head -12 d; exit 1; fi
