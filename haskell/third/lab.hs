import GHC.Base (VecElem(Int16ElemRep))
import Text.XHtml (body, base)
-- exercise 8.1.
-- Implement a program sumOfTwoInputs that reads two integers from standard input
-- and prints their sum

sumOfTwoInputs :: IO()
sumOfTwoInputs = do
    a1 <- readLn :: IO Int
    a2 <- readLn :: IO Int
    print (a1 + a2)


-- exercise 8.2.
-- Implement a program sumOfManyInputs that reads a number N followed by N
-- integers from standard input and prints their sum.


sumN :: Int -> Int -> IO()
sumN 0 acc = print acc
sumN n acc = do
    i <- readLn :: IO Int
    sumN (n - 1) (acc + i)

sumOfManyInputs :: IO()
sumOfManyInputs = do
    putStrLn "ВВЕДИТЕ КОЛ_ВО ЧИСЛЕ!"
    n <- readLn :: IO Int
    sumN n 0


-- exercise 8.3.
-- Implement a function replicateIO_ :: Int -> IO () -> IO ()
-- that repeats an IO action N times.

replicateIO_ :: Int -> IO () -> IO ()
replicateIO_ n act
  | n <= 0    = return ()
  | otherwise = do
      act
      replicateIO_ (n - 1) act


-- exercise 8.4.
-- Implement a function replicateIO :: Int -> IO a -> IO [a]
-- that repeats an IO action N times, and collects all returned values.
-- Redefine replicateIO_ in terms of replicateIO.

replicateIO :: Int -> IO a -> IO [a]
replicateIO n func
    | n <= 0 = return []
    | otherwise = do 
        x <- func
        xs <- replicateIO (n - 1) func
        return (x : xs)

main :: IO()
main = do
    --sumOfTwoInputs
    --replicateIO_ 8 (putStrLn "Kek")
    k <- replicateIO 8 (readLn :: IO Int)
    print k
    print k