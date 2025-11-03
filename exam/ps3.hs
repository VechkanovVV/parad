-- (a) Find the most frequent Character in a list (return the first one when ambiguous):
-- >>> most-frequent "helloworld"
--'l'


count :: [Char] -> Char -> Int -> Int

count [] _ cnt = cnt
count (x:xs) ch cnt
    |x == ch = count xs ch (cnt  + 1) 
    |otherwise = count xs ch cnt


findAnswer :: [Char] -> Char -> Int -> Char
findAnswer [] ans _ = ans
findAnswer (x:xs) ans cnt 
    |cnt < count xs x 1 = findAnswer xs x (count xs x 1)
    |otherwise = findAnswer xs ans cnt


mostFrequent :: [Char] -> Char
mostFrequent [] = error "empty list"
mostFrequent (x:xs) = findAnswer xs x (count xs x 1)



data Day = Day Int -- day of a month (from 1 to 29, 30, or 31)
data Month = Month Int -- month of the year (from 1 to 12)
data Year = Year Int -- year
data Date = Date Day Month Year -- a valid date

yearOf :: Date -> Year
yearOf (Date _ _ year) = year

monthOf :: Date -> Month
monthOf (Date _ m _) = m

dayOf :: Date -> Day
dayOf (Date d _ _) = d


main :: IO()

main = do
    print (mostFrequent "helloworld")