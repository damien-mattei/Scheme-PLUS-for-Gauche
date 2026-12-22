;; check-libraries.scm : loads the libraries given (files .sld , in the order of their dependencies) one by one , and tells
;; which ones Gauche can not load , with the error ; exit code 1 if one fails
;; usage : gosh -r7 -I . tools/check-libraries.scm Scheme+/x.sld ...
(import (scheme base) (scheme write) (scheme read) (scheme eval) (scheme repl) (scheme file) (scheme process-context)
	(only (gauche base) condition-message))

(define (library-name file) ; the name in the file
  (with-input-from-file file
    (lambda () (let loop () (let ((x (read))) (cond ((eof-object? x) #f) ((and (pair? x) (eq? (car x) 'define-library)) (cadr x)) (else (loop))))))))

(define failures 0)
(define checked 0)
(define (check file)
  (let ((name (library-name file)))
    (guard (e (#t (set! failures (+ failures 1))
		  (display "FAILED ") (display name) (display " : ")
		  (display (if (error-object? e) (condition-message e) e)) (newline)))
      ;; a library of its own imports it : the names imported do not change this program
      (eval `(define-library (check-libraries ,(+ failures checked)) (import ,name)) (interaction-environment)))
    (set! checked (+ checked 1))))

(define files (cdr (command-line)))
(for-each check files)
(display (- (length files) failures)) (display " libraries loaded out of ") (display (length files)) (newline)
(exit (if (= failures 0) 0 1))
