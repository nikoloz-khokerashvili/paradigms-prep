;; Lasa's tests (Lasa Seminar 27). Run: kawa tests_lasa.scm
(include "let.scm")

(display (if (equal? (permutation? '() '()) #t) "permutation? 13 SUCCESS" "permutation? 13 FAILURE"))(newline)
(display (if (equal? (permutation? '(1 3 4 5) '(5 3 1 4)) #t) "permutation? 14 SUCCESS" "permutation? 14 FAILURE"))(newline)
(display (if (equal? (permutation? '(1 1) '(1 2)) #f) "permutation? 15 SUCCESS" "permutation? 15 FAILURE"))(newline)
