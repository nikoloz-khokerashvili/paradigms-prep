;; Lasa's tests (Lasa Seminar 27). Run: kawa tests_lasa.scm
(include "let.scm")

(display (if (equal? (isWay? '((1 2) (2 3) (1 3) (2 4)) 1 4) #t) "isWay? 16 SUCCESS" "isWay? 16 FAILURE"))(newline)
(display (if (equal? (isWay? '((1 2) (2 3) (1 3) (4 5)) 1 5) #f) "isWay? 17 SUCCESS" "isWay? 17 FAILURE"))(newline)
(display (if (equal? (isWay? '((1 2)) 1 1) #t) "isWay? 18 SUCCESS" "isWay? 18 FAILURE"))(newline)
