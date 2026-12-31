;; Lasa's tests (Lasa Seminar 25). Run: kawa tests_lasa.scm
(include "examples.scm")

(display (if (equal? (sorted? '(1 2 3)) #t) "3 SUCCESS" "3 FAILURE"))(newline)
(display (if (equal? (sorted? '(5 3 6)) #f) "4 SUCCESS" "4 FAILURE"))(newline)
