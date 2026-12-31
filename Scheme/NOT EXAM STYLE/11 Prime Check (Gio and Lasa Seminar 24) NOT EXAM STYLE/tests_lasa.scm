;; Lasa's tests (Lasa Seminar 24). Run: kawa tests_lasa.scm
(include "basics.scm")

(display (if (equal? (prime? 2) #t) "18 SUCCESS" "18 FAILURE"))(newline)
(display (if (equal? (prime? 12) #f) "19 SUCCESS" "19 FAILURE"))(newline)
(display (if (equal? (prime? 1) #f) "20 SUCCESS" "20 FAILURE"))(newline)
