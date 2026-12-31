;; Lasa's tests (Lasa Seminar 27). Run: kawa tests_lasa.scm
(include "let.scm")

(display (if (equal? (binpow 2 0) 1) "binpow 4 SUCCESS" "binpow 4 FAILURE"))(newline)
(display (if (equal? (binpow 2 3) 8) "binpow 5 SUCCESS" "binpow 5 FAILURE"))(newline)
(display (if (equal? (binpow 15 7) 170859375) "binpow 6 SUCCESS" "binpow 6 FAILURE"))(newline)
