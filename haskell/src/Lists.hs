-- | TP 5, section 2: problems with lists.
--
-- The list functions are written with explicit recursion and pattern matching (as the
-- guide asks), not with the Prelude function that already does the same.
module Lists
  ( fi
  , fa
  , otro
  , stringLength
  , listLength
  , carn
  , sumUnderThree
  , maxElement
  , nthIsEven
  , cola
  , conCola
  , reversa
  , countA
  , duplicate
  , replicateEach
  , rotate
  , prom
  , member
  , concatenate
  , isSegmentOf
  , containedInOrder
  , fiboc
  , palindromo
  , firstWord
  , dropBlanks
  , firstWordTrimmed
  , countWords
  , compress
  , tuplas
  , pointsAboveIdentity
  ) where

-- | 2.1 The function of the guide, unchanged. It drops the last element and ignores
-- its second argument; it fails on the empty list (no pattern matches []).
fi :: [a] -> b -> [a]
fi [_] _ = []
fi (x : xs) y = x : fi xs y
fi [] _ = error "fi: no equation matches the empty list"

-- | 2.2 The function of the guide, unchanged. It returns the last element followed by
-- one 'x' for every other element; it fails on the empty list.
fa :: String -> String
fa (a : []) = [a]
fa (_ : xs) = fa xs ++ "x"
fa [] = error "fa: no equation matches the empty list"

-- | 2.3 The type the guide asks for. In the last equation, x : a forces a to be a
-- list whose elements have the type of x, so the second argument is a list of lists.
otro :: [a] -> [[a]] -> [a]
otro [] [] = []
otro [] [_] = []
otro (_ : _) [] = []
otro (x : _) [a] = x : a
otro _ _ = error "otro: no equation matches a second list with two or more elements"

-- | 2.4 Length of a string.
stringLength :: String -> Int
stringLength [] = 0
stringLength (_ : cs) = 1 + stringLength cs

-- | 2.5 Length of any list (same definition, polymorphic type).
listLength :: [a] -> Int
listLength [] = 0
listLength (_ : xs) = 1 + listLength xs

-- | 2.6 The n-th character of s (counting from 1), when length s >= n.
carn :: Int -> String -> Char
carn 1 (c : _) = c
carn n (_ : cs)
  | n > 1 = carn (n - 1) cs
carn _ _ = error "carn: the string is shorter than n"

-- | 2.7 Sum of the numbers smaller than 3, using guards.
sumUnderThree :: [Integer] -> Integer
sumUnderThree [] = 0
sumUnderThree (x : xs)
  | x < 3 = x + sumUnderThree xs
  | otherwise = sumUnderThree xs

-- | 2.8 Largest element of a non-empty list.
maxElement :: Ord a => [a] -> a
maxElement [] = error "maxElement: empty list"
maxElement [x] = x
maxElement (x : xs)
  | x >= m = x
  | otherwise = m
  where
    m = maxElement xs

-- | 2.9 Whether the n-th integer of the list (counting from 1) is even.
nthIsEven :: Int -> [Integer] -> Bool
nthIsEven 1 (x : _) = even x
nthIsEven n (_ : xs)
  | n > 1 = nthIsEven (n - 1) xs
nthIsEven _ _ = error "nthIsEven: the list is shorter than n"

-- | 2.10 The last n-1 characters of a string of length n (all but the first).
cola :: String -> String
cola [] = error "cola: empty string"
cola (_ : cs) = cs

-- | 2.11 Appends a character at the end of a string.
conCola :: String -> Char -> String
conCola [] c = [c]
conCola (x : xs) c = x : conCola xs c

-- | 2.12 Reverses a list. Uses an accumulator so it is linear.
reversa :: [a] -> [a]
reversa = go []
  where
    go acc [] = acc
    go acc (x : xs) = go (x : acc) xs

-- | 2.13 Number of 'a' in a string, using guards.
countA :: String -> Int
countA [] = 0
countA (c : cs)
  | c == 'a' = 1 + countA cs
  | otherwise = countA cs

-- | 2.14 Duplicates every element: [1,2] -> [1,1,2,2].
duplicate :: [a] -> [a]
duplicate [] = []
duplicate (x : xs) = x : x : duplicate xs

-- | 2.14 Repeats every element n times: replicateEach 3 "ab" = "aaabbb".
-- With n <= 0 every element appears zero times (with a plain `times 0` base case a
-- negative n would never reach it and the list would be infinite).
replicateEach :: Int -> [a] -> [a]
replicateEach _ [] = []
replicateEach n (x : xs) = times n x ++ replicateEach n xs
  where
    times k y
      | k <= 0 = []
      | otherwise = y : times (k - 1) y

