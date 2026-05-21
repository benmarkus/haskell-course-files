---------------------- IGNORE THE MAGIC ----------------------
{-# OPTIONS_GHC -Wno-unrecognised-pragmas #-}
{-# HLINT ignore "Use map" #-}
{-# HLINT ignore "Use filter #-}
{-# HLINT ignore "Eta reduce" #-}
module GY11 where
import Data.Char

--------------------------------------------------------------------------
--                            Bemelegítés
--------------------------------------------------------------------------

-- Definiáld az addTwoToWholeList függvényt, ami egy (Num a) megkötésű 'a' lista minden elemét megnöveli kettővel

addTwoToWholeList :: Num a => [a] -> [a]
addTwoToWholeList = undefined

-- Definiáld a toUpperAll függvényt, amely egy szöveg minden karakterét nagybetűsíti.

toUpperAll :: String -> String
toUpperAll = undefined

-- Definiáld a negateAll függvényt, amely egy Bool lista minden elemét negálja.

negateAll :: [Bool] -> [Bool]
negateAll = undefined

--map
myMap :: (a -> b) -> [a] -> [b]
myMap f [] = []
myMap f (x:xs) = f x : myMap f xs

-- Definiáld a keepEven függvényt, ami egy listából kiveszi a páratlan elemeket és megtartja a párosakat.

keepEven :: (Num a, Integral a) => [a] -> [a]
keepEven = undefined

-- Definiáld a keepHigherThanThree függvényt, ami egy (Integral a, Ord a) megkötésű 'a' listából kiveszi a 3-nál kisebb számokat

keepHigherThanThree :: (Integral a, Ord a) => [a] -> [a]
keepHigherThanThree = undefined

-- Definiáld a keepUppers függvényt, ami egy Stringből csak a nagybetűket tartja meg
keepUppers :: String -> String
keepUppers = undefined

myFilter :: (a -> Bool) -> [a] -> [a]
myFilter p [] = []
myFilter p (x:xs)
    | p x       = x : myFilter p xs
    | otherwise = myFilter p xs
--------------------------------------------------------------------------
--                      Magasabb rendű függvények
--------------------------------------------------------------------------

-- Olyan függvények, amelyeknek vagy a paramétere vagy a visszatérési értéke egy függvény
-- Azt tanultuk, hogy Haskellben minden függvény, ez picit conflicting lehet

--------------------------------------------------------------------------
--                              Currying
--------------------------------------------------------------------------
-- f 1 2 3 4 6 == (((((f 1) 2) 3) 4) 6)

-- Currying - Haskell Curry
{-
Minden függvény értelmezhető egyparaméteresként.
f 1 2 3 4 6 == (((((f 1) 2) 3) 4) 6)
-}
myCurry :: ((a, b) -> c) -> (a -> b -> c)
myCurry f a b = f (a, b)

myUncurry :: (a -> b -> c) -> ((a, b) -> c)
myUncurry f (a, b) = f a b

--------------------------------------------------------------------------
--                           Lambda kifejezések
--------------------------------------------------------------------------

-- Névtelen függvények
{-
Szintaxis:  (\x y -> x + y)
Hol hasznos:
- nem jut eszünkbe egy fv neve, de tudjuk mit csinál
- bonyolultabb típusoknál érdemes lehet előbb lambdaként felírni amit szeretnénk, utána lehet egyszerűbb alakra hozni (funktorok, monádok [HASKELL 2 tananyaga])
- nem létezik az adott fv definiálva, és időt akarunk nyerni
-}

--------------------------------------------------------------------------
--                      Lokális definíció hasznossága
--------------------------------------------------------------------------

takeWhile' :: (a -> Bool) -> [a] -> [a]
takeWhile' p [] = []
takeWhile' p (x:xs)
    | p x = x : takeWhile' p xs
    | otherwise = []

dropWhile' :: (a -> Bool) -> [a] -> [a]
dropWhile' p [] = []
dropWhile' p (x:xs)
    | p x = dropWhile' p xs
    | otherwise = (x:xs)

span' :: (a -> Bool) -> [a] -> ([a],[a])
span' p xs = (takeWhile p xs, dropWhile p xs)

betterSpan :: (a -> Bool) -> [a] -> ([a],[a])
betterSpan p []     = ([],[])
betterSpan p (x:xs)
  | p x       = (x:ys1,ys2)
  | otherwise = ([],x:xs)
  where
    (ys1,ys2) = betterSpan p xs

-- betterSpan (<5) [1..10]
{- 1 :

        [2..10]
    2 :

    3:
    4:

        [5..10]

        ([1,2,3,4], [5..10])
-}
--------------------------------------------------------------------------
--                            Órai feladatok
--------------------------------------------------------------------------
-- Definiáljuk azt a függvényt, amely a zip függvényhez hasonlóan két listát cipzároz össze, de nem párokba szervezi, hanem adott műveletet alkalmaz az elemekre.
--                                                 c
-- zip ::   (a -> b -> (a, b)) -> [a] -> [b] -> [(a, b)]

myZipWith :: (a -> b -> c) -> [a] -> [b] -> [c]
myZipWith = undefined



-- Definiáljuk azt a függvényt, amely megvizsgálja, hogy egy lista minden elemére teljesül-e egy tulajdonság.

-- all és any

myAll :: (a -> Bool) -> [a] -> Bool
myAll = undefined

myAny :: (a -> Bool) -> [a] -> Bool
myAny = undefined


-- Definiáljuk azt a függvényt, amely az első listában megtalálható elemeket elhagyja a második lista elemei közül.
-- Segítség: Az elem függvény mellett létezik notElem függvény is.
filters :: Eq a => [a] -> [a] -> [a]
filters = undefined

-- Definiáljuk azt a függvényt, amely az egymás után ismétlődő elemeket tömöríti. Az eredményben az ismétlődések helyett rendezett párokat szúr be, amely tartalmazza az eredeti szöveget és annak számosságát.
-- Segítség: Használhatjuk a myGroup függvényt, hogy az ismétlődéseket könnyebben meg tudjuk határozni.

myGroup :: Eq a => [a] -> [[a]]
myGroup [] = []
myGroup (x:xs) =  (x:ys) : myGroup zs
    where (ys,zs) = betterSpan (== x) xs

compress :: Eq a => [a] -> [(a, Int)]
compress = undefined
