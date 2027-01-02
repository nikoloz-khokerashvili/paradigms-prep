;; ============================================================================
;; Scheme Lecture Exercises — Solutions (Sorted Easiest to Hardest)
;; ============================================================================
;; Note: Some functions have multiple variants or share the same name
;; (double-all, incr, sorted?, flatten). If you evaluate this entire file at
;; once, later definitions with the same name shadow earlier ones. Copy/run
;; individual exercises as needed.
;;
;; Ignored per instructions: both "bandzi kodi" sections in lec24.scm.
;; Note on unary-map: lec24.scm has swapped arguments in its recursive call
;; (unary-map (cdr seq) fn). The working version from lec26.scm is used below.
;; ============================================================================


;; ----------------------------------------------------------------------------
;; 1. factorial (Others)
;; ----------------------------------------------------------------------------
(define (factorial n)
    (if (= n 0)
        1
        (* n (factorial (- n 1)))
    )
)


;; ----------------------------------------------------------------------------
;; 2. sum-of (Lecture 22)
;; ----------------------------------------------------------------------------
(define (sum-of nums)
    (if (null? nums)
        0
        (+ (car nums) (sum-of (cdr nums)))
    )
)


;; ----------------------------------------------------------------------------
;; 3. avg (Lecture 24)
;; ----------------------------------------------------------------------------
(define (avg seq)
    (if (null? seq)
        0
        (/ (apply + seq) (length seq))
    )
)


;; ----------------------------------------------------------------------------
;; 4. double-all — without map (Lecture 24)
;; ----------------------------------------------------------------------------
(define (double-all seq)
    (if (null? seq)
        '()
        (cons (* (car seq) 2) (double-all (cdr seq)))
    )
)


;; ----------------------------------------------------------------------------
;; 5. double-all — with map (Lecture 24)
;; ----------------------------------------------------------------------------
(define (double-all seq)
    (map (lambda (x) (* x 2)) seq)
)


;; ----------------------------------------------------------------------------
;; 6. incr (Lecture 24) — clean variants (ignoring "bandzi kodi" sections)
;; ----------------------------------------------------------------------------
;; Variant A: nested helper function (closure)
(define (incr seq delta)
    (define (incr-elem elem)
        (+ elem delta)
    )

    (map incr-elem seq)
)

;; Variant B: inline lambda
(define (incr seq delta)
    (map (lambda (x) (+ x delta)) seq)
)


;; ----------------------------------------------------------------------------
;; 7. fib (Lecture 23)
;; ----------------------------------------------------------------------------
(define (fib n)
    (if (<= n 1)
        n
        (+ (fib (- n 1)) (fib (- n 2)))
    )
)


;; ----------------------------------------------------------------------------
;; 8. any-null? (Lecture 26)
;; ----------------------------------------------------------------------------
(define (any-null? seq)
    (if (null? seq)
        #f
        (if (null? (car seq))
            #t
            (any-null? (cdr seq))
        )
    )
)


;; ----------------------------------------------------------------------------
;; 9. without (Lecture 25)
;; ----------------------------------------------------------------------------
(define (without x seq)
    (if (= x (car seq))
        (cdr seq)
        (cons (car seq) (without x (cdr seq)))
    )
)


;; ----------------------------------------------------------------------------
;; 10. sorted? — numbers (Lecture 23)
;; ----------------------------------------------------------------------------
(define (sorted? nums)
    (if (<= (length nums) 1)
        #t
        (and
            (<= (car nums) (car (cdr nums))) ; (cadr nums)
            (sorted? (cdr nums))
        )
    )
)


;; ----------------------------------------------------------------------------
;; 11. sorted? — generic with comparator (Lecture 24)
;; ----------------------------------------------------------------------------
(define (sorted? seq cmp)
    (if (<= (length seq) 1)
        #t
        (and
            (cmp (car seq) (cadr seq))
            (sorted? (cdr seq) cmp)
        )
    )
)


;; ----------------------------------------------------------------------------
;; 12. unary-map (Lecture 24 / Lecture 26)
;; Using the fixed version from lec26.scm (lec24.scm swaps fn and (cdr seq))
;; ----------------------------------------------------------------------------
(define (unary-map fn seq)
    (if (null? seq)
        '()
        (cons
            (fn (car seq))
            (unary-map fn (cdr seq))
        )
    )
)


;; ----------------------------------------------------------------------------
;; 13. flatten — without map (Lecture 23)
;; ----------------------------------------------------------------------------
; mine (also handles non-list input)
(define (flatten seq)
    (if (not (list? seq))
        (list seq)
        (if (null? seq)
            '()
            (append (flatten (car seq)) (flatten (cdr seq)))
        )
    )
)

; lekva (assumes that the input is a list)
(define (flatten seq)
    (cond
        ((null? seq) '())
        ((list? (car seq))
            (append (flatten (car seq)) (flatten (cdr seq)))
        )
        (else
            (cons (car seq) (flatten (cdr seq)))
        )
    )
)


;; ----------------------------------------------------------------------------
;; 14. flatten — with map (Lecture 23)
;; ----------------------------------------------------------------------------
(define (flatten seq)
    (if (not (list? seq))
        (list seq)
        (apply append (map flatten seq))
    )
)


;; ----------------------------------------------------------------------------
;; 15. my-map (Lecture 26)
;; ----------------------------------------------------------------------------
(define (my-map-helper fn all)
    (if (any-null? all)
        '()
        (cons
            (apply fn (unary-map car all))
            (my-map-helper fn (unary-map cdr all))
        )
    )
)

(define (my-map fn first . others)
    (my-map-helper fn
        (cons first others)
    )
)


;; ----------------------------------------------------------------------------
;; 16. power-set (Lecture 25)
;; ----------------------------------------------------------------------------
(define (power-set set)
    (if (null? set)
        '(())
        (let ((without-car (power-set (cdr set))))
            (append
                without-car
                (map
                    (lambda (subset) (cons (car set) subset))
                    without-car
                )
            )
        )
    )
)


;; ----------------------------------------------------------------------------
;; 17. permute (Lecture 25)
;; ----------------------------------------------------------------------------
(define (permute seq)
    (if (null? seq)
        '(())
        (apply append
            (map
                (lambda (x)
                    (map
                        (lambda (permutation)
                            (cons x permutation)
                        )
                        (permute (without x seq))
                    )
                )
                seq
            )
        )
    )
)