#lang racket
; Последовательность — это упорядоченная коллекция значений, по которой можно итерироваться.
; Racket поддерживает несколько видов последовательностей с разным синтаксисом:
; 
; 1. Строки (strings), например: "abcde"
;    - каждая итерация проходит по отдельному символу строки.
;    - пример:
;      (for ([c "abcde"])
;        (displayln c))
;      ;; Выведет: #\a, #\b, #\c, #\d, #\e
;
; 2. Списки (lists), например: '(1 2 3 4)
;    - итерация проходит по каждому элементу списка.
;    - пример:
;      (for ([x '(1 2 3 4)])
;        (displayln x))
;
; 3. Потоки (streams), например: (in-naturals 1) или (in-range 1 5)
;    - in-naturals n генерирует бесконечный поток натуральных чисел, начиная с n.
;    - in-range start end генерирует поток чисел от start до end-1.
;    - пример:
;      (for ([x (in-range 1 5)])
;        (displayln x))
;      ;; Выведет: 1, 2, 3, 4
;
; 4. Точные неотрицательные числа, например: 4
;    - интерпретируется как (in-range 1 4), т.е. создаёт последовательность от 1 до 4.
;    - пример:
;      (for ([x 4])
;        (displayln x))
;      ;; Выведет: 1, 2, 3, 4
;
; Для всех этих последовательностей синтаксис циклов одинаковый: for, for/list, for/fold и т.д.
; Более подробные примеры и варианты синтаксиса см. в Racket Reference §4.16.1.

(for ([x (in-range 1 5)])
        (displayln x))

; Поток (stream) — это «ленивая» последовательность: элементы создаются по мере запроса!
; Это значит, что элементы не генерируются сразу, а вычисляются только тогда, когда мы их запрашиваем.
; Пример ленивого потока:
; (define naturals (in-naturals 1)) ; бесконечный поток натуральных чисел
; (for ([x (in-naturals 1)]
;       [i (in-range 5)])       ; ограничиваем до 5 элементов
;   (displayln x))
; ;; Выведет: 1, 2, 3, 4, 5
; Без ограничения поток мог бы быть бесконечным, но элементы генерируются только когда for их берёт.

(define students
    (list
        (cons "Anna" 4.3)
        (cons "Boris" 3.6)
        (cons "Charles" 4.1)
        (cons "Daria" 2.9)))

(define (students-with-4+-stream students)
    (cond
        [(empty? students) empty-stream]
        [(> (cdr (first students)) 4.0)
            (stream-cons
                (car (first students))
                    (students-with-4+-stream (rest students)))]
        [else (students-with-4+-stream (rest students))]))

(students-with-4+-stream students)

(for ([name (students-with-4+-stream students)])
(displayln name))



; empty-stream — пустой поток, аналог null для ленивых последовательностей
; stream-cons — конструктор потока, создаёт элемент и "хвост" (ленивую часть) потока


(displayln "__________________________________________________________________________________________")

;Exercise 4.2
;Implement a stream in-fib that produces all Fibonacci numbers:
;(for/list ([i 10]
;   [f in-fib])
;    f)

(define (in-fib state)
  (stream-cons
    (car state)
    (in-fib (cons (cdr state)
                  (+ (car state) (cdr state))))))

(for ([i 10]
        [curr (in-fib (cons 1 1))])
  (displayln curr))


; generator — создаёт объект генератора, который можно итерировать
; yield — "выдаёт" значение из генератора без завершения функции, следующая итерация продолжит с этого места



