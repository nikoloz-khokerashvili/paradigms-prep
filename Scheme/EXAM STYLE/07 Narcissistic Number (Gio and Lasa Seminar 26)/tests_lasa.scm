;; Lasa's tests (Lasa Seminar 26). Run: kawa tests_lasa.scm
;; Lasa spells the function narcisisstic?; here it is narcissistic?, as in Gio's file.
(include "mapping.scm")

(display (if (equal? (digits 5) '(5)) "digits 1 SUCCESS" "digits 1 FAILURE"))(newline)
(display (if (equal? (digits 150) '(1 5 0)) "digits 2 SUCCESS" "digits 2 FAILURE"))(newline)
(display (if (equal? (list_power '(5)) '(5)) "list_power 1 SUCCESS" "list_power 1 FAILURE"))(newline)
(display (if (equal? (list_power '(1 2 3)) '(1 8 27)) "list_power 2 SUCCESS" "list_power 2 FAILURE"))(newline)
(display (if (equal? (sum '(1 2 3)) 6) "sum 1 SUCCESS" "sum 1 FAILURE"))(newline)
(display (if (equal? (sum '(9)) 9) "sum 2 SUCCESS" "sum 2 FAILURE"))(newline)
(display (if (equal? (narcissistic? 153) #t) "narcissistic? 1 SUCCESS" "narcissistic? 1 FAILURE"))(newline)
(display (if (equal? (narcissistic? 1634) #t) "narcissistic? 2 SUCCESS" "narcissistic? 2 FAILURE"))(newline)
(display (if (equal? (narcissistic? 1025) #f) "narcissistic? 3 SUCCESS" "narcissistic? 3 FAILURE"))(newline)
