-- (a) Реализуйте полиморфную функцию высшего порядка
-- lookupName :: (Name -> Bool) -> [(Name, a)] -> Status a
--
-- Эта функция должна искать значение типа `a`, связанное с тем именем (`Name`),
-- которое удовлетворяет переданному предикату.
--
-- Если предикату удовлетворяет более одного имени, то берётся первое совпадение,
-- а для всех остальных совпавших имён в список предупреждений добавляются сообщения
-- вида: "ignoring entry: <имя>".
--
-- Пример:
-- ages :: [(Name, Int)]
-- ages = [("John", 21), ("Jack", 23), ("Jane", 22), ("Jenny", 21)]
--
-- >>> lookupName (== "Jack") ages
-- Warn [] 23
--
-- >>> lookupName (\name -> length name == 4) ages
-- Warn ["ignoring entry: Jack","ignoring entry: Jane"] 21
--
-- >>> lookupName (\name -> length name == 5) ages
-- Warn [] 21
--
-- >>> lookupName (\name -> length name > 5) ages
-- Stop



type Name = String
data Grade = A | B | C | D
data Student = Student Name Grade
data Point2D = Point2D Int Int
data Status a
    = Stop
    | Warn [String] a deriving Show

ages :: [(Name, Int)]
ages = [("John", 21), ("Jack", 23), ("Jane", 22), ("Jenny", 21)]

filt :: (Name -> Bool) -> [(Name, p)] -> [Name]
filt _ [] = []
filt func ((name, val):xs)
    |func name = name : filt func xs
    |otherwise = filt func xs


lookupName :: (Name -> Bool) -> [(Name, a)] -> Status a
lookupName _ [] = Stop
lookupName func ((name, val) : xs)  
    |func name = Warn (name : filt func xs) val
    |otherwise = lookupName func xs

main :: IO()
main = do
    print (lookupName (== "Jack") ages)
    print (lookupName (\name -> length name == 4) ages)
    print (lookupName (\name -> length name > 5) ages)