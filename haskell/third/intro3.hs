module Main where


-- можно т и так
-- main :: IO ()
-- main = do
-- putStrLn "What is your name?"
-- input <- getLine
-- case input of
--  "EXIT" -> putStrLn "Goodbye!"
--   name -> do
--    putStrLn ("Hello, " ++ name ++ "!")
--    main


main :: IO()
main = do
    putStrLn "What is your Name?"
    name <- getLine
    handle name
  where
    handle "Stop" = putStrLn "Stopped"
    handle n = do
        putStrLn ("Hello, " ++ n ++ "!")
        main
