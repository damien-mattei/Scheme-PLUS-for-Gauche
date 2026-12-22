;; Translated from Scheme+ for MIT Scheme (modulo.sld) for Gauche.
;; Translated from Scheme+ for CHICKEN (modulo.scm) for MIT Scheme.
;; Translated from Scheme+ for Racket (modulo.rkt) for Guile.



(define-library (Scheme+ modulo)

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
	(Scheme+ gauche-compat))

  (export
	%
	orig-%)

  (begin




  


  (define % modulo)
  (define orig-% modulo)
  




 ;  end library

  ) ; end begin
) ; end library
