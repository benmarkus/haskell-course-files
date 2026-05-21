module GY04 where
import Prelude hiding (abs, signum)

-- Definiáljuk azt a fv.-t ami egy szám abszolút értékét adja vissza
abs :: Integer -> Integer
abs = undefined

-- előző órai def
divides :: Integer -> Integer -> Bool
divides x y = y `mod` x == 0

-- Használjuk az abs és divides fv.-ket arra, hogy definiáljuk azt a fv.-t ami igazat ad vissza, ha az első szám valódi osztója a másodiknak (előző órán csak a pozitívakat adtuk vissza)
trueIsRealDivisorOf :: Integer -> Integer -> Bool
trueIsRealDivisorOf = undefined

-- Definiáljuk azt a fv.-t ami az előjelét adja vissza egy számnak (matekból ismerős szignum)
signum :: Integer -> Integer
signum = undefined


-- REKURZÍVAN adjuk össze a két szám közötti számokat (beleértve a két számot magát is)
sumBetween :: Integer -> Integer -> Integer
sumBetween = undefined

-- gömb térfogat Double
volumeOfASphere :: Double -> Double
volumeOfASphere = undefined

numOfSolutions :: Integer -> Integer -> Integer -> Integer
numOfSolutions = undefined

-- REKURZÍV
--https://en.wikipedia.org/wiki/Leibniz_formula_for_%CF%80
-- Double
leibniz = undefined

nthLeibniz = undefined
