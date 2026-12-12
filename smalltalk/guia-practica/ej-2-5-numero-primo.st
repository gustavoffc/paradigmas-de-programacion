"Solicitar el ingreso de un nº y verificar si este es o no primo."

|num ban|
num := (UIManager default request: 'Ingrese el numerin') asNumber.
ban := num > 1. "0 y 1 no son primos"

(num - 1) to: 2 by: -1 do: [ :i|
	(num\\i=0) ifTrue: [ 
		ban:= false ].
	 ].

ban ifTrue: [ Transcript show: 'El numero ', num asString, ' es primo'; cr.]
ifFalse: [  Transcript show: 'El numero ', num asString, ' no es primo'; cr.].