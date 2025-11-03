-- Parametric Polymorphism (small example)

-- for any type twice can have type

addMod7 :: Int -> Int -> Int
addMod7 x y = (x + y) `mod` 7

twice :: (t -> t) -> t -> t
twice f x = f (f x)
example :: Int
example = twice g 2
    where
        g x = addMod7 3 x


-- map :: (a -> b) -> [a] -> [b]
-- map f [] = []
-- map f (x:xs) = f x : map f xs


data Result a = Success a | Failure String

-- 1. Result — это конструктор типа (не сам тип!).
-- 2. Result a — это тип (который мы определяем).
-- 3. Result Bool — это тип, являющийся специализацией (инстанцированием) параметрического типа.
-- 4. Success, Failure — конструкторы значения (с одним аргументом).


-- 1. В Haskell все функции автоматически каррированы,
--    то есть функции с несколькими аргументами на самом деле являются
--    функциями одного аргумента, возвращающими функцию с одним меньшим аргументом.

-- 2. Тип-сумма — это обобщение типов перечислений и product-типов,
--    то есть типы-суммы состоят из нескольких конструкторов с произвольным числом аргументов.

-- 3. Параметрический полиморфизм позволяет повторно использовать один и тот же код
--    (логику) для разных типов.


main :: IO ()
main = do
    print example
    print (twice (+1) 2)
    print (twice (1 : ) [2, 3])
    print ((twice twice (+ 1)) 0)
