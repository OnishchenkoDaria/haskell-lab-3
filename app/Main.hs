module Main where

import TextProcessing
import System.Directory (listDirectory, doesDirectoryExist)
import System.FilePath ((</>), takeExtension)
import System.IO (hPutStrLn, stderr)
import System.Exit (exitFailure)
import Control.Exception (catch, IOException)

main :: IO ()
main = do
    let dir = "test"

    dirExists <- doesDirectoryExist dir
    if not dirExists
        then do
            hPutStrLn stderr $ "Directory does not exist: " ++ dir
            exitFailure
        else return ()

    -- list all entries
    files <- listDirectory dir

    -- keep only .txt files
    let txtFiles = filter (\f -> takeExtension f == ".txt") files

    if null txtFiles
        then do
            hPutStrLn stderr "No .txt files found in /test directory."
            exitFailure
        else return ()

    -- process each file with index
    mapM_ (uncurry processOne) (zip [1..] txtFiles)


processOne :: Int -> FilePath -> IO ()
processOne n file = do
    let path = "test" </> file
    putStrLn $ "\n--- Iteration " ++ show n ++ ": processing " ++ file ++ " ---"

    text <- catch (readFile path) (handleReadError file)

    let result = processText text

    putStrLn "Words starting with vowels (sorted by first letter):"
    mapM_ putStrLn result

-- file read errors
handleReadError :: FilePath -> IOException -> IO String
handleReadError file e = do
    hPutStrLn stderr $ "Error reading " ++ file ++ ": " ++ show e
    hPutStrLn stderr "Skipping this file."
    return ""  -- continue