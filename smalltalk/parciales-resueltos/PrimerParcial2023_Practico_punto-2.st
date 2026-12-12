"Calcule la serie alternada de Gregory-Leibniz:
Sumatoria de (K=0 hasta inf) de: (-1)^(k+1) / 2*k-1
"

"La serie converge a pi/4: 1 - 1/3 + 1/5 - 1/7 + ..."
|serie k|

k:=(UIManager default request:('Ingrese cuántos términos de la serie desea sumar')) asInteger.
serie:=0.

(k isNil or: [k < 1]) ifTrue: [
    Transcript show: ('Error. Ingrese un entero mayor o igual a 1'); cr
] ifFalse: [
    1 to: k do: [:i|
        serie:= serie + (((0-1) raisedTo: (i+1)) / ((2*i)-1))
    ].
    Transcript show: ('El resultado de la serie es ', serie asFloat printString); cr.
    Transcript show: ('Aproximación de pi (4 * serie): ', (4 * serie) asFloat printString); cr.
].
