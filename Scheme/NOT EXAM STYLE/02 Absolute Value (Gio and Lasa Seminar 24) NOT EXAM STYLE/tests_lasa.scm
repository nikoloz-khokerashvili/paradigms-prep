;; Lasa's tests (Lasa Seminar 24). Run: kawa tests_lasa.scm
(include "basics.scm")

(display (if (equal? (abs_ 0) 0) "3 SUCCESS" "3 FAILURE"))(newline)
(display (if (equal? (abs_ 10) 10) "4 SUCCESS" "4 FAILURE"))(newline)
(display (if (equal? (abs_ -8) 8) "5 SUCCESS" "5 FAILURE"))(newline)
