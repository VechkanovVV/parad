-- 1. Haskell — статически типизированный, чисто функциональный язык программирования.
-- 2. Он относится к семейству ML-языков (в него также входят OCaml, Standard ML, F#).
-- 3. На Haskell изучают:
--    • безопасность типов (type safety)
--    • алгебраические типы данных (algebraic data types)
--    • полное сопоставление с образцом (exhaustive pattern matching)
--    • параметрический полиморфизм и "теоремы даром" (parametric polymorphism)
--    • ленивые вычисления (lazy evaluation)
--    • чисто функциональную работу с эффектами, например ввод/вывод (purely functional effects)
--    • равенственное рассуждение (equational reasoning)
--    • "цельное" (wholemeal) программирование — мышление на уровне данных целиком
--    • обобщённое и проекционное программирование (generic/projective programming)

x = 2 + 2 -- this is a declaration, NOT assignment!, Attempting to (re)define a variable leads to an error:
y = 3 * x - 1
z = length "Hello, world!" + 1
isGreater = (x > y)
fivePrimers = [2, 3 , 5, 7, 11]
myProgram = print 10 >> print 20

-- ________________________________
b = 7.0
someMean = (a + b) / 2
a= 5.0

-- Порядок неважен
-- ________________________________

--можно так
someMean2 = (a1 + b1) / 2
    where
        a1 = 6.0
        b1 = 3.0

-- Можно так тип определять
l :: Int
l = 3 * 2


--Распрастранённые типы
-- Int — это целое число машинного размера.
-- Работает очень эффективно и достаточно велико для большинства задач.

-- Integer — это целое число произвольной длины (длинная арифметика).
-- Тоже достаточно эффективно и часто оптимизируется компилятором.
-- Ограничено только доступной памятью.


-- Double — это обычное число с плавающей точкой (вещественное число).
-- Работает эффективно.
-- В синтаксисе не требует точки при записи литерала.


-- Целочисленные литералы в Haskell могут интерпретироваться (во время компиляции)
-- как любой числовой тип.

-- Определение функции/значения в Haskell:
--almostOne :: Double
--almostOne = sin x * sin x + cos x * cos x
--  where
--    x = log (sqrt 10)
-- Результат: 1.0000000000000002

-- Следующие операции доступны только для чисел с плавающей точкой:
-- (/), sin, cos, sqrt, log и т.д.


-- div и mod — это целочисленное деление и операция взятия остатка соответственно.
-- Обрамление имени функции обратными апострофами (`) превращает её в инфиксную операцию.

-- Попытка сложить значения разных типов приведёт к ошибке типов:

-- Например, это не скомпилируется:
-- 5 + 3.2
-- Haskell выдаст ошибку, потому что 5 :: Int, а

-- n :: Int
-- n = 42
-- 
-- almostPi :: Double
-- almostPi = 3.14
-- 
-- good1 = (fromIntegral n) + almostPi
-- fromIntegral преобразует значение целого типа (Int, Integer) 
-- в любой числовой тип (например, Double), чтобы можно было выполнять операции
-- между числами разных типов.

--good2 = n + (floor almostPi) -- round down
--good3 = n + (ceiling almostPi) -- round up
--good4 = n + (round almostPi) -- round to the closest int

--функция
square :: Double -> Double
square x = x * x

distance :: Double -> Double -> Double
distance x y = abs(x - y)

factorial :: Integer -> Integer
factorial 0 = 1
factorial n = n * factorial (n - 1)




k = 3                 
someMax :: Int
someMax
    | x > k     = x     -- если x > k, возвращаем x
    | otherwise = k     -- иначе возвращаем k
  where
    x = 5               -- локальная константа x


-- Строки (Strings) заключаются в двойные кавычки:
name :: String
name = "Anna Karenina"

-- Символы (Characters) заключаются в одинарные кавычки:
initial :: Char
initial = 'A'

-- В Haskell хорошо поддерживается Unicode

-- Кортежи (Tuples) — это безымянные структуры с фиксированным числом (безымянных) компонентов
-- Каждое поле имеет фиксированный тип (возможно, разные типы):
tuple1 :: (Int, String, Bool)
tuple1 = (123, "Hello", False)

-- При определении функции для кортежа можно использовать сопоставление с образцом (pattern matching),
-- чтобы получить доступ к его компонентам (полям):
len :: (Double, Double, Double) -> Double
len (x, y, z) = sqrt (x^2 + y^2 + z^2)

-- 1. Функция len имеет **один аргумент** — кортеж из трёх элементов.
-- 2. Мы сопоставляем структуру кортежа, извлекая три компонента и связывая их с переменными x, y и z.

-- В Haskell может быть кортеж с нулевым числом компонентов:
emptyTuple :: ()
emptyTuple = ()

-- Обратите внимание:
-- его тип — пустой кортеж типов `()` 
-- и лексически он выглядит так же, как единственное значение `()`.
-- Однако значение пустого кортежа не то же самое, что его тип!


-- Списки (Lists) в Haskell записываются в квадратных скобках,
-- элементы разделяются запятыми:
--list1 :: [Int]
--list1 = [1, 2, 3]

-- Списки либо пустые ([]) либо состоят из cons-ячейки (:):
list0 = []              -- пустой список
list1 = 1 : list0       -- [1]
list2 = 2 : list1       -- [2, 1]
list3 = 3 : list2       -- [3, 2, 1]
list4 = 4 : (3 : (2 : (1 : [])))  -- [4, 3, 2, 1]

-- На самом деле синтаксис с квадратными скобками — это просто синтаксический сахар!


sum :: [Double] -> Double
sum [] = 0
sum (x:xs) = x + sum xs


-- Алиас типа (type alias) — это другое имя для уже существующего типа:

-- | Точка в 2D
type Point = (Double, Double)

-- | Расстояние в километрах
type Kilometers = Double

-- | Расстояние в милях
type Miles = Double

milesToKm :: Miles -> Kilometers
milesToKm miles = 1.609344 * miles


-- Произвольные типы (Product types) по сути представляют собой записи с безымянными полями,
-- или их можно рассматривать как именованные кортежи:

-- | Вектор в 2D
data Vector = MkVector Double Double

-- 1. Vector — это тип, который мы определяем
-- 2. MkVector — конструктор значения с двумя аргументами (компонентами) типа Double

--someVector :: Vector
--someVector = MkVector 3 4

--vectorLen :: Vector -> Double
vectorLen (MkVector x y) = sqrt (x^2 + y^2)

-- Значения и типы живут в разных пространствах имён.
-- Поэтому конструктор значения часто может иметь то же имя, что и тип:

-- | Вектор в 2D
--data Vector = Vector Double Double

someVector :: Vector
someVector = Vector 3 4

vectorLen :: Vector -> Double
--vectorLen (Vector x y) = sqrt (x^2 + y^2)


main = do
    print[x, y, z]
    print isGreater
    print fivePrimers
    myProgram
    print someMean
    print someMean2
    print l
    print (distance 7.0 6.5)
     
