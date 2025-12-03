module Main where

import TextProcessing

main :: IO ()
main = do
    putStrLn "Reading input.txt..."
    text <- readFile "input.txt"

    let result = processText text

    putStrLn "\nWords starting with vowels (sorted by first letter):"
    mapM_ putStrLn result
