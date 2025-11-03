-- Интерактивный цикл в Haskell делается через рекурсию:
-- main = do
--   putStrLn "What is your name?"
--   name <- getLine
--   putStrLn ("Hello, " ++ name ++ "!")
--   main  -- рекурсивный вызов для бесконечного цикла

-- Для выхода из цикла используем условие или pattern matching:
-- main = do
--   input <- getLine
--   case input of
--     "EXIT" -> putStrLn "Goodbye!"
--     name   -> do
--       putStrLn ("Hello, " ++ name ++ "!")
--       main

-- Добавление состояния (например, список задач) через аргумент функции:
-- type State = [String]
-- runWith state = do
--   input <- getLine
--   case input of
--     "EXIT" -> putStrLn "Goodbye!"
--     task   -> runWith (task : state)
-- main = runWith []




module Main where
main :: IO ()
main = do
    putStrLn "What is your name?"
    name <- getLine
    putStrLn ("Hello, " ++ name ++ "!")
    main