{-# OPTIONS_GHC -Wno-unrecognised-pragmas #-}
{-# HLINT ignore "Use map" #-}
module GY06 where

import Prelude hiding (null, (!!), minimum)
import Data.Char

-- Definiáljuk, azt a fv-t, ami eldönti egy listáról, hogy üres-e

null :: [a] -> Bool
null = undefined

-- Definiáljuk azt a fv-t, ami eldönti egy listáról, hogy az első eleme 1-es-e

startsWithOne :: [Integer] -> Bool
startsWithOne = undefined

-- Definiáljuk azt a fv-t, ami egy lista elemét adja vissza index alapján

(!!) :: [a] -> Integer -> a
(!!) = undefined

-- Definiáljuk azt a fv-t, ami egy String első karakterét nagybetűsre állítja
-- használjuk a Data.Char modul toUpper függvényét

toUpperFirst :: String -> String
toUpperFirst = undefined

-- Definiáljuk azt a fv-t, ami visszaadja egy lista minimumát
-- naív módon járjunk el, egyszerű minimumkiválasztásos módon

minimum :: [Integer] -> Integer
minimum = undefined

f :: [a] -> [a]
f = undefined

g :: [a] -> [a] -> Integer
g = undefined

compressLetters :: String -> String
compressLetters = undefined
