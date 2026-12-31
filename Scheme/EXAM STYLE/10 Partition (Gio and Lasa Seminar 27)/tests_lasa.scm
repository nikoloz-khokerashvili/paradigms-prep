;; Lasa's tests (Lasa Seminar 27). Run: kawa tests_lasa.scm
(include "let.scm")

(display (if (equal? (partition 0 '()) '(()())) "partition 10 SUCCESS" "partition 10 FAILURE"))(newline)
(display (if (equal? (partition 4 '(3 7 1 10 4 8)) '((3 1)(7 10 4 8))) "partition 11 SUCCESS" "partition 11 FAILURE"))(newline)
(display (if (equal? (partition 5 '(6 3 2 7 8 4 1 10 2 9 8)) '((3 2 4 1 2)(6 7 8 10 9 8))) "partition 12 SUCCESS" "partition 12 FAILURE"))(newline)
