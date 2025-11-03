type Task = String
type State = [Task]


printTasks :: [Task] -> IO ()

printTasks [] = putStrLn "No tasks."
printTasks [task] = putStrLn task
printTasks (task : tasks) = do
    putStrLn task
    printTasks tasks
