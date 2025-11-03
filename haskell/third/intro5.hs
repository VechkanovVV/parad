-- In fact, we can factor out this pattern into a higher-order function:
for :: (a, a -> Bool, a -> a) -> (a -> b) -> [b]
for (z, predicate, next) body = loop z
    where
        loop current
            | predicate current = body current : loop (next current)
            | otherwise = []