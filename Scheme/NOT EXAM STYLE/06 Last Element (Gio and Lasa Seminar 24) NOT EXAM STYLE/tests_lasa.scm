;; Lasa's tests (Lasa Seminar 24). Run: kawa tests_lasa.scm
(include "basics.scm")

(display (if (equal? (last-elem '(1 2 3)) 3) "8 SUCCESS" "8 FAILURE"))(newline)
(display (if (equal? (last-elem '(5)) 5) "9 SUCCESS" "9 FAILURE"))(newline)
(display (if (equal? (last-elem '()) "None") "10 SUCCESS" "10 FAILURE"))(newline)
