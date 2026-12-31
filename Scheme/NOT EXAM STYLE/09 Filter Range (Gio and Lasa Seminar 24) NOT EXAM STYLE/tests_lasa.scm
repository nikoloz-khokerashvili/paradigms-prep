;; Lasa's tests (Lasa Seminar 24). Run: kawa tests_lasa.scm
(include "basics.scm")

(display (if (equal? (filter-range '(1 2 3 4) 2 4) '(2 3 4)) "15 SUCCESS" "15 FAILURE"))(newline)
(display (if (equal? (filter-range '(1 2 3 4) 9 14) '()) "16 SUCCESS" "16 FAILURE"))(newline)
(display (if (equal? (filter-range '(1 2 3 4) 4 1) '(1 2 3 4)) "17 SUCCESS" "17 FAILURE"))(newline)
