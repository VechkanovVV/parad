#lang racket

; Упражнение 3.1.
; Реализуйте функцию len-via-foldl, которая вычисляет длину списка с помощью foldl

(define (len-via-foldl lst) 
    (foldl (lambda(_ acc) (+ 1 acc)) 0 lst)
)

(len-via-foldl (list 1 2 3 4 5 6 7 8 9))


; Упражнение 3.2.
; Реализуйте функцию len-via-map, которая вычисляет длину списка с помощью map

(define (len-via-map lst)
    (define (helper lst res)
        (cond
            [(empty? lst) res]
            [else
                (helper (rest lst) (+ (first lst) res))
            ]
        )
    )

    (helper (map (lambda(x) 1) lst) 0)
)

(len-via-map (list 1 2 3 4 5 6 7 8 9 10 11))

; Упражнение 3.3.
; Реализуйте функцию average, которая вычисляет среднее значение списка чисел

(define (average lst)
    (cond
        [(empty? lst) 0]
        [else
            (/(foldl (lambda(x acc) (+ x acc)) 0 lst) (length lst))
        ]
    )
)

(average (list 1 2 3 4 5 6 7 8 9 10))

; Упражнение 3.4.
; Реализуйте функцию my-remove-duplicates, которая создаёт новый список без повторяющихся значений.
; Для сравнения значений в списке используйте предикат equal?

(define (my-remove-duplicates lst)
    (define (helper lst res)
        (cond 
            [(empty? lst) (reverse res)]
            [else
                (helper (filter (lambda (y) (not (equal? (first lst) y)))
                       (rest lst))
               (cons (first lst) res)) 
            ]
        )
    )

    (helper lst empty)
)

(my-remove-duplicates (list 1 2 3 3 2 1 7 8 9 0 9 8 7))

;Implement map using foldl.

(define (my-map f lst)
  (reverse (foldl (lambda (x acc) (cons (f x) acc)) empty lst))
)

(my-map (lambda (x) (* x x)) (list 1 2 3 4 5))