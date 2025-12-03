module TextProcessing where

import Data.List (sortOn)

-- basic types
type Symbol = Char
type Word' = String
type Sentence = String

-- replacing tabulation with single space
normalizeSpaces :: String -> String
normalizeSpaces =
    unwords . words . map (\c -> if c == '\t' then ' ' else c)

-- split string in words
extractWords :: String -> [Word']
extractWords = words

-- Ukrainian + English vowels
vowels :: [Char]
vowels = "аеєиіїоуєюяАЕЄИІЇОУЄЮЯaeiouAEIOU"

startsWithVowel :: Word' -> Bool
startsWithVowel [] = False -- false for empty strings
startsWithVowel (x:_) = x `elem` vowels -- check first letter being vowel

-- sort by first letter only
sortByFirstLetter :: [Word'] -> [Word']
sortByFirstLetter = sortOn head


processText :: String -> [Word']
processText txt =
    let clean      = normalizeSpaces txt
        ws         = extractWords clean
        vowelWords = filter startsWithVowel ws
    in sortByFirstLetter vowelWords
