{-# OPTIONS_GHC -Wno-unrecognised-pragmas #-}
{-# HLINT ignore "Use map" #-}
{-# HLINT ignore "Use filter #-}
{-# HLINT ignore "Eta reduce" #-}

module GY12 where
import Data.Char
import Data.List

--------------------------------------------------------------------------
--                            Gyakorlás
--------------------------------------------------------------------------
-- Definiáljuk azt a függvényt, ami a múlt órán bemutatott Data.List.group függvényt használva eltávolítja az ismétlődéseket egy listából.
-- Emlékeztető: importáljuk a Data.List-et, használjuk a group-ot, ami az azonos elemeket csoportokra szedi, majd ezekből a csoportokból szedjünk ki egy elemet (érdemes a fejelemet)

-- group működése: group [1,1,2,2,1,1] == [[1,1],[2,2],[1,1]]
-- reduce [1,1,2,2,1,1] ==> [1,2,1]


reduce :: Eq a => [a] -> [a]
reduce = undefined

--group [a] -> [[a]]
-- map head: [[a]] -> [a]
reduce' :: Eq a => [a] -> [a]
reduce' = undefined

-- Definiáljuk azt függvényt, ami a megadott függvényt a listák listájában levő elemekre alkalmazza.
-- használjunk nyugodtan mintaillesztést, és magasabb rendű függvényeket vegyítve

-- mapMap (+1) [[1,2],[3,4],[5,5]] == > [[2,3], [4,5], [6,6]]
mapMap :: (a -> b) -> [[a]] -> [[b]]
mapMap = undefined

mapMap' :: (a -> b) -> [[a]] -> [[b]]
mapMap' = undefined
--------------------------------------------------------------------------
--                        Függvénykompozíció
--------------------------------------------------------------------------
{-
Matekból ismerős lehet az f 'kör' g kifejezés. Ez lényegében annyit jelent, hogy először g-t alkalmazzuk, utána f-et az argumentumokra.

f . g = f(g(x))

Dimat-ból tanulni fogjátok/tanultátok a pontos definíciót, ami bizonyos megkötéseket ad nekünk g és f típusára.
Józan paraszti ésszel végiggondolva nyilván értelmetlen lesz a kompozíció, ha g(x) olyan kimenetet köp ki, ami f számára nem értelmezhető

-}

-- Írjuk újra a reduce-t de most használjuk fel az új tudásunkat.


-- Írjuk újra a mapMap-et, szintén új tudással

null' :: [a] -> Bool
null' = undefined

-- not

-- notNull

notNull :: [a] -> Bool
notNull = undefined

myEven :: Integral a => a -> Bool
myEven = undefined

dropSpaces :: String -> String
dropSpaces = undefined

trim :: String -> String
trim = undefined

-- tuple        list
-- (,)          :[]

-- "Ronald McDonald" -> ["Ronald", "McDonald"]
firstLetters :: String -> String
firstLetters = undefined

-- "Mississippi"
-- "Miiiippssss"
-- ["M", "iiii", "pp", "ssss"]
uniq :: Ord a => [a] -> [a]
uniq = undefined

-- "Mississippi"
-- "Miiiippssss"
-- ["M", "iiii", "pp", "ssss"]
repeated :: Ord a => [a] -> [a]
repeated = undefined
