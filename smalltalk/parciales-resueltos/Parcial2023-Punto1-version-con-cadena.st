"Ingresa un string con el formato de grados indicado a continuacion: 14° 23' 60'' 
 y Transformarlo a radianes "

|cadena total|

cadena := '180° 00` 00``'. "Aqui debe ser ingresado por el usuario"
Transcript show: cadena;cr.

cadena := cadena splitOn: ' '. "Crea una lista separada en los espacios"

"Eliminar los signos que no nos sirve"
cadena at:1 put: ((cadena at:1) reject:[ :c | c = $° ]). 
cadena at:2 put: ((cadena at:2) reject:[ :c | c = $` ]).
cadena at:3 put: ((cadena at:3) reject:[ :c | c = $` ]).

"Verificar que sean numeros y transforma"
1 to: cadena size do:[ :i |
	((cadena at:i) asInteger isNumber) 
		ifTrue:[ cadena at:i put: ((cadena at:i)asInteger). ]
		ifFalse:[ Transcript show:'Error al ingresar los datos' ].	
	].

"Verificar que sean numeros correctos(Se conseidera que no pueden ser negativos)"
(((cadena at:1) <= 360) & ((cadena at:2) < 60) & ((cadena at:3) < 60))
	ifTrue:[
		"Transformar a radianes"
		
		"Primero pone todo en grados"
		total := ((cadena at:1)/1.0 + ((cadena at:2)/60.0) + ((cadena at:3)/3600.0))asNumber.
		"Ahora pasa a radianes"
		"180 grados es 1 pi radian"
		total := (total / 180).
		"recortar a 4 deciamales"
		total := total roundTo: 0.0001. 
		Transcript show: 'Son ',total asString,' pi radines';cr.
			 ]
	ifFalse:[ Transcript show:'Hay un numero incorrecto']
