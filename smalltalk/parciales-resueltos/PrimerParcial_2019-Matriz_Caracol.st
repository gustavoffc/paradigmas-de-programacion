"Cargar e imprimir una matriz caracol de n x n, llenándola de afuera hacia adentro. Ejemplo:

 1| 2| 3| 4| 5
16|17|18|19| 6
15|24|25|20| 7
14|23|22|21| 8
13|12|11|10| 9
"

| matriz n j_izq j_der i_sup i_inf cont totalElementos |

n := (UIManager default request: 'Ingrese la dimensión n de la matriz cuadrada:') asInteger.

"Inicializar la matriz nxn"
matriz := Array new: n.
1 to: n do: [:x |
    matriz at: x put: (Array new: n).
].

j_izq := 1.
j_der := n.
i_sup := 1.
i_inf := n.
cont := 0.
totalElementos := n * n.

"Iterar hasta llenar todos los elementos"
[cont < totalElementos] whileTrue: [

    "Mover de izquierda a derecha"
    j_izq to: j_der do: [:j |
        cont := cont + 1.
        (matriz at: i_sup) at: j put: cont.
    ].
    i_sup := i_sup + 1.

    "Mover de arriba hacia abajo"
    i_sup to: i_inf do: [:i |
        cont := cont + 1.
        (matriz at: i) at: j_der put: cont.
    ].
    j_der := j_der - 1.

    "Mover de derecha a izquierda"
    j_der to: j_izq by: -1 do: [:j |
        cont := cont + 1.
        (matriz at: i_inf) at: j put: cont.
    ].
    i_inf := i_inf - 1.

    "Mover de abajo hacia arriba"
    i_inf to: i_sup by: -1 do: [:i |
        cont := cont + 1.
        (matriz at: i) at: j_izq put: cont.
    ].
    j_izq := j_izq + 1.
].

"Mostrar la matriz en el Transcript"
1 to: n do: [:x |
    Transcript show: 'Fila ', x printString, ' ', (matriz at: x) printString; cr.
].

"Pseudocodigo

Mientras (cont < totalElementos) hacer

	//Me muevo de izquierda a derecha
	Para (j=j_izq hasta j_der) hacer
		matriz[i_sup,j]:= cont + 1
	FinPara

	i_sup:= i_sup + 1

	//Me muevo de arriba hacia abajo
	Para (i=i_sup hasta i_inf) hacer
		matriz[i,j_der]:= cont + 1
	FinPara

	j_der:= j_der - 1

	//Me muevo de derecha a izquierda
	Para (j=j_der hasta j_izq, con paso -1) hacer
		matriz[i_inf,j]:= cont + 1
	FinPara

	i_inf:= i_inf - 1

	//Me muevo de abajo hacia arriba
	Para (i=i_inf hasta i_sup, con paso -1) hacer
		matriz[i,j_izq]:= cont + 1
	FinPara

	j_izq:= j_izq + 1
Fin Mientras"