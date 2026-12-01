-- | TP 5, section 3: higher-order functions.
module HigherOrder
  ( aplicaSeq
  , rechazar
  , parList
  , divide
  , factFoldl
  ) where

-- | 3.1 Applies a function to every element of a sequence (map).
aplicaSeq :: (a -> b) -> [a] -> [b]
aplicaSeq _ [] = []
aplicaSeq f (x : xs) = f x : aplicaSeq f xs

-- | 3.2 The elements for which the predicate does NOT hold (the opposite of filter).
rechazar :: (a -> Bool) -> [a] -> [a]
rechazar _ [] = []
rechazar p (x : xs)
  | p x = rechazar p xs
  | otherwise = x : rechazar p xs

-- | 3.3 Applies a two-argument function position by position; stops at the shorter
-- list: parList (+) [3,4] [2,2,1] = [5,6].
parList :: (a -> b -> c) -> [a] -> [b] -> [c]
parList f (x : xs) (y : ys) = f x y : parList f xs ys
parList _ _ _ = []

-- | 3.4 Splits a list into the longest prefix that satisfies the condition and the
-- rest: divide (<3) [1..5] = ([1,2],[3,4,5]).
divide :: (a -> Bool) -> [a] -> ([a], [a])
divide _ [] = ([], [])
divide f (x : xs)
  | f x = let (ys, zs) = divide f xs in (x : ys, zs)
  | otherwise = ([], x : xs)

-- | 3.5 Factorial with a left fold: ((1 * 1) * 2) * ... * n.
factFoldl :: Integer -> Integer
factFoldl n
  | n < 0 = error "factFoldl: the argument must be a natural number"
  | otherwise = foldl (*) 1 [1 .. n]