-- | 2.15 Rotates n positions to the left; a negative n rotates to the right.
-- n is reduced modulo the length, so rotating by more than the length also works.
rotate :: Int -> [a] -> [a]
rotate _ [] = []
rotate n xs = back ++ front
  where
    k = n `mod` listLength xs
    (front, back) = splitAt k xs

-- | 2.16 Average of a non-empty list of numbers.
prom :: [Double] -> Double
prom [] = error "prom: empty list"
prom xs = total xs / fromIntegral (listLength xs)
  where
    total [] = 0
    total (y : ys) = y + total ys

-- | 2.17 Whether an element belongs to a list.
member :: Eq a => a -> [a] -> Bool
member _ [] = False
member e (x : xs) = e == x || member e xs

-- | 2.18 Concatenation of two lists.
concatenate :: [a] -> [a] -> [a]
concatenate [] ys = ys
concatenate (x : xs) ys = x : concatenate xs ys

-- | 2.19 Whether the first sequence appears, contiguous, inside the second.
-- (2.20 is the non-contiguous version.)
isSegmentOf :: Eq a => [a] -> [a] -> Bool
isSegmentOf [] _ = True
isSegmentOf _ [] = False
isSegmentOf xs ys@(_ : rest) = startsWith xs ys || isSegmentOf xs rest
  where
    startsWith [] _ = True
    startsWith _ [] = False
    startsWith (a : as) (b : bs) = a == b && startsWith as bs

-- | 2.20 Whether every element of the first list appears in the second in the same
-- order, not necessarily contiguous: containedInOrder [1,3,5] [1,2,3,4,5,5] = True.
containedInOrder :: Eq a => [a] -> [a] -> Bool
containedInOrder [] _ = True
containedInOrder _ [] = False
containedInOrder (x : xs) (y : ys)
  | x == y = containedInOrder xs ys
  | otherwise = containedInOrder (x : xs) ys

-- | 2.21 The Fibonacci series up to the n-th term, newest first:
-- fiboc 6 = [8,5,3,2,1,1].
fiboc :: Int -> [Integer]
fiboc n
  | n < 1 = []
  | n == 1 = [1]
  | otherwise = go (n - 2) [1, 1]
  where
    go 0 acc = acc
    go k acc@(a : b : _) = go (k - 1) (a + b : acc)
    go _ acc = acc

-- | 2.22 Whether a string reads the same backwards.
palindromo :: String -> Bool
palindromo s = s == reversa s

-- | 2.23 First word of a string of words separated only by blanks, with no leading blanks.
firstWord :: String -> String
firstWord [] = []
firstWord (c : cs)
  | c == ' ' = []
  | otherwise = c : firstWord cs

-- | 2.24 helper: removes the leading blanks.
dropBlanks :: String -> String
dropBlanks (' ' : cs) = dropBlanks cs
dropBlanks cs = cs

-- | 2.24 First word when there may be leading blanks.
firstWordTrimmed :: String -> String
firstWordTrimmed = firstWord . dropBlanks

-- | 2.25 Number of words, separated by one or more blanks.
countWords :: String -> Int
countWords s = case dropBlanks s of
  [] -> 0
  rest -> 1 + countWords (dropWord rest)
  where
    dropWord [] = []
    dropWord (c : cs)
      | c == ' ' = c : cs
      | otherwise = dropWord cs

-- | 2.26 Run-length encoding: compress "aaabcc" = [(3,'a'),(1,'b'),(2,'c')].
compress :: Eq a => [a] -> [(Int, a)]
compress [] = []
compress (x : xs) = (1 + listLength same, x) : compress rest
  where
    (same, rest) = span (== x) xs

-- | 2.27 Triples (i, j, i*j) with i a multiple of 2, j a multiple of 3 and i + j a
-- multiple of 5, using a list comprehension. Both generators are infinite in the
-- statement, so the range is bounded by a parameter: i and j go up to the limit.
tuplas :: Integer -> [(Integer, Integer, Integer)]
tuplas limit =
  [(i, j, i * j) | i <- [2, 4 .. limit], j <- [3, 6 .. limit], (i + j) `mod` 5 == 0]

-- | 2.28 Points (x, y) of [0..10] x [0..10] above the identity, that is, with y > x.
pointsAboveIdentity :: [(Integer, Integer)]
pointsAboveIdentity = [(x, y) | x <- [0 .. 10], y <- [0 .. 10], y > x]
