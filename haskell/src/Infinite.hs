-- | TP 5, section 4: computing with infinite structures.
--
-- Haskell evaluates lazily: an infinite list is only built as far as someone reads it,
-- so these definitions are safe as long as they are consumed with take, takeWhile, etc.
module Infinite
  ( listaSuc
  , firstMultiplesOfSeven
  , rep
  , multiplesOfFive
  , powersOfTwo
  , alternating
  , stars
  , potencias
  ) where

-- | 4.1 The infinite list of the numbers that follow n: listaSuc 3 = [4,5,6,...].
listaSuc :: Integer -> [Integer]
listaSuc n = (n + 1) : listaSuc (n + 1)

-- | 4.2 The first 10 multiples of 7, with listaSuc and filter.
firstMultiplesOfSeven :: [Integer]
firstMultiplesOfSeven = take 10 (filter (\x -> x `mod` 7 == 0) (listaSuc 0))

-- | 4.3 rep f x = [x, f x, f (f x), ...]
rep :: (a -> a) -> a -> [a]
rep f x = x : rep f (f x)

-- | 4.4.a Multiples of 5: [0, 5, 10, ...].
multiplesOfFive :: [Integer]
multiplesOfFive = rep (+ 5) 0

-- | 4.4.b Powers of 2: [1, 2, 4, 8, ...].
powersOfTwo :: [Integer]
powersOfTwo = rep (* 2) 1

-- | 4.4.c [True, False, True, False, ...].
alternating :: [Bool]
alternating = rep not True

-- | 4.4.d ["*", "**", "***", ...].
stars :: [String]
stars = rep ('*' :) "*"

-- | 4.5 [n^m, n^(m+1), n^(m+2), ...]
potencias :: Integer -> Integer -> [Integer]
potencias n m = rep (* n) (n ^ m)
