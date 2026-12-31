;; Lasa's tests (Lasa Seminar 26). Run: kawa tests_lasa.scm
(include "mapping.scm")

(display (if (equal? (count 4 '()) 0) "count 1 SUCCESS" "count 1 FAILURE"))(newline)
(display (if (equal? (count 5 '(1 2 3 5 1 5 1 5)) 3) "count 2 SUCCESS" "count 2 FAILURE"))(newline)
; შეიძლება სხვა პასუხებიც იყოს ამიტომ თუ გაფეილდა ცალკე გაუშვით და ნახეთ სწორად აბრუნებს თუ არა
(display (if (equal? (set '(1 1 2 2 3 3 4)) '(1 2 3 4)) "set 1 SUCCESS" "set 1 FAILURE"))(newline)
(display (if (equal? (set '(5 1 5 1 5)) '(1 5)) "set 2 SUCCESS" "set 2 FAILURE"))(newline)
(display (if (equal? (frequency '(1 1 2 2 3 3 4)) '((1 2) (2 2) (3 2) (4 1))) "frequency 1 SUCCESS" "frequency 1 FAILURE"))(newline)
(display (if (equal? (frequency '(5 1 5 1 5)) '((1 2) (5 3))) "frequency 2 SUCCESS" "frequency 2 FAILURE"))(newline)
