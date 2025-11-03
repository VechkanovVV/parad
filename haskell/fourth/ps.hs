hasAtLeast :: Int -> [a] -> Bool
hasAtLeast n _
  | n <= 0 = True
hasAtLeast _ [] = False
hasAtLeast n (_:xs) = hasAtLeast (n - 1) xs