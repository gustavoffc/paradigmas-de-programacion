"Realizar la conversión de grados sexagesimales a radian. Considere el ingreso de grados a
convertir en el formato: grados, minutos y segundos, por ejemplo: 127° 15’ 26’’
El resultado a mostrar, redondeado a 4 decimales, siguiendo el ejemplo, sería: 2,2211 rad
En el caso de que el grado ingresado no sea bien formado (escrito correctamente)
devolver nil."

|grado minuto segundo result hex|

grado:= (UIManager default request: 'Ingrese los grados') asNumber.
minuto:= (UIManager default request: 'Ingrese los minutos') asNumber.
((minuto >= 0) and: [(minuto < 60)]) ifFalse: [ Transcript show: 'Los minutos fueron ingresados incorrectamente. Reinicie el programa.' ].
segundo:= (UIManager default request: 'Ingrese los segundos') asNumber.
((segundo >= 0) and: [(segundo < 60)]) ifFalse: [ Transcript show: 'Los segundos fueron ingresados incorrectamente. Reinicie el programa.' ].

hex:= (grado + (minuto/60) + (segundo/3600)).

result:= hex * ((Float pi)/180).

Transcript show: 'El resultado del pasaje de grados a radianes es de ', result asString; cr.