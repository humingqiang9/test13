-- |
-- Module      : ListLength
-- Description : Function to calculate the length of a list using recursion.
-- Copyright   :
-- License     : GPL-3
-- Maintainer  :
-- Stability   : experimental
-- Portability : POSIX
--
-- This module defines a function 'myLength' that calculates the length of a
-- list using recursion, without relying on the built-in 'length' function.

module ListLength where

-- | Calculate the length of a list recursively.
-- The base case is an empty list, which has length 0.
-- For a non-empty list (x:xs), the length is 1 plus the length of the tail xs.
myLength :: [a] -> Int
myLength []     = 0
myLength (x:xs) = 1 + myLength xs
