-- Tipos algebraicos con sintaxis de registro y funciones sobre ellos (Paradigmas de Programación, UTN FRRe 2025)
module Main where
data Vocaloid = Vocaloid {
    nombre    :: String,
    edad      :: Int,
    alturaCm  :: Int,
    item      :: String,
    lanzamiento :: String,
    seiyuu    :: String 
} deriving (Show) 

-- miku es un tipo de dato
hatsuneMiku :: Vocaloid
hatsuneMiku = Vocaloid {
    nombre      = "Hatsune Miku",
    edad        = 16,            
    alturaCm    = 158,
    item        = "Puerro (Negi)",
    lanzamiento = "31 de Agosto de 2007",
    seiyuu      = "Saki Fujita"
}

presentarVocaloid :: Vocaloid -> String
presentarVocaloid v = 
    "--- Ficha Vocaloid ---\n" ++
    "Nombre: " ++ nombre v ++ "\n" ++
    "Edad: " ++ show (edad v) ++ " años\n" ++ 
    "Altura: " ++ show (alturaCm v) ++ " cm\n" ++
    "Item Favorito: " ++ item v ++ "\n" ++
    "Voz original: " ++ seiyuu v

-- main para compilarlo como ejecutable (ghc records-vocaloid.hs)
main :: IO ()
main = putStrLn (presentarVocaloid hatsuneMiku)