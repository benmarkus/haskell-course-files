{-# OPTIONS_GHC -Wno-unrecognised-pragmas #-}
{-# HLINT ignore "Eta reduce" #-}
module GY08 where

import Prelude hiding (fst, snd, all, replicate, zip)
import FGyak1 (splitQuadruple)
import Data.Map.Lazy (split)

---------------------------------------
-- Listakifejezések (List comprehension)
---------------------------------------
{-
Pythonból már ismerős lehet a fogalom, a Haskell picit más szintaxissal operálva, de ismeri a listakifejezéseket.
Python: [i*i for i in range(1, 11) if i % 2 == 0] == [4, 16, 36, 64, 100]
Haskell: [i*i | i <- [1..10], even i]
          ^         ^           ^
          |         |           szűrőfeltétel
          |         generátor
          |
          Kimenezi kifejezés


-}

{-
Definiáljuk listakifejezéssel az adott szám osztóinak listáját visszaadó fv-t
-}
divisors :: Integer -> [Integer]
divisors = undefined

{-
Definiáljuk listakifejezéssel az n darab 2 hatványt visszaadó fv-t
powersOf2 0 == [1]
-}
powersOf2 :: Int -> [Integer]
powersOf2 = undefined
{-
 Attempting to reconstruct a stack trace...

   Frame        Code address
 * 0xd9ef1bf4c0 0x7ff6888e88dd C:\ghcup\ghc\9.4.8\bin\ghc-9.4.8.exe+0x1f88dd
 * 0xd9ef1bf540 0x7ff6888b84db C:\ghcup\ghc\9.4.8\bin\ghc-9.4.8.exe+0x1c84db
 * 0xd9ef1bf5c0 0x7ff6888b769f C:\ghcup\ghc\9.4.8\bin\ghc-9.4.8.exe+0x1c769f
 * 0xd9ef1bf640 0x7ff688885365 C:\ghcup\ghc\9.4.8\bin\ghc-9.4.8.exe+0x195365
 * 0xd9ef1bf8e0 0x7ff6888843f8 C:\ghcup\ghc\9.4.8\bin\ghc-9.4.8.exe+0x1943f8
 * 0xd9ef1bf9c0 0x7ff68885ae5b C:\ghcup\ghc\9.4.8\bin\ghc-9.4.8.exe+0x16ae5b
 * 0xd9ef1bfa50 0x7ff68885a45c C:\ghcup\ghc\9.4.8\bin\ghc-9.4.8.exe+0x16a45c
 * 0xd9ef1bfaa0 0x7ff688859910 C:\ghcup\ghc\9.4.8\bin\ghc-9.4.8.exe+0x169910
 * 0xd9ef1bfb60 0x7ff6888584ab C:\ghcup\ghc\9.4.8\bin\ghc-9.4.8.exe+0x1684ab
 * 0xd9ef1bfca0 0x7ff688854f28 C:\ghcup\ghc\9.4.8\bin\ghc-9.4.8.exe+0x164f28
 * 0xd9ef1bfd60 0x7ff6886f13ea C:\ghcup\ghc\9.4.8\bin\ghc-9.4.8.exe+0x13ea
 * 0xd9ef1bfd90 0x7ff6886f1446 C:\ghcup\ghc\9.4.8\bin\ghc-9.4.8.exe+0x1446
 * 0xd9ef1bfdc0 0x7ffe739ae8d7 C:\WINDOWS\System32\KERNEL32.DLL+0x2e8d7
 * 0xd9ef1bfe10 0x7ffe74dcc53c C:\WINDOWS\SYSTEM32\ntdll.dll+0x8c53c
-}

{-
Adjunk vissza egy n hosszú, True False értékeket felváltva felvevő listát
-}
oddEven :: Int -> [Bool]
oddEven = undefined

{-
Adjunk vissza egy n hosszú csak x elemet tartalmazó listát
-}
replicate :: Int -> a -> [a]
replicate = undefined

{-
Adjuk vissza az n-nél kisebb vagy egyenlő prímeket
-}

isPrime :: Integer -> Bool
isPrime = undefined

primesToN :: Integer -> [Integer]
primesToN = undefined

patternMatched = [x | (x, 1) <- [('c',2),('d',1),('e',1)]]
guarded        = [x | (x, y) <- [('c',2),('d',1),('e',1)], y == 1]

doubleGen = [(a,b) | a <- "abc", b <- [1,2]]
tripleGen = [(a,b,c) | a <- "abc", b <- [1,2], c <- [False, True]]



-- opcionális házi

{-
Szimmetrikus differencia.
x különbség y  U  y különbség x
-}
simDiff :: Eq a => [a] -> [a] -> [a]
simDiff = undefined

---------------------------------------
-- Rendezett pár (rendezett n-es)
---------------------------------------
example :: (Int, Bool, String, Float, Integer)
example = (1, True, "string", 4.0, 1)
{-
Definiáljuk azt a függvényt, ami két koordinátát vár, és visszaadja a koordináták által meghatározott szakasz felezőpontját.
-}

{- halfPoint :: Double -> Double -> Double -> Double -> Double -> Double
halfPoint = undefined
 -}
-- hoppá, két értéket akarunk visszaadni, viszont sehogy sem tudjuk úgy csavarni a szignatúrát, hogy ez lehetséges legyen.
-- Van megoldás!
-- használjunk rendezett párt [tuple]
-- ez egy heterogén adatszerkezet, amelynek két eleme van, általánosan így írható le:
-- (a, b)
-- ahol a és b valamely tetszőleges típus (a lehet == b)

halfPoint :: (Double, Double) -> (Double, Double) -> (Double, Double)
halfPoint = undefined

bitSimilarToBoolean :: (Integer, Bool) -> Bool
bitSimilarToBoolean = undefined

fstForInteger :: (Integer, Integer) -> Integer
fstForInteger (a, b) = a

sndForInteger :: (Integer, Integer) -> Integer
sndForInteger (a, b) = b

fst :: (a, b) -> a
fst = undefined

snd :: (a, b) -> b
snd = undefined

incBoth :: (Integer, Integer) -> (Integer, Integer)
incBoth (x, y) = (x + 1, y + 1)

incBoth' :: (Integer, Integer) -> (Integer, Integer)
incBoth' tuple = (fst tuple + 1, snd tuple + 1)

---------------------------------------
-- Rövid gondolat a típusváltozókról
---------------------------------------

id' :: a -> a
id' x = x

{-
[1..10]
[10,9..1]

[(1,10), (2,9), (3,8).....]
-}

zip :: [a] -> [b] -> [(a, b)]
zip = undefined

indexString :: [Char] -> [(Integer, Char)]
indexString = undefined

-- érdekesség: Éta-redukció
