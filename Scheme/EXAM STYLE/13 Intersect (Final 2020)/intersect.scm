;; Write your code here. You can add helper functions.
(define (intersect a b)
  'todo)


;; !!!ამ ხაზის ქვემოთ არაფერი შეცვალოთ!!!

;; 1
(display (if (equal? (intersect '(1 2 3 4 5 6)
				'(0 2 3 5 7))
		     '(2 3 5)) "1 SUCCESS" "1 FAILURE"))(newline)
;; 2
(display (if (equal? (intersect '(1 2 2 2)
				'(1 1 2 2))
		     '(1 2 2)) "2 SUCCESS" "2 FAILURE"))(newline)
;; 3
(display (if (equal? (intersect '()
				'(1 2 3))
		     '()) "3 SUCCESS" "3 FAILURE"))(newline)
;; 4
(display (if (equal? (intersect '(0 1 1 7 9 10 11 11 100)
				'(0 0 3 4 5 8 9 9 11 1000))
		     '(0 9 11)) "4 SUCCESS" "4 FAILURE"))(newline)
