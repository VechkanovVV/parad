#lang racket

(require minikanren)
(require minikanren/matche)

; выволнение через run 
(run 1 (x) (== x 123))

(run 1 (x y)
(== x 3)
(== y x))

(run 1 (name)
(conde
[(== name "Abe")]
[(== name "Homer")]
[(== name "Bart")]))

(defrel (maleo name)
(conde
[(== name "Abe")]
[(== name "Homer")]
[(== name "Bart")]))
(run* (name) (maleo name))

(defrel (knowso x y)
 (conde
 [(== 'Anne x)
 (conde [(== 'Bob y)]
        [(== 'Charlie y)]
        [(== 'Denise y)])]
[(== 'Bob x)]
[(== 'Denise x) (== 'Bob y)]))

(run* (q) (knowso 'Anne q))

(run* (q) (knowso q 'Anne))

(run* (q) (knowso q 'Bob))

