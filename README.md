<body>
  <p>
      <br>
  </p>
  <div align="center">
    <br>
  </div>
  <div align="center"><img moz-do-not-send="true" src="Scheme+io_fichiers/Scheme+.png" title="by Damien MATTEI"
        alt="Scheme+" width="290" height="65"></div>
    <h2 style="text-align: center;"><span style="color: #00cccc;"><i>Enhancing
          Scheme (and Lisp-like) language. </i></span></h2>
    <h2 style=" text-align: center;">Damien Mattei<br>
    </h2>
    <p style="text-align: center;"><i><br>
      </i></p>
    <p style="text-align: center;"><i>"Doubts are such tiny things. A mind with
        no room for doubts must have no room for thoughts either."</i> -<a href="https://www.ics.uci.edu/%7Epattis/"
        target="_blank">R. Patti</a></p>
    <p style="text-align: center;"><br>
    </p>
    <h1 style="text-align: center;"><b><span style="color: #000099;">Scheme+</span></b><b><span
          style="color: #999999;"> <font size="+2">version 23.1 for Gauche<br>
          </font></span></b></h1>
    <p><br>
    </p>
    <p><b>Documentation:</b> the API of Scheme+ for Gauche is almost identical to the one of Scheme+ for Racket , see the
    <a href="https://damien-mattei.github.io/Scheme-PLUS-for-Racket/Scheme-PLUS-for-Racket.html" target="_blank">documentation of Scheme+ for Racket</a>.
    The differences are listed below (mainly : &lt;- and := only assign , a variable is defined with &lt;+ , the programs
    are converted by a parser before Gauche runs them , and they import themselves the libraries of R7RS that they use).</p>
    <p><b>Other versions:</b> Scheme+ for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Racket" target="_blank">Racket</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Guile" target="_blank">Guile</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Kawa" target="_blank">Kawa</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Chicken" target="_blank">CHICKEN</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Chez" target="_blank">Chez Scheme</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Gambit" target="_blank">Gambit</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-MIT" target="_blank">MIT Scheme</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Loko" target="_blank">Loko Scheme</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Larceny" target="_blank">Larceny</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-s7" target="_blank">s7</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Gerbil" target="_blank">Gerbil</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Cyclone" target="_blank">Cyclone</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Sagittarius" target="_blank">Sagittarius</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Chibi" target="_blank">Chibi</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Skint" target="_blank">Skint</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Kaappi" target="_blank">Kaappi</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-IronScheme" target="_blank">IronScheme</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Mosh" target="_blank">Mosh</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Ypsilon" target="_blank">Ypsilon</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-TR7" target="_blank">TR7</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Scheme48" target="_blank">Scheme48</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Foment" target="_blank">Foment</a> and for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Picrin" target="_blank">Picrin</a>.</p>

<h2><u>Version 23.1:</u></h2>
<p>The loops for , while and do ... while translated by the type annotation are faster : a loop gives its value , without an
assignment at its end , when only one of its variables is used after it (Gauche puts an assigned variable in a box). On the
benchmarks of Scheme+ annotated in infix , the integers (Syracuse) take about 9 % less time and the trapezoids 5 % less : they
run now at the speed of the same programs written in Scheme. The flonums and the matrices do not change. Nothing changes in
the programs : convert them again. This version concerns only Gauche.</p>

<h2><u>Version 23.0:</u></h2>
<p>The first version of Scheme+ for Gauche , at the level of the version 23.0 of the eight other versions (Racket , Guile ,
Kawa , CHICKEN , Chez Scheme , Gambit , MIT Scheme , Loko Scheme) : the libraries of Scheme+ and the parser are translated
from the MIT Scheme version , with the same features : infix with operator precedence (Pratt parser) , chained comparisons
that evaluate a middle operand once ({0 &lt; f(x) &lt;= 3}) , superscripts , postfix , square brackets and slices , def with
return , overloading , the pragmas CARE-OF-QUOTES-ON / CARE-OF-QUOTES-OFF , the declaration
<code>(declare-literal op ...)</code> , the type annotation (ANNOTATION-ON) and the loops for , while and do ... while
translated with it into loops with arguments (the pragmas LOOPS-OFF / LOOPS-ON). The programs can also be written with the
sweet-expressions (SRFI 110).</p>
<p>The libraries of Scheme+ are R7RS libraries (define-library) , that Gauche compiles for its virtual machine when a program
imports them.</p>

