;; Lasa's tests (Lasa Seminar 25). Run: kawa tests_lasa.scm
(include "examples.scm")

(display (if (equal? (reverse_ '()) '()) "1 SUCCESS" "1 FAILURE"))(newline)
(display (if (equal? (reverse_ '(1 2 3)) '(3 2 1)) "2 SUCCESS" "2 FAILURE"))(newline)
