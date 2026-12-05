-- | Tests for TP 5. Plain base, no test framework, so they run with runghc alone:
--
-- > runghc -isrc test/Spec.hs
module Main (main) where

import Control.Exception (ErrorCall, evaluate, try)
import Control.Monad (unless)
import Data.IORef (IORef, modifyIORef, newIORef, readIORef)
import System.Exit (exitFailure)

import Arithmetic
import HigherOrder
import Infinite
import Lists

-- | Checks that a value equals the expected one.
check :: (Eq a, Show a) => IORef [String] -> String -> a -> a -> IO ()
check failures name actual expected =
  unless (actual == expected) $
    modifyIORef failures (++ [name ++ ": expected " ++ show expected ++ ", got " ++ show actual])

-- | Checks that evaluating a value fails with 'error'.
checkError :: Show a => IORef [String] -> String -> a -> IO ()
checkError failures name value = do
  result <- try (evaluate (length (show value)))
  case result of
    Left (_ :: ErrorCall) -> pure ()
    Right _ -> modifyIORef failures (++ [name ++ ": expected an error"])

main :: IO ()
main = do
  failures <- newIORef []
  let eq :: (Eq a, Show a) => String -> a -> a -> IO ()
      eq = check failures
      boom :: Show a => String -> a -> IO ()
      boom = checkError failures

  -- 1. Arithmetic
  eq "1.1 multiply" (map (uncurry multiply) [(3, 4), (5, 0), (0, 7), (-2, 3), (2, -3)]) [12, 0, 0, -6, -6]
  eq "1.2 cociente" (map (uncurry cociente) [(17, 5), (4, 5), (20, 4)]) [3, 0, 5]
  eq "1.3 resto" (map (uncurry resto) [(17, 5), (4, 5), (20, 4)]) [2, 4, 0]
  boom "1.2 division by zero" (cociente 3 0)
  -- With a negative divisor the subtractions never end: it must fail instead of hanging
  boom "1.2 negative divisor" (cociente 5 (-3))
  boom "1.2 negative dividend" (cociente (-5) 3)
  boom "1.3 negative divisor" (resto 5 (-3))
  eq "1.4 fact" (map fact [0, 1, 5, 10]) [1, 1, 120, 3628800]
  eq "1.5 sumTo" (map sumTo [0, 1, 10, 100]) [0, 1, 55, 5050]
  eq "1.6 power" (map (uncurry power) [(2, 10), (3, 0), (5, 3)]) [1024, 1, 125]
  eq "1.7 combinatorio" (map (uncurry combinatorio) [(5, 2), (6, 3), (10, 0), (10, 10), (3, 5)]) [10, 20, 1, 1, 0]
  eq "1.7 agrees with the factorial formula"
    [combinatorio n m | n <- [0 .. 12], m <- [0 .. n]]
    [fact n `div` (fact (n - m) * fact m) | n <- [0 .. 12], m <- [0 .. n]]
  eq "1.8 sum of 3i+1" (map sumThreeIPlusOne [1, 2, 3, 10]) [4, 11, 21, 175]
  eq "1.8 sum of 3i-1" (map sumThreeIMinusOne [1, 2, 3, 10]) [2, 7, 15, 155]
  eq "1.9 binario" (map binario [0, 1, 2, 6, 13, 255]) ["0", "1", "10", "110", "1101", "11111111"]
  eq "1.10 greaterThan" (map greaterThan [(5, 3), (3, 5), (4, 4), (-1, -7)]) [True, False, False, True]
  eq "1.11 fibonacci" (map fibonacci [1 .. 10]) [1, 1, 2, 3, 5, 8, 13, 21, 34, 55]
  eq "1.12 isPrime" (filter isPrime [0 .. 30]) [2, 3, 5, 7, 11, 13, 17, 19, 23, 29]

  -- 2.1 Which statements about fi are true: e and g.
  eq "2.1 fi drops the last element" (fi "abcd" 'a') "abc"
  eq "2.1.a false" (fi "abcd" 'a' == "ab") False
  eq "2.1.b false" (fi "abcd" 'e' == "abcde") False
  eq "2.1.d false" (fi "abcd" 'a' == "aba") False
  eq "2.1.e true" (fi "abcde" 'f' == "abc" ++ "d") True
  eq "2.1.g true" (fi "xyzw" 'w' == "xyz") True
  boom "fi fails on the empty list" (fi "" 'a')

  -- 2.2 Which statements about fa are true: b and d.
  eq "2.2 fa" (fa "abcd") "dxxx"
  eq "2.2.a false" (fa "abcd" == "abcx") False
  eq "2.2.b true" (fa "abcx" == "xxxx") True
  eq "2.2.c false" (fa "a" == "ax") False
  eq "2.2.d true" (fa "xxxx" == "xxxx") True
  boom "2.2.e and 2.2.f: fa fails on the empty list" (fa "")
  eq "2.2.g false" (fa "xxxy" == "y") False

  -- 2.3 otro :: [a] -> [[a]] -> [a]
  eq "2.3 otro" (otro "a" ["bc"]) "abc"
  eq "2.3 otro with empty lists" (otro "a" []) ""

  eq "2.4 stringLength" (map stringLength ["", "hola", "paradigmas"]) [0, 4, 10]
  eq "2.5 listLength" (listLength [True, False, True]) 3
  eq "2.6 carn" (map (`carn` "haskell") [1, 3, 7]) "hsl"
  boom "2.6 carn beyond the end" (carn 9 "abc")
  eq "2.7 sumUnderThree" (sumUnderThree [1, 5, 2, 3, -4, 0]) (-1)
  eq "2.8 maxElement" (maxElement [3, 9, 2, 9, -1 :: Int]) 9
  eq "2.9 nthIsEven" (map (`nthIsEven` [3, 4, 7, 10]) [1, 2, 3, 4]) [False, True, False, True]
  eq "2.10 cola" (cola "prolog") "rolog"
  eq "2.11 conCola" (conCola "hol" 'a') "hola"
  eq "2.12 reversa" (reversa [1 .. 5 :: Int]) [5, 4, 3, 2, 1]
  eq "2.13 countA" (countA "banana casada") 6
  eq "2.14 duplicate" (duplicate "abc") "aabbcc"
  eq "2.14 replicateEach" (replicateEach 3 "ab") "aaabbb"
  eq "2.14 replicateEach zero and negative" (replicateEach 0 "ab", replicateEach (-1) "ab") ("", "")
  eq "2.15 rotate left" (rotate 2 [1 .. 5 :: Int]) [3, 4, 5, 1, 2]
  eq "2.15 rotate right with a negative n" (rotate (-1) [1 .. 5 :: Int]) [5, 1, 2, 3, 4]
  eq "2.15 rotate more than the length" (rotate 7 [1 .. 5 :: Int]) [3, 4, 5, 1, 2]
  eq "2.16 prom" (prom [2, 4, 9]) 5.0
  eq "2.17 member" (map (`member` "lambda") "lzq") [True, False, False]
  eq "2.18 concatenate" (concatenate [1, 2] [3, 4 :: Int]) [1, 2, 3, 4]
  eq "2.19 isSegmentOf" (map (`isSegmentOf` "paradigmas") ["dig", "", "pas", "mas"]) [True, True, False, True]
  eq "2.20 example of the guide" (containedInOrder [1, 3, 5] [1, 2, 3, 4, 5, 5 :: Int]) True
  eq "2.20 order matters" (containedInOrder [5, 3] [1, 3, 5 :: Int]) False
  eq "2.21 example of the guide" (fiboc 6) [8, 5, 3, 2, 1, 1]
  eq "2.22 palindromo" (map palindromo ["neuquen", "reconocer", "haskell", ""]) [True, True, False, True]
  eq "2.23 firstWord" (firstWord "programacion funcional") "programacion"
  eq "2.24 dropBlanks" (dropBlanks "   hola") "hola"
  eq "2.24 firstWordTrimmed" (firstWordTrimmed "   calculo lambda") "calculo"
  eq "2.25 countWords" (map countWords ["", "   ", "una", "  dos   palabras  ", "a b c d"]) [0, 0, 1, 2, 4]
  eq "2.26 compress" (compress "aaabccdddd") [(3, 'a'), (1, 'b'), (2, 'c'), (4, 'd')]
  eq "2.27 tuplas" (tuplas 12) [(2, 3, 6), (4, 6, 24), (6, 9, 54), (8, 12, 96), (12, 3, 36)]
  eq "2.27 every triple meets the conditions"
    (all (\(i, j, k) -> even i && j `mod` 3 == 0 && k == i * j && (i + j) `mod` 5 == 0) (tuplas 60)) True
  eq "2.28 pointsAboveIdentity" (length pointsAboveIdentity, take 3 pointsAboveIdentity) (55, [(0, 1), (0, 2), (0, 3)])

  -- 3. Higher order
  eq "3.1 aplicaSeq" (aplicaSeq (* 2) [1, 2, 3 :: Int]) [2, 4, 6]
  eq "3.2 rechazar" (rechazar even [1 .. 10 :: Int]) [1, 3, 5, 7, 9]
  eq "3.3 example of the guide" (parList (+) [3, 4] [2, 2, 1 :: Int]) [5, 6]
  eq "3.4 example of the guide" (divide (< 3) [1 .. 5 :: Int]) ([1, 2], [3, 4, 5])
  eq "3.4 stops at the first failure" (divide even [2, 4, 5, 6 :: Int]) ([2, 4], [5, 6])
  eq "3.5 factFoldl" (map factFoldl [0, 5, 20]) (map fact [0, 5, 20])

  -- 4. Infinite structures
  eq "4.1 listaSuc" (take 5 (listaSuc 3)) [4, 5, 6, 7, 8]
  eq "4.2 first multiples of 7" firstMultiplesOfSeven [7, 14 .. 70]
  eq "4.3 rep" (take 4 (rep (* 3) 1 :: [Int])) [1, 3, 9, 27]
  eq "4.4.a multiples of 5" (take 5 multiplesOfFive) [0, 5, 10, 15, 20]
  eq "4.4.b powers of 2" (take 6 powersOfTwo) [1, 2, 4, 8, 16, 32]
  eq "4.4.c alternating" (take 4 alternating) [True, False, True, False]
  eq "4.4.d stars" (take 3 stars) ["*", "**", "***"]
  eq "4.5 potencias" (take 4 (potencias 2 3)) [8, 16, 32, 64]

  found <- readIORef failures
  if null found
    then putStrLn "All TP 5 tests passed."
    else do
      mapM_ (putStrLn . ("FAIL " ++)) found
      exitFailure
