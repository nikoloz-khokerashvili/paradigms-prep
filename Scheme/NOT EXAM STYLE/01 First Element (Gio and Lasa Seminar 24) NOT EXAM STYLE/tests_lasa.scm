;; Lasa's tests (Lasa Seminar 24). Run: kawa tests_lasa.scm
(include "basics.scm")

(display (if (equal? (first-elem '(1 2 3)) 1) "1 SUCCESS" "1 FAILURE"))(newline)
(display (if (equal? (first-elem '()) "None") "2 SUCCESS" "2 FAILURE"))(newline)
