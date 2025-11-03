#lang racket

(define (qtt word n)
  (cond
    [(= n 1) (string-append "one " word)]
    [(<= 2 n 3) (string-append "a couple of " word "s")]
    [else (string-append "many " word "s")]))

(qtt "apple" 2)

; lambda function
(define (twice f x)
  (f (f x)))

(twice (lambda (x) (* x x)) 6)


; чтобы использовать list  нужно использовать aeyrwb. list

(define nums (list 1 2 3 4))
nums

; функции List
(define example
(list "apples" "bananas" "oranges"))

(length example)
(list-ref example 1)
(reverse example)
(append example example)

; first/car  - первый элемент, rest/cdr - остальные части листа!

(define ex2 
    (list 1 2 3))
(first ex2)
(rest ex2)

; также лист можно создать при помоши:
; cons - head + tail
; empty '()

(cons 1 (list 1 8 8))
(cons 1(cons 2 (cons 3 empty)))

; empty? возвращет t если список пустой

(cons? empty)
(cons? (list 1))

;рекурсия

(define (my-sum lst)
    (cond
        [(empty? lst) 0]
        [else (+ (first lst)
                (my-sum (rest lst))
        )]
    )
)

(my-sum (list 1 2 3 4 5 6 7 8 9))

;хвостовая рекурсия
(define (ms lst)
    (define (helper lst curr)
        (cond
            [(empty? lst) curr]
            [else (helper (rest lst) (+ curr (first lst)))]
        )
    )

    (helper lst 0)
)

(ms (list 1 2 3 4 5 6 7 8 9))
