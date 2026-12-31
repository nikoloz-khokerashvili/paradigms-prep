;; Lasa's tests (Lasa Seminar 26). Run: kawa tests_lasa.scm
(include "mapping.scm")

(display (if (equal? (multiply 2 '(1 1 2 2 3)) '(1 1 1 1 2 2 2 2 3 3)) "multiply 1 SUCCESS" "multiply 1 FAILURE"))(newline)
(display (if (equal? (multiply 4 '(5 1)) '(5 5 5 5 1 1 1 1)) "multiply 2 SUCCESS" "multiply 2 FAILURE"))(newline)
