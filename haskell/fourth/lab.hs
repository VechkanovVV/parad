-- Exercise 9.1.
-- Fix the following definition, so that it becomes lazy, at least in the second argument:
-- implies :: Bool -> Bool -> Bool
-- implies True True = True
-- implies False True = True
-- implies True False = False
-- implies False False = True
-- Test new definition by computing the following expression:

--implies (10 `mod` 6 == 0) (10 `mod` 0 == 0) -- ⇒ True
implies :: Bool -> Bool -> Bool
implies True False = False
implies _ _        = True


-- Упражнение 9.2.
-- Реализуйте функцию `imply`, которая принимает список булевых значений:
-- imply :: [Bool] -> Bool -> Bool
--
-- Проверьте новую реализацию, вычислив следующие выражения:
-- imply (map (`divides` 100) [20, 4]) (3 `divides` 100) -- ⇒ False
-- imply (map (`divides` 100) [3, undefined]) undefined -- ⇒ True
--
-- Каковы должны быть значения следующих выражений? Почему?
-- imply [a] b -- ⇒ ???
-- imply [] b  -- ⇒ ???
--
-- Имеет ли смысл определять функцию типа `imply :: [Bool] -> Bool`? Почему?


imply :: [Bool] -> Bool -> Bool
imply arr val = foldr (\x  acc -> x `implies` acc) val arr

-- Упражнение 9.3.
-- Реализуйте функцию `cond`, которая принимает список пар "условие-значение":
-- cond :: [(Bool, a)] -> a -> a
--
-- Проверьте новую реализацию, вычислив следующее выражение:
-- let n = 12 in cond
--   [ (n == 0, "нет яблок")
--   , (n == 1, "одно яблоко")
--   , (n < 0, error "некорректный ввод")]
--   "много яблок"
-- -- ⇒ "много яблок"
--
-- Каково должно быть значение следующего выражения и почему?
-- cond [] "привет" -- ⇒ ???

cond :: [(Bool, a)] -> a -> a
cond xs def = foldr (\(b, val) acc -> if b then val else acc) def xs

-- Упражнение 9.4.
-- Определите функцию `chunksOf`, которая разбивает список на части (чанки) заданного размера.
-- Примеры:
-- chunksOf 3 [1..10]       -- ⇒ [[1,2,3],[4,5,6],[7,8,9],[10]]
-- chunksOf 3 "Hello, world!" -- ⇒ ["Hel", "lo,", " wo", "rld", "!"]


chunksOf :: Int -> [a] -> [[a]]
chunksOf _ [] = []
chunksOf n arr = take n arr : chunksOf n (drop n arr)

-- Упражнение 9.6.
-- Реализуйте функцию `every2nd`, которая оставляет каждый второй элемент списка:
-- Примеры:
-- every2nd [1..10]           -- ⇒ [2,4,6,8,10]
-- every2nd "Hello, world!"   -- ⇒ "el,wrd"
-- every2nd [undefined, 2]    -- ⇒ [2]
-- take 3 (every2nd [1..])    -- ⇒ [2,4,6]


every2nd :: [a] -> [a]
every2nd [] = []
every2nd (_: y : xs) = y : every2nd xs


-- Упражнение 9.7.
-- Реализуйте функцию `everyNth`, которая оставляет каждый N-й элемент списка:
-- Примеры:
-- everyNth 2 [1..10]          -- ⇒ [2,4,6,8,10]
-- everyNth 3 "Hello, world!"  -- ⇒ "l,od"

everyNth :: Int -> [a] -> [a]
everyNth n arr = helper n 1 arr
helper :: Int -> Int -> [a] -> [a]
helper _ _ [] = []
helper n pos (x : xs)
    |n == pos = x : helper n 1 xs
    |otherwise = helper n (pos + 1) xs



-- Реализуйте функцию `interleave`, которая объединяет два списка, чередуя элементы из каждого списка.
-- Если один из списков пуст, оставьте все элементы из другого списка.
-- Примеры:
-- interleave [1,2,3] [9,8,7,6]  -- ⇒ [1,9,2,8,3,7,6]
-- interleave "123" "abcde"      -- ⇒ "1a2b3cde"

interleave:: [a] ->[a] -> [a]

interleave  a b = hl a b True

hl :: [a] -> [a] -> Bool -> [a]
hl [][] _ = []
hl [] k _ = k
hl k [] _ = k
hl (a : as) b True  =  a : hl as b False
hl a (b : bs) False  =  b: hl a bs True

main :: IO ()
main = do
    -- print( implies (10 `mod` 6 == 0) (10 `mod` 0 == 0))

    -- let n = 1
    -- print $ cond
    --    [ (n == 0, "no apples")
    --    , (n == 1, "one apple")
    --    , (n < 0, error "invalid input")
    --    ]
    --    "many apples"

    --print (chunksOf 3 [1..10])
    --print (every2nd [1..10])
    --print (everyNth 3 "Hello, world!")
    print(interleave [1,2,3] [9,8,7,6])
    print(interleave "123" "abcde")
