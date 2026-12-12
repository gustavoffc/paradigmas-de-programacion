# Paradigmas de Programación · UTN FRRe 2025

[![tests](../../actions/workflows/tests.yml/badge.svg)](../../actions/workflows/tests.yml)
![Smalltalk](https://img.shields.io/badge/Smalltalk-Pharo%2014-3E8EDE)
![Haskell](https://img.shields.io/badge/Haskell-funcional-5D4F85?logo=haskell&logoColor=white)
![Python](https://img.shields.io/badge/Python-prototipo-3776AB?logo=python&logoColor=white)

Lo que hice en la materia: el trabajo integrador en **Pharo (Smalltalk)**, los parciales prácticos resueltos y los
ejercicios de **programación funcional en Haskell**.

## Contenido

| Carpeta | Qué hay |
|---|---|
| [`tpi-sistema-dinamico-repulsor/`](tpi-sistema-dinamico-repulsor/) | **TPI:** juego por turnos en Pharo 14 con interfaz Spec 2, su prototipo en Python con tests y el paper |
| [`smalltalk/parciales-resueltos/`](smalltalk/parciales-resueltos/) | Parciales prácticos de 2019, 2023 y 2024 resueltos en Smalltalk: matriz caracol, conversión de grados a radianes, serie de Gregory-Leibniz, dígito verificador, procesamiento de frases |
| [`smalltalk/guia-practica/`](smalltalk/guia-practica/) | Ejercicios de la guía (números primos, múltiplos) |
| [`haskell/`](haskell/) | Guía de programación funcional: recursión, listas, pattern matching, guardas, listas por comprensión y tipos con sintaxis de registro |
| [`enunciados/`](enunciados/) | Enunciados de parciales y la guía de trabajos prácticos, para practicar |

## Cómo correr los ejercicios

- **Smalltalk:** copiar el contenido de un `.st` en un *Playground* de Pharo y ejecutarlo con *Do it* (Ctrl+D).
  Los resultados aparecen en el *Transcript*.
- **Haskell:** `ghci haskell/guia-funcional.hs` y probar las funciones, por ejemplo `esPrimo 17` o `duplicar [1,2,3]`.
  `runghc haskell/records-vocaloid.hs` corre el ejemplo de registros.

## Correcciones al pasar todo en limpio

- Grados → radianes: el factor de los segundos era 360 en lugar de 3600, y el redondeo no se asignaba.
  Ahora `127° 15' 26''` da `2.2211`, igual que en el enunciado.
- Palabras que empiezan y terminan con la misma letra: se tomaba el índice en vez de la palabra.
- La validación de grados combinaba comparaciones sin paréntesis, lo que en Smalltalk se evalúa de izquierda
  a derecha y da error.
- Primos: 0 y 1 ya no se informan como primos. Serie de Leibniz: el caso `k = 0` imprimía dos resultados.
- Haskell: el cociente por restas sucesivas no terminaba con divisiones no exactas, y la sumatoria
  de `3i + 1` usaba un parámetro de más.

---

*Universidad Tecnológica Nacional · Facultad Regional Resistencia · Ingeniería en Sistemas de Información · 2.º año*
