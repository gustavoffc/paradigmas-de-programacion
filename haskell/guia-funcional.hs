-- Guía práctica de programación funcional (Paradigmas de Programación, UTN FRRe 2025)
-- Cargar en GHCi con:  ghci guia-funcional.hs
module GuiaFuncional where

media2 :: Fractional a => a -> a -> a -> a
media2 x y z = (x + y + z) / 3

xor :: Bool -> Bool -> Bool
xor True True = False
xor False False = False
xor _ _ = True

prod :: (Num a, Eq a) => a -> a -> a
prod x 0 = 0
prod 0 x = 0
prod x y = x + prod x (y-1)

-- Cociente entero por restas sucesivas (y > 0)
coc :: Int -> Int -> Int
coc x y | x < y     = 0
        | otherwise = 1 + coc (x - y) y

-- Potencia por productos sucesivos: potencia x y = x^y
potencia :: (Eq b, Num a, Num b) => a -> b -> a
potencia _ 0 = 1
potencia x y = x * potencia x (y-1)

sumatoria :: Int -> Int
sumatoria 0 = 0
sumatoria n = n + sumatoria (n - 1)

-- 1.8. Definir recursivamente la sumatoria de n veces: (3*i)+1
sumn :: (Num a, Eq a) => a -> a
sumn 0 = 0
sumn n = (3*n)+1 + sumn (n-1)

tupla :: (a, b, c) -> c
tupla (_, _, x) = x

esPrimo :: Int -> Bool
esPrimo n | n <= 1 = False
            |otherwise = null [ x | x <- [2.. n-1], n `mod` x == 0 ]

--2.5. Escribir un programa funcional que determine la longitud de una lista cualquiera.

long :: (Eq a) => [a] -> Int
long [] = 0
long (x:xs) = 1 + long xs

--2.4. Definir recursivamente una función que retorne la longitud de una cadena de caracteres.
caden :: String -> Int
caden [] = 0
caden (_:xs) = 1 + caden xs

--2.6. Dada una cadena s / long(s) >= n, implemente una función carn que retorne el n-ésimo carácter de s.
cadenr :: (Num a, Eq a) => String -> a -> Char
cadenr [] _ = '-'
cadenr (x:xs) 1 = x
cadenr (x:xs) y = cadenr xs (y - 1)

--Escribir una función recursiva que sume todos los números menores de 3 que aparezcan en una lista de enteros.
ls3 :: (Num a, Ord a) => [a] -> a
ls3 [] = 0
ls3 (x:xs) | x < 3 = x + ls3 xs
            |otherwise = ls3 xs

--Escribir una función recursiva acumulativa que calcule el máximo elemento de la lista.
maxi :: (Num a, Ord a) => [a] -> a 
maxi [x] = x
maxi (x:xs) = max x (maxi xs)

--Mostrar si el enésimo entero de una lista ingresada es par.
esParL ::  Integral a => [a] -> Int -> Bool
esParL (x:xs) 0 = x `mod` 2 == 0
esParL (x:xs) y = esParL xs (y-1)

--Definir recursivamente una función cola que devuelve los últimos n-1 caracteres de una cadena.
ultc :: [a] -> Int -> [a]
ultc [] _ = []
ultc xs 0 = xs
ultc (_:xs) n = ultc xs (n-1)

--2.11. Definir recursivamente una función concola que concatena un carácter a una cadena.
concola :: Char -> String -> String
concola c [] = [c]
concola c (x:xs) = x : concola c xs

--2.12. Definir recursivamente una función reversa que invierta el orden de los elementos de una lista.
inv :: [a] -> [a]
inv [] = []
inv (x:xs) = inv xs ++ [x]

--2.13. Definir recursivamente una función que devuelva la cantidad de ‘a’ en una cadena.
as :: String -> Int
as [] = 0
as (x:xs) |x ==  'a' = 1 + as xs
        |otherwise = as xs

las :: String -> Int
las [] = 0
las ('l':'a':xs) = 1 + las xs
las (_:xs) = las xs

--2.15. Escribir funciones que permitan duplicar los elementos de una lista y otra que 
--permitan replicar los elementos de una lista dependiendo del número n que se 
--pase como parámetro.

duplicar :: [a] -> [a]
duplicar [] = []
duplicar (x:xs) = (x:x:duplicar xs)

replicar :: [a] -> Int -> [a]
replicar [] _ = []
replicar (x:xs) y = replicate y x ++ replicar xs (y)


ulte :: [a] -> a
ulte [x] = x
ulte (x:xs) = ulte xs