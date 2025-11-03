type Task = String
type State = [Task]

printTasks :: [Task] -> IO()
printTasks [] = putStrLn "No tasks!"
printTasks tasks = sequence_ (map putStrLn tasks)

tasks = ["KEK", "MEM"]

main :: IO()
main = do
    printTasks tasks