"Escribir un programa que ingrese un listado de números e informe la cantidad de múltiplos de 2, 3, 5 y 7."

|num cant bool a cont2 cont3 cont5 cont7|
cant:= (UIManager default request: 'Ingrese la cantidad de numeros que va a desear ingresar') asNumber.

cont2:= 0.
cont3:= 0.
cont5:= 0.
cont7:= 0.

a:= Array new: cant.

1 to: cant do: [ :i|
	num:= (UIManager default request: 'Ingrese el numero deseado en la posicion ', i asString) asNumber.
	a at: i put: num.	
	 ].

1 to: cant do: [ :i|
	((a at: i)\\2=0) ifTrue: [ cont2:= cont2 + 1 ].
	((a at: i)\\3=0) ifTrue: [ cont3:= cont3 + 1 ].
	((a at: i)\\5=0) ifTrue: [ cont5:= cont5 + 1 ].
	((a at: i)\\7=0) ifTrue: [ cont7:= cont7 + 1 ].
	 ].


Transcript show: 'Los numeros elegidos son ', a asString; cr.

Transcript show: 'La cantidad de multiplos de 2 en el arreglo es de ', cont2 asString; cr.
Transcript show: 'La cantidad de multiplos de 3 en el arreglo es de ', cont3 asString; cr.
Transcript show: 'La cantidad de multiplos de 5 en el arreglo es de ', cont5 asString; cr.
Transcript show: 'La cantidad de multiplos de 7 en el arreglo es de ', cont7 asString; cr.