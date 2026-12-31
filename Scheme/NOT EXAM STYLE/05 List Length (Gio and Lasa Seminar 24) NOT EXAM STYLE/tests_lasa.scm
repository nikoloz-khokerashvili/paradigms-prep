;; Lasa's tests (Lasa Seminar 24). Run: kawa tests_lasa.scm
(include "basics.scm")

(display (if (equal? (length_ '()) 0) "11 SUCCESS" "11 FAILURE"))(newline)
(display (if (equal? (length_ '(1 2 3 4 5)) 5) "12 SUCCESS" "12 FAILURE"))(newline)
