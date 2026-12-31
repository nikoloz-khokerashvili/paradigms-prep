;; Lasa's tests (Lasa Seminar 24). Run: kawa tests_lasa.scm
(include "basics.scm")

(display (if (equal? (k-th-element '(1 2 3) 2) 3) "13 SUCCESS" "13 FAILURE"))(newline)
(display (if (equal? (k-th-element '() 0) "None") "14 SUCCESS" "14 FAILURE"))(newline)
