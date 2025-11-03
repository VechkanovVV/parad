import Distribution.Simple.Utils (xargs)
--Exercise 6.3.
--Implement a function countOnes that counts number of 1 bits in a binary string.
countOnes::[Int] -> Int
countOnes [] = 0
countOnes(x:xs)
    |x == 1 = 1 + countOnes xs
    |otherwise = 0 + countOnes xs



--Exercise 6.4.
--Implement a function trailingZeros that counts number of trailing 0 bits in a
--binary string.

trailingZeros :: [Int] -> Int
trailingZeros [] = 0
trailingZeros xs
    |last xs == 0 = 1 + trailingZeros (init xs)
    |otherwise = 0

-- Определите тип Body для представления состояния данного тела: масса, 
-- 2D-позиция и вектор скорости.  
-- Реализуйте функцию renderBody для отображения данного тела.  
-- Определите несколько тел (например, Земля, Луна или Солнце).



main :: IO()
main = do
    print (countOnes [0, 0, 1, 1, 0, 1, 0])
    print(trailingZeros [0, 0, 1, 0, 0, 0, 0])