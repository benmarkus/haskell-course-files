module GY10 where
import Prelude hiding (Either, Left, Right)
import Data.Char
---------------------------------------------------------
--                  Gyakorlás
---------------------------------------------------------

{-
Definiáljuk a rendezett pár típust Pair néven. A pár két tetszőleges típusú érték "összecsomagolására" ad lehetőséget a P konstruktor segítségével. Kérjük meg a fordítót, hogy példányosítsa a típusunkra az Eq típusosztályt.

P :: a -> b -> Pair a b

P 1 2 == P 1 2
P True 2 == P True 2
P True 2 /= P True 5

Készítsük el a Show típusosztály példányát magunk, ami az előre definiált rendezett párral megegyező módon jeleníti meg a párt.

A példány fejlécét megadtuk, mert bár logikus, de nem magától értetődő. Tekintve, hogy két tetszőleges értéket tartalmazó párt készülünk szöveggé konvertálni, ezt csak akkor tudjuk megtenni, ha a pár elemei szöveggé konvertálhatók. Ezt az előfeltétel fogalmazzuk meg a példány fejlécében, hasonló formában, mint azt a függvényeknél tettük, amikor a típusosztály megszorításokat megadtuk.
-}


-- show P 1 2 == "(1, 2)"
data Pair a b = P a b
    deriving (Eq)

instance (Show a, Show b) => Show (Pair a b) where
    show :: Pair a b -> String
    show = undefined

{-
Definiáljuk a Binary adattípust, aminek a két paramétere On és Off. Kérjük meg a fordítót, hogy példányosítsa rá a Show és Eq típusosztályokat
-}

data Binary = Off | On
    deriving (Show, Eq)

-- Definiáljuk az xor műveletet Binary-re

xor :: Binary -> Binary -> Binary
xor = undefined

---------------------------------------------------------
--               Nevezetes daták
---------------------------------------------------------

{- data Maybe a = Nothing | Just a
    deriving (Show, Eq, Ord)
 -}-- Maybe Int, Maybe Char, Maybe [Char]

safeDiv :: Integer -> Integer -> Maybe Integer
safeDiv = undefined


-- Maybe [Integer] = Nothing | Just [Integer]
-- [Maybe Integer] = [Maybe Int, Maybe Int .. Maybe Int]
-- Just Integer
-- Nothing


maybeSum :: [Maybe Integer] -> Integer
maybeSum = undefined

data Either a b = Left a | Right b
    deriving (Show, Eq, Ord)

safePower :: (Num a, Integral b) => a -> b -> Either String a
safePower = undefined


readInt :: [Char] -> Maybe Int
readInt = undefined
