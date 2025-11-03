#lang racket

(define (most-frequent lst)
    (car (foldl 
        (lambda (x acc)
            (cond
                [(< (cdr acc) (foldl (lambda (y acc) (
                                                cond
                                                    [(eq? y x) (+ 1 acc)]
                                                    [else acc]
                                                
                                            )
                                        )
                                0
                                lst
                                )
                
                ) (cons 
                    x
                   (foldl (lambda (y acc) (
                                                cond
                                                    [(eq? y x) (+ 1 acc)]
                                                    [else acc]
                                                
                                            )
                                        )
                                0
                                lst
                                ) 
                
                )]
                [else acc]
            )
        )  
        (cons 
            (car lst)
            (foldl (lambda (y acc) (
                cond
                    [(eq? y (car lst)) (+ 1 acc)]
                    [else acc]
                
            ))
            0
            lst
            )
        )
        lst
    )
    )
)
(most-frequent '(h e l l o w o r l d)) 


(define employees
'(("John" "Malkovich" #:male . 79)
("Ivan" "Petrov" #:male . 18)
("Anna" "Petrova" #:female . 62)
("Ivan" "Ivanov" #:male . 43)
("Anna" "Karenina" #:female . 20)))


; Задание:
; Реализовать предикат (of-pensionable-age? employee),
; который возвращает #t, если сотрудник пенсионного возраста:
; - для женщин: возраст ≥ 60
; - для мужчин: возраст ≥ 65
;
; Примеры:
; (of-pensionable-age? '("John" "Malkovich" #:male . 79))  ; → #t
; (of-pensionable-age? '("Anna" "Petrova" #:female . 62))  ; → #t


(define (of-pensionable-age? lst)
    (cond
        [(and 
            (equal? (list-ref (car lst) 2) #:male) 
            (>= (cdr lst) 65)
        ) #t] 
        [
        (and 
            (equal? (list-ref (car lst) 2) #:female) 
            (>= (cdr lst) 60)
        ) #t
        ]  
        [else #f]
    )
)

(of-pensionable-age? '("John" "Malkovich" #:male . 79)) 
(of-pensionable-age? '("Anna" "Petrova" #:female . 62)) 
