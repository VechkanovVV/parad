#lang racket

; (a) Найти самый часто встречающийся символ в списке (если несколько символов имеют одинаковую частоту, вернуть первый):
; (most-frequent '(h e l l o w o r l d)) ; ==> 'l

(define (most-frequent lst)
  (define (count lst)
    (map 
      (lambda(x) 
          (cons 
            x
            (foldl
              (lambda(y acc) (cond
                  [(eq? x y) (+ 1 acc)]
                  [else acc]
              )) 0 lst
            )
          )
      )
      lst
    )
  )
  (car (
    foldl (
      lambda(y acc) (cond
        [(< (cdr acc) (cdr y)) y]
        [else acc]
      )
    )
    (car (count lst))
    (cdr (count lst))
  ))
)

(most-frequent '(h e l l o w o r l d))

;(e) Decrement a binary number. Decrementing zero should produce zero:
;(decrement '(1 0 1 1 0)) ; ==> '(1 0 1 0 1)
;(decrement '(1 0 0 0 0)) ; ==> '(1 1 1 1)
;(decrement '(0)) ; ==> '(0)

(define (decrement lst)

  (define (helper lst)
    (foldl 
      (lambda(x acc) (cond
        [(equal? (first acc) 0 ) (cons 0 (cons x (rest acc)))]
        [else
         (cond
            [(equal? x 1) (cons 0 (cons 0 (rest acc)))]
            [else
              (cons 1 (cons 1 (rest acc)))
            ]
          )
        ]
      ))
      (list 1)
      lst
    )
  )
  (cond
    [(equal? 1 (length lst)) (list 0)]
    [else
      (cond
        [(equal? (first (rest (helper (reverse lst)))) 0)
          (cond
            [(equal? (first (rest (rest (helper (reverse lst))))) 0) 
                (reverse (rest (rest (rest (helper (reverse lst))))))
            ]
            [else
              (reverse (rest (rest (helper (reverse lst)))))
            ]
          )
        ]
        [else
          (reverse (rest (helper (reverse lst))))
        ]
      )
    ]
  )
)

(decrement '(1 0 1 1 0))
(decrement '(1 0 0 0 0))
(decrement '(0))