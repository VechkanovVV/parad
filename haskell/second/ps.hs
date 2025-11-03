type Name = String
data Grade = A | B | C | Data
data Student = Student Name Grade
data Point2D = Point2D Int Int deriving Show

data Status a 
    = Stop
    | Warn [String] a


-- dup f x = f x x  => x::a => f x:: x ->b => f x x :: x -> x -> b

dup :: (a -> a -> b) -> a -> b
dup f x = f x x


-- dip f x = f x (f x x)
-- x :: a
-- чтобы f x было валидным - f :: a -> r
-- чтобы f x x было валидным - f :: a -> a -> b && (f x x) :: b
-- b == a - f x (f x x) :: (a -> a -> a)

dip :: (a -> a -> a) -> a -> a
dip f x = f x (f x x)

-- twice f x = f (f x)
-- x :: a
-- f x :: a -> r
-- f (f x) -> = a -> a -> a
-- tiwice :: (a -> a) -> a -> a

twice :: (a -> a) -> a -> a
twice f x = f (f x)

-- data Point2D = Point2D Int Int 
-- (a) dup Point2D

-- (1) Point2D :: Int -> Int -> Point2D
-- (2) dup :: (a -> a -> b) -> a -> b
-- (3) => Point2D::Int -> Int -> Point2D == (a -> a -> b) --> a =Int, b = Point2D
-- (4) => хвост Int -> Point2D
-- (5) => dup Point2D :: Int -> Point2D


-- dup :: (a -> a -> b) -> a -> b
-- (b) dup (dup (+)) 3

-- (1) 3 :: Int --> a::Int
-- (2) (+) :: Int -> Int -> Int => b :: Int
-- (3)  result :: Int


-- (c) twice dip
-- dip :: (a -> a -> a) -> a -> a
-- twice :: (t -> t) -> t -> t


-- (1) t -> t == (a -> a -> a) -> a -> a
-- => t == a -> a -> a && t == a -> a - невозможно!


-- (d) dip dip
-- dip :: (a -> a -> a) -> a -> a
-- (1) dip :: (a -> a -> a) -> a -> a, так как dip dip => dip :: a -> a - > a - что неврно => невозможно



main :: IO()

main =  do
    print (dup Point2D 4)