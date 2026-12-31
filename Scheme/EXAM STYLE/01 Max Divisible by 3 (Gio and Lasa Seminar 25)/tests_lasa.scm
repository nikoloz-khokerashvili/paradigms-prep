;; Lasa's tests (Lasa Seminar 25). Run: kawa tests_lasa.scm
(include "examples.scm")

(display (if (equal? (max_ '()) 0) "5 SUCCESS" "5 FAILURE"))(newline)
(display (if (equal? (max_ '(4 5 3)) 5) "6 SUCCESS" "6 FAILURE"))(newline)
(display (if (equal? (filter_ positive? '(1 -2 45 -10 -20)) '(1 45)) "7 SUCCESS" "7 FAILURE"))(newline)
(display (if (equal? (filter_ odd? '(4 5 3)) '(5 3)) "8 SUCCESS" "8 FAILURE"))(newline)
(display (if (equal? (max_divisible3 '(4 9 3)) 9) "9 SUCCESS" "9 FAILURE"))(newline)
(display (if (equal? (max_divisible3 '(4 8)) 0) "10 SUCCESS" "10 FAILURE"))(newline)
(display (if (equal? (max_divisible3 '(33 48 22 102)) 102) "11 SUCCESS" "11 FAILURE"))(newline)
