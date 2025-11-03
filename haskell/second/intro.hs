-- Higher-Order Functions (types)

twice :: (Int -> Int) -> Int -> Int
twice f x = f(f  x)

inc :: Int -> Int
inc x = x + 1

twice1 :: (Int -> Int) -> Int -> Int
twice1 f x = f(f x)

addMod7 :: Int -> (Int ->Int)
addMod7 = \x -> \y -> (x + y) `mod` 7

twicez :: (Int -> Int) -> Int -> Int
twicez f x = f(f x)

addMod72 :: Int -> (Int -> Int)
addMod72 x = \y -> (x + y) `mod` 7


sumOf :: (Double -> Double) -> [Double] -> Double
sumOf f [] = 0.0
sumOf f (x:xs) = f x + sumOf f xs


-- Тип: id :: a -> a
sum :: [Double] -> Double
sum = \xs -> (sumOf id) xs

-- Algebraic Datatypes
-- Типы Product — это, по сути, записи с безымянными полями, 
-- или их можно воспринимать как именованные кортежи.
-- | Двумерный вектор.
data Vector = MkVector Double Double

-- 1. Vector — это тип (который мы определяем).
-- 2. MkVector — конструктор значения с двумя аргументами (компонентами) типа Double.



-- Типы перечислений состоят из набора конструкторов без аргументов.
-- | Один из базовых цветов в RGB.
data Color = Red | Green | Blue

-- 1. Color — это тип (который мы определяем).
-- 2. Red, Green, Blue — конструкторы значения (без аргументов).

someColor :: Int -> Color
someColor n = if n > 0 then Red else Blue


-- Типы-суммы состоят из набора произвольных конструкторов.
-- | Результат некоторого вычисления.
data BoolResult
  = Success Bool
  | Failure String

-- 1. BoolResult — это тип (который мы определяем).
-- 2. Success, Failure — конструкторы значения (с одним аргументом).


-- Типы-суммы состоят из набора произвольных конструкторов.
-- | Базовая фигура.
-- data Shape
--   = Circle Radius
--   | Rectangle Width Height

-- 1. Shape — это тип (который мы определяем).
-- 2. Circle, Rectangle — конструкторы значения (разного числа аргументов).

-- renderShape :: Shape -> Picture
-- renderShape (Circle r) = circle r
-- renderShape (Rectangle w h) = rectangle w h





-- Parametric Polymorphism (small example)



main :: IO()
main  = do
    print (twice inc 3)

    -- можно так
    --print (twice1 x a)
    -- where
    --    x a = inc a
    --    a = 3

    print(twice1 (\x -> x * 3) 4)
    --    where a = 4