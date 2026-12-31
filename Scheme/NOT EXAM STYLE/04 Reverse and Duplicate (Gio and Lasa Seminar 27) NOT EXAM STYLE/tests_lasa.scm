;; Lasa's tests (Lasa Seminar 27). Run: kawa tests_lasa.scm
(include "let.scm")

(display (if (equal? (reverseDup '()) '()) "reverseDup 1 SUCCESS" "reverseDup 1 FAILURE"))(newline)
(display (if (equal? (reverseDup '(1)) '(1 1)) "reverseDup 2 SUCCESS" "reverseDup 2 FAILURE"))(newline)
(display (if (equal? (reverseDup '(1 2 3)) '(3 2 1 3 2 1)) "reverseDup 3 SUCCESS" "reverseDup 3 FAILURE"))(newline)
