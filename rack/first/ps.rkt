#lang racket

;(a) Найди самый часто встречающийся символ в списке (верни первый, если есть несколько с одинаковой частотой).
;Пример: (most-frequent '(h e l l o w o r l d)) → 'l

(define (most-frequent lst)
    (define (count lst ch res)
        (cond
            [(empty? lst) res]
            [else
                (cond
                    [(equal? (first lst) ch) (count (rest lst) ch (+ res 1))]
                    [else
                        (count (rest lst) ch res)
                    ]
                )
            ]
        )
    )

    (define (helper lst ch res)
        (cond
            [(empty? lst) ch]
            [else
                (cond
                    [(< res (count lst (first lst) 0)) (helper (rest lst) (first lst) (count lst (first lst) 0))]
                    [else 
                        (helper (rest lst) ch res)
                    ]
                )
            ]
        )
    )

    (helper (rest lst) (first lst) (count lst (first lst) 0))
)

(most-frequent '(h e l l o h h h h d))


;(b) Добавь к каждому символу в списке номер его появления в этом списке.
;Пример:
;(annotate-occurrence '(h e l l o w o r l d))
;→ '((h 1) (e 1) (l 1) (l 2) (o 1) (w 1) (o 2) (r 1) (l 3) (d 1))

(define (annotate-occurrence lst)
    (define (count lst ch res)
        (cond
            [(empty? lst) res]
            [else
                (cond
                    [(eq? ch (first lst)) (count (rest lst) ch (+ res 1))]
                    [else
                        (count (rest lst) ch res)
                    ]
                )
            ]
        )
    )

    (define (helper lst ch res)
        (cond
            [(empty? lst) (cons (list ch 1) res)]
            [else
                (helper (rest lst) (first lst) (cons (list ch (count lst ch 1)) res))
            ]
        )
    )

    (helper (rest (reverse lst)) (first (reverse lst)) empty)
)

(annotate-occurrence '(h e l l o w o r l d))


;Например, вызов `(max-and-sum (list 6 2 4 1))` должен вернуть список `'(6 13)`.
;(a) Реализуй функцию `max-and-sum`, используя явную рекурсию (то есть без функций высшего порядка).

(define (max-and-sum lst)
    (define (helper lst mx sm)
        (cond
            [(empty? lst) (list mx sm)]
            [else
                (cond 
                    [(< mx (first lst)) (helper (rest lst) (first lst) (+ sm (first lst)))]
                    [else
                        (helper (rest lst) mx (+ sm (first lst)))
                    ]
                )
            ]
        )
    )

    (helper lst (first lst) 0)
)

(max-and-sum (list 6 2 4 1))


;_____________________________________________________________________________________________________


