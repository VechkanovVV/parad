#lang racket

;Exercise 2.3.
;Реализуй функцию count-ones, которая считает количество битов 1 в бинарной строке.

(define (count1 lst) 
    (cond 
        [(empty? lst) 0]
        [else 
            (+ (first lst) (count1 (rest lst)))
        ]
    )
)

(count1 '(1 0 1 1 0 0 1 1 0))

(define (count2 lst)
    (define (helper lst curr)
        (cond
            [(empty? lst) curr]
            [else
                (helper (rest lst) (+ curr (first lst)))]
        )
    )

    (helper lst 0)
)

(count2 '(1 0 1 1 0 0 1 1 0))

;____________________________________________________________________________

;Реализуй функцию trailing-zeros, которая считает количество нулевых битов в конце бинарной строки.

(define (count3 lst)
    (cond 
        [(empty? lst) 0]
        [else
            (cond 
                [(= (first lst) 1) 0]
                [else
                    (+ 1 (count3 (rest lst)))
                ]
            )
        ]
    )
)

(count3 (reverse (list 1 0 0 1 0 1 0 0 0 0)))

(define (count4 lst)
    (define (helper lst curr)
        (cond
            [(empty? lst) curr]
            [else
                (cond
                    [(= (first lst) 1) curr]
                    [else 
                        (helper (rest lst) (+ curr 1))
                    ]
                )
            ]
        )
    )

    (helper (reverse lst) 0)
)

(count4 (list 1 0 0 1 0 1 0 0 0 0))

;____________________________________________________________________________

;Упражнение 2.5.
;Реализуй функцию increment, которая увеличивает число, представленное в бинарном виде, на 1.

(define (inc1 lst)
    (define (helper lst curr ans)
        (cond
            [(empty? lst) 
                (cond
                    [(= curr 1) (cons 1 ans)]
                    [else ans]
                )
            ]
            [else
                (cond
                    [(= (first lst) 1)
                        (cond
                            [(= curr 1)
                                (helper (rest lst) 1 (cons 0 ans))
                            ]   
                            [else 
                                (helper (rest lst) 0 (cons 1 ans))
                            ]                        
                        )
                    ]
                    [else 
                        (cond
                            [(= curr 1)
                                (helper (rest lst) 0 (cons 1 ans))
                            ]   
                            [else 
                                (helper (rest lst) 0 (cons 0 ans))
                            ]
                        ) 
                    ]
                )
            ]
        )
    )

    (helper (reverse lst) 1 empty)
)

(inc1 (list 1 0 0 1))

;____________________________________________________________________________
;Упражнение 2.6.
;Реализуйте функцию `increments`, которая создаёт список из **N последовательных двоичных чисел**, начиная с заданного.

(define (inc2 n lst)
    (define (helper n lst ans)
        (cond 
            [(= 0 n) (reverse ans)]
            [else
                (helper (- n 1) (inc1 lst) (cons (inc1 lst) ans))
            ]
        )
    )
    
    (helper (- n 1) lst lst)
)

(inc2 5 (list 1))