<h3>Requirements and build</h3>
<p><b>Gauche 0.9.15</b> (<a href="https://practical-scheme.net/gauche/" target="_blank">Gauche</a> , developed and tested with
the version 0.9.15 built from its sources , on x86-64 under <b>Linux</b>) , and nothing else : the procedures of SRFI 25
(arrays) and SRFI 43 , match , and the forms of Racket and Guile that Scheme+ uses are in its libraries. An other version of
Gauche is refused by make : Scheme+ uses some internal procedures of Gauche (the module of the code being expanded , for the
overloading).</p>
<p>Nothing is compiled. In the directory of Scheme+ for Gauche :</p>
<pre>
make
</pre>
<p>loads each library of Scheme+ , those of the parser (SRFI-105/) and the reader of SRFI 110 (SRFI-110/kernel.sld) in the
order of their dependencies , and tells the ones that Gauche can not load , in less than one second. When gosh is not in the
PATH , it is given the first time : <code>make GOSH=/path/to/bin/gosh</code> (the path is kept in the file .gosh , used by
the parsers , the tests and the examples).</p>

<h3>Converting and running a program</h3>
<p><b>The programs are converted by the parser curly-infix2prefix4gauche</b> , then run by gosh in R7RS mode , with the
directory of Scheme+ for Gauche (&lt;dir&gt;) in its load path :</p>
<pre>
&lt;dir&gt;/curly-infix2prefix4gauche program+.scm &gt; program.scm
gosh -r7 -I &lt;dir&gt; program.scm
</pre>
<p>The options of the parser : <b>--verbose</b> , <b>--help</b>. The comments are not copied into the converted file. The
parser gives the same code as the parser of Racket (curly-infix2prefix4racket.rkt) , checked on the 46 programs of Scheme+
in curly infix of its tests (one difference : Gauche reads <code>1.0+0.0i</code> as the real number 1.0) , and on their 21
programs with the type annotation , before its final pass for Gauche :</p>
<ul>
<li>the names given again by (Scheme+) (define , if , do , when , unless , declare) are excluded from (scheme base) (Gauche
keeps the last of two imports of a name) ;</li>
<li>an expression written before a definition in a body (Gauche refuses it) is written <code>(define scheme+-dummy-1
(begin expression (if #f #f)))</code> ;</li>
<li>the definitions at the beginning of a body (<code>{x &lt;+ e}</code> , <code>(define x e)</code>) are written as the
bindings of a let* , when e does not use a name defined after it : Gauche puts a variable of a body in a box , 4 to 5 times
slower in a loop than a variable of let* ;</li>
<li>a loop translated by the type annotation (see below) gives its value , <code>(let ((sum (let $loop$ ... $sum$))) ...)</code> ,
when only one of its variables is used after it , instead of an assignment at its end : Gauche puts an assigned variable in a
box , slower.</li>
</ul>
<p>Example :</p>
<pre>
(import (scheme base) (scheme write) (Scheme+))

(def (g n)
  (when {n &gt; 2} (return 'big))
  'small)

{v &lt;+ (vector 1 2 3)}
{v[0] &lt;- 9}
(display (list {3 * 2 + 1} (g 5) v {v[1 :]} {2 ** 10}))
</pre>
<p>displays <code>(7 big #(9 2 3) #(2 3) 1024)</code>.</p>
<p><b>A program imports itself the libraries of R7RS that it uses</b> : <code>(scheme base)</code> , <code>(scheme
write)</code> for display , <code>(scheme inexact)</code> for sqrt , exp , sin ... , <code>(scheme cxr)</code> for caddr ,
<code>(scheme char)</code> , <code>(scheme read)</code> , <code>(scheme case-lambda)</code> ... All the imports are at the
beginning of the program. The other procedures of Gauche are in its modules : <code>(import (only (gauche base)
print))</code>.</p>
<p><b>A library of the program</b> (define-library) is converted as a program , in a file lib/NAME.sld for example (a
library (my lib) in lib/my/lib.sld) ; Gauche finds it with <code>gosh -r7 -I &lt;dir&gt; -I lib program.scm</code>. The
<a href="examples/Makefile">Makefile of the examples</a> does it for the library of matrices of the neural network.</p>

<h3 id="type-annotation">The type annotation</h3>
<p>In a region ANNOTATION-ON , with the forms <code>(type flonum? x)</code> , <code>(type fixnum? i)</code> ... , the
annotation of Scheme+ (the same as in Racket) specializes the operations : {x * y} of two flonums , {i + 1} of a fixnum ,
v[i] of a vector ... The converted program imports the operations that it uses from <code>(Scheme+ gauche-names)</code> ,
under the names flo:+ flo:* flo:sqrt ... and int:+ int:* int:quotient ... : <b>they are the generic operations of
Gauche</b> (+ , * , sqrt ...) , that its virtual machine computes without a call (the fl+ of SRFI 144 is a call , 9 times
slower) , and that a program that overloads + does not change. As in Guile , <b>they do not check the types</b> : an exact 3
given for a flonum gives the result of the generic operation , not an error. For example :</p>
<pre>
(define (horner x)
  (type flonum? x)
  {1.0 + x * {2.0 + x * 3.0}})
</pre>
<p>is converted into :</p>
<pre>
(define (horner x)
  (flo:+ 1.0 (flo:* x (flo:+ 2.0 (flo:* x 3.0)))))
</pre>
<p>In a region ANNOTATION-ON the parser translates also the loops for , while and do ... while of Scheme+ , whose
variables are modified by an assignment at each turn , into loops with arguments , as the do of R7RS (SRFI-105/loops) :</p>
<pre>
{sum &lt;+ 0.0}
(for ({k &lt;+ 0} {k &lt; n} {k := k + 1})
  {sum := sum + v[k]})
</pre>
<p>The variables modified in an if , a when or an inner loop , or used by a lambda , stay assigned ; a loop with break or
continue is not translated. Limit , as with the do of R7RS : a procedure called in the loop that keeps its continuation
(call/cc) and goes back to it several times finds the variables as they were at the call. The pragma <b>LOOPS-OFF</b>
stops this translation , by region as ANNOTATION-OFF , <b>LOOPS-ON</b> starts it again : see
<a href="https://damien-mattei.github.io/Scheme-PLUS-for-Racket/Scheme-PLUS-for-Racket.html#%28part._loops-annotation%29" target="_blank">the manual</a>.</p>
<p>The times of the benchmarks of Scheme+ (<a href="examples/benchmarks">examples/benchmarks</a> , translated from Scheme+
for Racket , <b>examples/benchmarks/run-benchmarks.sh</b>) , in ms (the median of 3 elapsed times , on one performance
core) , without the annotation and with it (prefix source / infix source) :</p>
<table>
<tr><th></th><th>flonums</th><th>product of matrices</th><th>integers (Syracuse)</th><th>trapezoids</th></tr>
<tr><td>Scheme (without Scheme+)</td><td>3200</td><td>5110</td><td>4170</td><td>1370</td></tr>
<tr><td>Scheme+ without the annotation</td><td>3860 / 4430</td><td>5950 / 22570</td><td>4190 / 7320</td><td>1360 / 2500</td></tr>
<tr><td>Scheme+ with the annotation</td><td>3890 / 3030</td><td>5650 / 5340</td><td>4210 / 4200</td><td>1360 / 1370</td></tr>
</table>
<p>All the versions give the same results. With the annotation a program of Scheme+ runs as fast as the same program written
in Scheme. Without it , the square brackets ($bracket-apply$ , that finds the type of the container at each access) and the
variables assigned by the loop for make the product of matrices in infix more than 4 times slower.</p>

<h3 id="sweet-expressions">Sweet-expressions (SRFI 110)</h3>
<p>A program can be written with the indentation instead of the parenthesis , as with
<a href="https://github.com/damien-mattei/Scheme-PLUS-for-Racket/tree/main/SRFI-110" target="_blank">SRFI 110 for Racket</a> (its reader is
translated for Gauche : SRFI-110/kernel.sld) , with the curly infix and all of Scheme+ , the type annotation included.
It is converted by the parser sweet-infix2prefix4gauche , with the same options (--verbose , --help) :</p>
<pre>
&lt;dir&gt;/sweet-infix2prefix4gauche program-sweet+.scm &gt; program.scm
</pre>
<p>Example :</p>
<pre>
import (scheme base) (scheme write) (Scheme+)

define (fib n)
  if {n &lt; 2}
    n
    {fib{n - 1} + fib{n - 2}}

display fib(25)
</pre>
<p>is <code>(define (fib n) (if (&lt; n 2) n (+ (fib (- n 1)) (fib (- n 2))))) (display (fib 25))</code> , after the import.
An empty line ends an expression. As specified by SRFI 110 , a directive written alone at the beginning of a line changes
the reading from the next datum : <code>#!curly-infix</code> reads the rest of the file with the rules of SRFI 105 ,
<code>#!sweet</code> goes back to the sweet-expressions , <code>#!no-sweet</code> reads with the read of Gauche. The
parser gives the same code as the one of SRFI 110 for Racket , checked on its 9 programs (and the 7 annotated ones , with
the annotation). The Makefile of examples/ converts the files named *-sweet+.scm with this parser , the other ones with
curly-infix2prefix4gauche.</p>

<h3>Differences with Scheme+ for Racket</h3>
<ul>
<li><b>&lt;- and := only assign</b> (set!) , they never define a variable : a variable is defined with <b>&lt;+</b> (or
define , declare). In Racket := and &lt;- define a name not yet bound. The parser writes a warning on stderr for an
assignment to a name defined nowhere in the program.</li>
<li>The procedures known by the infix parser (a procedure is not an operand) are those of R7RS and of (Scheme+).</li>
<li>The overloaded operator gets its original from the value of its name imported by the program , or from a library given
by its name : <code>(overload-operator * (scheme base) multiply-matrix-matrix (matrix? matrix?))</code>. A library that
overloads an operator excludes it from its imports and exports it , and the programs that use it exclude it from their
other imports (see <a href="examples/matrix-by-vectors%2B.scm">examples/matrix-by-vectors+.scm</a> and the neural
network). A procedure defined before the overload keeps the original operator.</li>
<li><b>There are no keyword arguments</b> : the optional parameters are those of R7RS , a rest parameter (<code>(define (f
a . r) ...)</code>) or case-lambda.</li>
<li>The records are those of R7RS (define-record-type) ; the arrays of SRFI 25 (make-array , shape , array-ref ...) , that
the square brackets read , are given by (Scheme+). The format of Racket and Guile (~a ~s ~% ...) is in
<code>(import (only (Scheme+ gauche-names) format))</code>.</li>
<li><code>(/ 1.0 0)</code> is +inf.0 , with and without the annotation (an error in Racket). <code>(sin 0)</code> is 0.0 and
<code>(exp 0)</code> is 1.0 (exact in Racket) , as in Guile ; R7RS allows both.</li>
<li>No source locations (the converted file is a new file).</li>
</ul>

<h3 id="rules">Rules of Gauche</h3>
<ul>
<li><b>A macro of the program written with syntax-case</b> uses the one of Scheme+ (Gauche has none) :
<pre>
(import (scheme base) (scheme write) (Scheme+) (Scheme+ syntax-case))

(define-syntax add2
  (syntax-case-transformer
    (lambda (stx) (syntax-case stx () ((_ a b) #'(+ a b))))))
</pre></li>
<li>A macro written with er-macro-transformer , in a library or in a program , imports it from <code>(gauche base)</code>
and also imports <code>(only (gauche keyword) :info-alist)</code> : Gauche expands er-macro-transformer read from a file into
a call with this keyword. The transformer runs in the environment of the program (or of the library) : the procedures that
it calls are imported there (caddr from <code>(scheme cxr)</code>).</li>
<li>When an error stops a program , gosh writes the message and the stack on stderr and ends with the exit code 70.</li>
</ul>

<h3>Tests</h3>
<p><b>make test</b> runs the tests of Scheme+ for MIT Scheme translated for Gauche (<b>tests/run-tests.sh</b>) : 798
checks , all pass ; the checks of the annotation with a library (tests/annotation.sh) and of the place of the errors of
reading (tests/errors.sh) ; then the test suite of the sweet-expression reader of the
<a href="https://sourceforge.net/p/readable/code" target="_blank">Readable project</a> (tests/run-sweet-testsuite.scm , 456
tests : in the strict SRFI 105 mode 455 pass , the other one is a known difference of the read of Gauche , that reads the
expected result <code>(hi \\)</code> as two symbols \ ; in the mode of Scheme+ 448 pass , the 7 others are the curly
brackets read as infix with precedence , as in the other versions). The checks of rackunit are counted by the library
(tests rackunit) of tests/rackunit.sld , each failed check is displayed with its expected and actual values. The tests that
differ from the MIT Scheme version are the ones of the types checked by the annotation (Gauche : the generic operations) and
of <code>(sin 0)</code> and <code>(exp 0)</code>.</p>

<h3>Examples</h3>
<p>In <a href="examples">examples/</a> , converted by <b>make</b> (the <a href="examples/Makefile">Makefile</a>) , or by
<b>make examples</b> in the directory of Scheme+ for Gauche : the converted files and the converted library are in
output_files_directory/.</p>
<ul>
<li><a href="examples/SssDyna%2B.scm">SssDyna+.scm</a> : the subset sum problem by dynamic programming (an array of
SRFI 25) , <b>make sssdyna</b>.</li>
<li><a href="examples/example-sweet%2B.scm">example-sweet+.scm</a> : a small program written with the sweet-expressions
(SRFI 110) and the type annotation (the sieve of Eratosthenes , Fibonacci , a product of matrices , Newton ...) ,
<b>make sweet</b>.</li>
<li><a href="examples/exo_retropropagationNhidden_layers_matrix_v3_by_vectors4gauche%2B.scm">exo_retropropagationNhidden_layers_matrix_v3_by_vectors4gauche+.scm</a>
: the neural network with N hidden layers and its back propagation , translated from Scheme+ for Racket , with the library
<a href="examples/matrix-by-vectors%2B.scm">(matrix-by-vectors)</a> (* and · overloaded for the matrices , the square
brackets of the matrices overloaded in the library and used by the program) and the type annotation : the network is a
record built by a procedure with named arguments (<code>(make-ReseauRetroPropagation 'nc #(1 2 1) 'nbiter 5000
...)</code>) , its methods are procedures , with a fixed seed (SRFI 27) : the results are the same at each run.
<b>make retro</b> (about 2 minutes and a half : the network SINE learns in 133 s).</li>
<li><a href="examples/benchmarks">benchmarks/</a> : the benchmarks of Scheme+ , <b>./run-benchmarks.sh</b> (see
<a href="#type-annotation">The type annotation</a>).</li>
</ul>
  </body>
