;; Translated from Scheme+ for MIT Scheme (little-greater-or-equal.sld) for Gauche.
;; Translated from Scheme+ for CHICKEN (little-greater-or-equal.scm) for MIT Scheme.
;; Translated from Scheme+ for Racket (little-greater-or-equal.rkt) for Guile.



(define-library (Scheme+ little-greater-or-equal)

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
	≤
	≥)

  (begin




  

  ;; {3 ≤ 4}
  ;; #t

  ;; {3 ≤ 4 ≤ 5}
  ;; #t
  (define ≤ <=)

  (define ≥ >=)

  ) ; end begin
) ; end library
