;; Lasa's tests (Lasa Seminar 24). Run: kawa tests_lasa.scm
(include "basics.scm")

(display (if (equal? (right-triangle '(1 2 3)) #f) "6 SUCCESS" "6 FAILURE"))(newline)
(display (if (equal? (right-triangle '(3 4 5)) #t) "7 SUCCESS" "7 FAILURE"))(newline)
