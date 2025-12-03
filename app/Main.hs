module Main where

import TextProcessing
import System.IO (hPutStrLn, stderr)
import System.Exit (exitFailure)
import Control.Exception (catch, IOException)

main :: IO ()
main = do
    putStrLn "Reading input.txt..."
    -- catch exceptions (file not found)
    text <- catch (readFile "input.txt") handleReadError

    let result = processText text

    putStrLn "\nWords starting with vowels (sorted by first letter):"
    mapM_ putStrLn result

-- file read errors
handleReadError :: IOException -> IO String
handleReadError e = do
    hPutStrLn stderr $ "Error reading input.txt: " ++ show e
    hPutStrLn stderr "Make sure the file exists in the project root."
    exitFailure
