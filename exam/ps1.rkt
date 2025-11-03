#lang racket

;(a) Find the most frequent symbol in a list (return the first one when ambiguous):
;(most-frequent '(h e l l o w o r l d)) ; ==> 'l

(define (most-frequent lst)
    (define (helper lst ch cnt)
        (cond
            [(empty? lst) cnt]
            [else
                (cond
                    [(eq? ch (car lst)) (helper (cdr lst) ch (+ 1 cnt))]
                    [else
                        (helper (cdr lst) ch cnt)
                    ]
                )
            ]
        )
    )

    (define (ans lst ansch cnt)
        (cond
            [(empty? lst) ansch]
            [else
                (cond
                    [(< cnt (helper (cdr lst) (car lst) 1)) ( ans (cdr lst) (car lst) (helper (cdr lst) (car lst) 1))]
                    [else
                        (ans (cdr lst) ansch cnt)
                    ]
                )
            ]
        )
    )

    (ans (cdr lst) (car lst) (helper (cdr lst) (car lst) 1))
)

(most-frequent '(h e l l o w o r l d))


;(b) Annotate each symbol in a list with its occurrence in the list:
;(annotate-occurrence '(h e l l o w o r l d))
; ==> '((h 1) (e 1) (l 1) (l 2) (o 1) (w 1) (o 2) (r 1) (l 3) (d 1))

(define (annotate-occurrence lst)
    (define (count lst ch cnt)
        (cond
            [(empty? lst) cnt]
            [else
                (cond
                    [(eq? (car lst) ch) (count (cdr lst) ch (+ 1 cnt))]
                    [else
                        (count (cdr lst) ch cnt)
                    ]
                )
            ]
        )
    )

    (define (helper lst res)
        (cond
            [(empty? lst) res]
            [else
                (helper (cdr lst) (cons (list (car lst) (count lst (car lst) 0)) res))
            ]
        )
    )

    (helper (reverse lst) empty)
)

(annotate-occurrence '(h e l l o w o r l d))


;2. Implement in Racket a function max-and-sum that computes a maximum and a sum of a list of
;numbers.
;For example, (max-and-sum (list 6 2 4 1)) should compute '(6 13).
;(a) Implement max-and-sum using explicit recursion (i.e. without higher-order functions).


(define (max-and-sum lst)
    (define (sum lst res)
        (cond
            [(empty? lst) res]
            [else
                (sum (cdr lst) (+ res (car lst)))
            ]
        )
    )

    (define (max lst res)
        (cond
            [(empty? lst) res]
            [else
                (cond
                    [(< res (car lst)) (max (rest lst) (car lst))]
                    [else
                        (max (rest lst) res)
                    ]
                )
            ]
        )
    )

    (list (max lst (car lst)) (sum lst 0))
)

(max-and-sum (list 6 2 4 1))


; Даны функции:
; (dinc n)       ; прибавляет 2 к n
; (f n)          ; если n >= 10, возвращает n - 10
;                 иначе рекурсивно вычисляет (* (f (dinc (dinc n))) (f (dinc n)))

; Задание:
; Используя Substitution Model (Модель Подстановки), пошагово показать вычисление
; выражения (f 3)
; - cond можно вычислять сразу
; - вызовы функций f и dinc нужно раскрывать явно
; То есть показать, как подставляются аргументы и выполняются рекурсивные вызовы.
