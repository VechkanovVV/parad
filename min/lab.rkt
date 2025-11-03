#lang racket

(require minikanren)
(require minikanren/matche)

(defrel (reverseo xs ys)
  (revo xs '() ys))

(defrel (revo xs acc ys)
  (conde
    [(== '() xs) (== acc ys)]
    [(fresh (a d)
       (== (cons a d) xs)
       (revo d (cons a acc) ys))]))


(run* (rev) (reverseo '(1 2 3) rev))
