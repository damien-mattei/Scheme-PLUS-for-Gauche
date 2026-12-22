;; Translated from Scheme+ for MIT Scheme (overload-for-syntax.sld) for Gauche.
;; Translated from Scheme+ for CHICKEN (overload.scm) for MIT Scheme.
;; The procedures used by the macros of (Scheme+ overload) at expansion time.

(define-library (Scheme+ overload-for-syntax)

  (import
	(except (scheme base) case cond do unless when)
	(scheme case-lambda)
	(scheme char)
	(scheme complex)
	(scheme cxr)
	(scheme eval)
	(scheme file)
	(scheme inexact)
	(scheme lazy)
	(scheme process-context)
	(scheme read)
	(scheme write)
	(Scheme+ gauche-compat)
	(Scheme+ syntax-case)
	(only (srfi 1)
	      every)
	(only (gauche base)
	      find-module module-exports global-variable-bound? global-variable-ref is-a? <syntax> <macro>)
	(only (Scheme+ gauche-names)
	      exact-integer? make-key-weak-eqv-hash-table hash-table-set! hash-table-ref/default))

  (export
	already-overloaded? current-expression definition-expansion exported-binding find-library
	imported-binding imported-value module-name? note-overloaded! operator-overload-kind overload-expansion)

  (begin



  ;; Gauche : the code being expanded (a program , a library , the REPL) is in a module , the one being compiled
  ;; (vm-current-module of gauche.internal ; current-module would be the module of this library). A name that the program
  ;; imports and overloads becomes a variable of the program , created before its value is computed : the procedure to
  ;; overload is then the imported value , taken at expansion time and quoted (current-expression).
  (define vm-current-module (global-variable-ref (find-module 'gauche.internal) 'vm-current-module))
  (define (current-senv) (vm-current-module))

  ;; the names already overloaded in each module , at expansion time : the next overloads of a name refer to the
  ;; overloaded procedure already defined
  (define overloaded-in-modules (make-key-weak-eqv-hash-table)) ; module -> list of names

  (define (note-overloaded! id)
    (let ((senv (current-senv)))
      (hash-table-set! overloaded-in-modules senv
		       (cons (syntax->datum id) (hash-table-ref/default overloaded-in-modules senv '())))))

  (define (already-overloaded? id)
    (and (memq (syntax->datum id) (hash-table-ref/default overloaded-in-modules (current-senv) '())) #t))

  ;; the module of a library name ((scheme base) -> scheme.base , (srfi 1) -> srfi.1) , if it is loaded , or #f
  (define (find-library d)
    (and (pair? d)
	 (find-module (string->symbol (let join ((l d))
					(let ((s (if (symbol? (car l)) (symbol->string (car l)) (number->string (car l)))))
					  (if (null? (cdr l)) s (string-append s "." (join (cdr l))))))))))

  ;; a value , not a macro
  (define (value-binding? m sym)
    (and (global-variable-bound? m sym)
	 (let ((v (global-variable-ref m sym #f))) (not (or (is-a? v <syntax>) (is-a? v <macro>))))))

  ;; in (overload-operator proc x funct (pred ...)) , is x a library name rather than the list of return values ?
  ;; a library name is a list of symbols naming an existing library , as (scheme base) or (srfi 1)
  (define (module-name? stx)
    (let ((d (syntax->datum stx)))
      (and (pair? d)
	   (list? d)
	   (every (lambda (x) (or (symbol? x) (exact-integer? x))) d)
	   (find-library d)
	   #t)))

  ;; is the value sym exported by the library named d ?
  (define (exported-binding d sym)
    (let ((m (find-library d)))
      (and m
	   (let ((e (module-exports m))) (or (eq? e #t) (memq sym e)))
	   (value-binding? m sym))))

  ;; is the value sym imported in the code being expanded ? its value
  (define (imported-binding sym)
    (value-binding? (current-senv) sym))
  (define (imported-value sym)
    (global-variable-ref (current-senv) sym))

  ;; the expression of the current procedure of the name proc-stx : the name itself when it is already overloaded in
  ;; this module (the next overloads add to it , even with a library given) ; the binding of the given library , or
  ;; the imported value , quoted (the name would be the variable of the program , not yet given a value) ; #f for a new name
  (define (current-expression proc-stx module-stx)
    (define sym (syntax->datum proc-stx))
    (cond ((already-overloaded? proc-stx) proc-stx) ; the next overloads add to the overloaded procedure of the module
	  (module-stx (with-syntax ((proc proc-stx) (module module-stx)) (syntax (@ module proc))))
	  ((imported-binding sym) (list 'quote (imported-value sym)))
	  (else (syntax #f))))

  ;; (define proc (overload-add! <current> 'proc kind overload-kind funct (list pred ...)))
  (define (overload-expansion stx proc-stx module-stx kind overload-kind funct-stx preds-stx)
    (syntax-case preds-stx ()
      ((pred ...) #t)
      (_ (syntax-violation 'overload "expected a list of predicates" stx preds-stx)))
    (let ((current (current-expression proc-stx module-stx)))
      (note-overloaded! proc-stx)
      (with-syntax ((proc proc-stx) (current current) (kind (datum->syntax proc-stx kind))
		    (overload-kind (datum->syntax proc-stx overload-kind))
		    (funct funct-stx) ((pred ...) preds-stx))
	(syntax (define proc (overload-add! current 'proc 'kind 'overload-kind funct (list pred ...)))))))

  ;; the kind of an overload of an operator from its predicates : 1 predicate n-ary , 2 predicates binary
  (define (operator-overload-kind stx preds-stx)
    (syntax-case preds-stx ()
      ((pred) 'n-ary)
      ((pred1 pred2) 'exact)
      (_ (syntax-violation 'overload-operator
			   "expected 1 predicate (n-ary overload : all arguments of that type) or 2 predicates (binary overload)"
			   stx preds-stx))))

  ;; (define proc <the overloaded procedure , without overload yet>) : the first step of the old macros
  (define (definition-expansion proc-stx module-stx kind)
    (let ((current (current-expression proc-stx module-stx)))
      (note-overloaded! proc-stx)
      (with-syntax ((proc proc-stx) (current current) (kind (datum->syntax proc-stx kind)))
	(syntax (define proc (overloaded-procedure-of current 'proc 'kind))))))

  ) ; end begin
) ; end library
