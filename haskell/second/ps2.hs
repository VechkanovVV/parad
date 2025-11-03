--3. Using explicit recursion, implement function studentsWithB :: [Student] -> [Name] that
-- returns a list of names of students with B grade:
-- studensWithB [Student "Jack" C, Student "Jane" B]


type Name = String
data Grade = A | B | C | D
data Student = Student Name Grade
data Point2D = Point2D Int Int
data Status a
    = Stop
    | Warn [String] a


studentsWithB :: [Student] -> [Name]

studentsWithB [] = []
studentsWithB (Student name B:xs) = name : studentsWithB xs
studentsWithB (Student _ _: xs) = studentsWithB xs

main :: IO()
main = print(studentsWithB [Student "Jack" C, Student "Jane" B, Student "Dan" C, Student "Vlad" B])
