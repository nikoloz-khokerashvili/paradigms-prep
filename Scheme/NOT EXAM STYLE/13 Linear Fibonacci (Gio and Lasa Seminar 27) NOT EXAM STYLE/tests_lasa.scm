;; Lasa's tests (Lasa Seminar 27). Run: kawa tests_lasa.scm
(include "let.scm")

(display (if (equal? (fib 0) 0) "fib 7 SUCCESS" "fib 7 FAILURE"))(newline)
(display (if (equal? (fib 2) 1) "fib 8 SUCCESS" "fib 8 FAILURE"))(newline)
(display (if (equal? (fib 7) 13) "fib 9 SUCCESS" "fib 9 FAILURE"))(newline)
