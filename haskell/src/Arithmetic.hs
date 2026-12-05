-- | TP 5, section 1: arithmetic problems.
--
-- Every function works on natural numbers (n >= 0) unless stated otherwise, and is
-- defined by recursion on its argument, as the guide asks. Negative inputs are
-- rejected with an error instead of looping forever.
module Arithmetic
  ( multiply
  , cociente
  , resto
  , fact
  , sumTo
  , power
  , combinatorio
  , sumThreeIPlusOne
  , sumThreeIMinusOne
  , binario
  , greaterThan
  , fibonacci
  , isPrime
  ) where

natural :: String -> Integer -> Integer
natural name n
  | n < 0 = error (name ++ ": the argument must be a natural number")
  | otherwise = n

-- | 1.1 Product in terms of addition: a * b = a + a * (b - 1).
multiply :: Integer -> Integer -> Integer
multiply _ 0 = 0
multiply a b
  | b < 0 = negate (multiply a (negate b))
  | otherwise = a + multiply a (b - 1)

-- | 1.2 Integer quotient using only additions and subtractions:
-- count how many times the divisor can be subtracted.
-- Both arguments must be natural: with a negative divisor the subtractions would
-- never make the dividend smaller than it, so the recursion would not end.
cociente :: Integer -> Integer -> Integer
cociente _ 0 = error "cociente: division by zero"
cociente a b = go (natural "cociente" a) (natural "cociente" b)
  where
    go x y
      | x < y = 0
      | otherwise = 1 + go (x - y) y

-- | 1.3 Remainder using only subtractions (natural arguments, like 'cociente').
resto :: Integer -> Integer -> Integer
resto _ 0 = error "resto: division by zero"
resto a b = go (natural "resto" a) (natural "resto" b)
  where
    go x y
      | x < y = x
      | otherwise = go (x - y) y

-- | 1.4 Factorial.
fact :: Integer -> Integer
fact 0 = 1
fact n = natural "fact" n * fact (n - 1)

-- | 1.5 Sum of i for i = 1..n.
sumTo :: Integer -> Integer
sumTo 0 = 0
sumTo n = natural "sumTo" n + sumTo (n - 1)

-- | 1.6 Power in terms of the product (1.1): x^0 = 1, x^n = x * x^(n-1).
power :: Integer -> Integer -> Integer
power _ 0 = 1
power x n = multiply x (power x (natural "power" n - 1))

-- | 1.7 m-combinations of n: C(n, m) = n! / ((n - m)! m!).
-- Defined with Pascal's rule, C(n, m) = C(n-1, m-1) + C(n-1, m), so it is recursive
-- and never computes huge factorials.
combinatorio :: Integer -> Integer -> Integer
combinatorio n m
  | m < 0 || m > n = 0
  | m == 0 || m == n = 1
  | otherwise = combinatorio (n - 1) (m - 1) + combinatorio (n - 1) m

-- | 1.8 Sum of (3*i + 1) for i = 1..n. The guide writes it as "sum (3*i)+1"; the +1 is
-- read inside the sum, which is the only reading that needs recursion on the term.
sumThreeIPlusOne :: Integer -> Integer
sumThreeIPlusOne 0 = 0
sumThreeIPlusOne n = (3 * natural "sumThreeIPlusOne" n + 1) + sumThreeIPlusOne (n - 1)

-- | 1.8 Sum of (3*i - 1) for i = 1..n.
sumThreeIMinusOne :: Integer -> Integer
sumThreeIMinusOne 0 = 0
sumThreeIMinusOne n = (3 * natural "sumThreeIMinusOne" n - 1) + sumThreeIMinusOne (n - 1)

-- | 1.9 Binary representation of a natural number, as a string: binario 6 = "110".
binario :: Integer -> String
binario 0 = "0"
binario n = go (natural "binario" n)
  where
    go 0 = ""
    go k = go (k `div` 2) ++ show (k `mod` 2)

-- | 1.10 a > b using only comparisons with zero.
-- Domain: pairs of integers (Z x Z). Range: Bool.
-- The difference is computed once and compared with 0.
greaterThan :: (Integer, Integer) -> Bool
greaterThan (a, b) = a - b > 0

-- | 1.11 n-th term of the Fibonacci series, with fibonacci 1 = fibonacci 2 = 1.
-- Carries the last two terms so it is linear instead of exponential.
fibonacci :: Integer -> Integer
fibonacci n
  | n < 1 = error "fibonacci: the series starts at term 1"
  | otherwise = go n 1 1
  where
    go 1 a _ = a
    go k a b = go (k - 1) b (a + b)

-- | 1.12 p is prime if p > 1 and no d with 2 <= d and d^2 <= p divides it.
isPrime :: Integer -> Bool
isPrime p
  | p < 2 = False
  | otherwise = noDivisorFrom 2
  where
    noDivisorFrom d
      | d * d > p = True
      | p `mod` d == 0 = False
      | otherwise = noDivisorFrom (d + 1)
