import Data.Time.Format.ISO8601 (yearFormat)
-- Найдите наиболее часто встречающийся символ в списке (если несколько символов 
-- встречаются одинаково часто, верните первый из них):
-- >>> mostFrequent "helloworld"

-- ! строка в HASKELL  = [Char]

countChar::String -> String -> Int
countChar ch s
    |null s = 0
    |take 1 s == ch = 1 + countChar ch (drop 1 s)
    |otherwise = countChar ch (drop 1 s)

mostFrequentChar::String -> String -> Int -> String
mostFrequentChar s ch cnt
    |null s = ch
    |countChar (take 1 s) s > cnt = mostFrequentChar (drop 1 s) (take 1 s) (countChar (take 1 s) s)
    |otherwise = mostFrequentChar (drop 1 s) ch cnt


mostFrequent::String -> String
mostFrequent s
    |null s = ""
    |otherwise = mostFrequentChar (drop 1 s) (take 1 s) (countChar (take 1 s) s)

--(b) Annotate each symbol in a list with its occurrence in the list:
-- >>> annotate-occurrence "helloworld"
--[('h',1),('e',1),('l',1),('l',2),('o',1),('w',1),('o',2),('r',1),('l',3),('d',1)]

helperCount::String -> [(Char, Int)] -> [(Char, Int)]
helperCount s acc
    |null s = acc
    |otherwise = helperCount (drop 1 s) ((head s, countChar (take 1 s) s) : acc)

annotateOccurrence::String -> [(Char, Int)]
annotateOccurrence s
    |null s = []
    |otherwise = helperCount (reverse s) []

--Decrement a binary number (represented as a list of digits). Decrementing zero should
--produce zero:
-- >>> decrement [1,0,1,1,0]

decrementHelper::[Int] -> Int -> [Int]
decrementHelper bts m
    |null bts = []
    |1 == m && head bts == 0 = 1 : decrementHelper (drop 1 bts) 1
    |otherwise = (head bts - m) : decrementHelper (drop 1 bts) 0


dropWhile0 :: [Int] -> [Int]
dropWhile0 s
    | null s        = []
    | head s == 0   = dropWhile0 (tail s)
    | otherwise     = s

decrement::[Int] ->[Int]
decrement s
    |null s = []
    |length s == 1 = s
    |otherwise = dropWhile0 (reverse (decrementHelper (reverse s) 1))


--2. Consider the following definitions:
data Day = Day Int  deriving Show
data Month = Month Int deriving Show
data Year = Year Int deriving Show
data Date = Date Day Month Year deriving Show

yearOf :: Date -> Year
yearOf (Date _ _ year) = year

monthOf :: Date -> Month
monthOf (Date _ month _) = month

dayOf :: Date -> Day
dayOf (Date day _ _) = day

isLeapYear :: Year -> Bool
isLeapYear (Year y)
    | y `mod` 400 == 0 = True
    | y `mod` 100 == 0 = False
    | y `mod` 4 == 0 = True
    | otherwise= False


daysInMonth :: Year -> Month -> Int
daysInMonth (Year year) (Month month)
    | month == 2 = if isLeapYear (Year year) then 29 else 28
    | month == 4 || month == 6 || month == 9 || month == 11 = 30
    | otherwise = 31


main::IO()
main = do
    print (mostFrequent "helloworld")
    print (annotateOccurrence "helloworld")
    print (decrement [1,0,0,0,0])
    print (decrement [0])
    print (decrement [1,0,1,1,0])
    print (yearOf (Date (Day 31) (Month 10) (Year 2025)))
    print (monthOf (Date (Day 31) (Month 10) (Year 2025)))
    print (dayOf (Date (Day 31) (Month 10) (Year 2025)))
    print (isLeapYear (Year 2024))
    print (isLeapYear (Year 400))
    print (daysInMonth (Year 2024) (Month 2))
