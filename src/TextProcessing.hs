module TextProcessing where

import Data.List (sortOn)

-- Basic custom types
type Symbol = Char
type Word' = String
type Sentence = String

data Punctuation
    = Dot
    | Comma
    | Exclamation
    | Question
    deriving (Show, Eq)

-- Normalize spaces: replace tabs + multiple spaces with one space
normalizeSpaces :: String -> String
normalizeSpaces =
    unwords . words . map (\c -> if c == '\t' then ' ' else c)

-- Extract words by splitting on whitespace
extractWords :: String -> [Word']
extractWords = words

-- Ukrainian + English vowels
vowels :: [Char]
vowels = "аеєиіїоуєюяАЕЄИІЇОУЄЮЯaeiouAEIOU"

startsWithVowel :: Word' -> Bool
startsWithVowel [] = False
startsWithVowel (x:_) = x `elem` vowels

-- Sort by first letter only
sortByFirstLetter :: [Word'] -> [Word']
sortByFirstLetter = sortOn head

-- Full pipeline
processText :: String -> [Word']
processText txt =
    let clean      = normalizeSpaces txt
        ws         = extractWords clean
        vowelWords = filter startsWithVowel ws
    in sortByFirstLetter vowelWords
