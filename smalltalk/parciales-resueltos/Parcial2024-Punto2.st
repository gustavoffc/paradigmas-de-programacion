"2) Ingresar un número de 8 cifras. 
Validar que tenga exactamente 8 cifras o solicitar el ingreso nuevamente. 
Los dos últimos dígitos son el verificador. 
Los primeros 6 dígitos se multiplican por los valores [1, 2, 3, 4, 5, 6], respectivamente. 
La suma de esos productos se debe calcular y obtener su mod 10. 
Si el resultado coincide con el verificador, el número es correcto; de lo contrario, es incorrecto."

|numero HayChars longIncorrect elPrimeroEsCero sumatoria verificador|

HayChars:= true.
longIncorrect:= true.
elPrimeroEsCero:= true.

numero:= (UIManager default request: 'Ingrese un numero de 8 cifras').

"Verifica si la longitud es correcta, no tiene caracter, o no empieza con 0"
[( longIncorrect | HayChars ) | elPrimeroEsCero] whileTrue: [

    "Controlador de longitud"
    (numero size ~= 8) ifFalse: [
        longIncorrect:= false.
    ] ifTrue: [
        numero:= (UIManager default request: 'La cantidad de cifras no son 8. Vuelva a intentarlo')
    ].
    
    "Controlador de caracter intruso"
    HayChars:= false.

	1 to: (numero size) do: [ :i |
		((numero at: i) isDigit not) ifTrue: [
			HayChars:= true.
		].
	].

    HayChars ifTrue: [
        numero:= (UIManager default request: 'Ha ingresado un caracter en vez de un numero. Vuelva a intentarlo')
    ].

    ((numero at: 1) = $0) ifTrue: [
        numero:= (UIManager default request: 'El numero no puede comenzar en 0. Vuelva a intentarlo')
    ] ifFalse: [
        elPrimeroEsCero:= false
    ].
].

sumatoria:= 0.

1 to: 6 do: [:i| 
	sumatoria:= sumatoria + (((numero at: i) asInteger - 48) * i)
].

verificador:= (((numero at: 7) asInteger -48) *10 ) + ((numero at: 8) asInteger -48).

((sumatoria \\ 10) = verificador) ifTrue: [ 
	Transcript show: 'El numero es correcto'
] ifFalse: [ 
	Transcript show: 'El numero es incorrecto'
].

"numero:= numero asArray.

intArray := (numero) collect: [ :each | each asInteger ]."

"| arr c ind  numero sumprod verif|

Transcript clear.

verif:=''.

numero:=''.

arr:=Array new: 8.

a:=1.

1 to: 8 do:[:i| |n a|

    n:= (UIManager default request:'Ingrese un numero de 8 cifras de a 1 cifra:') asInteger.

    ((n asString size) > 1) ifFalse:[ 
		arr at:i put:n.
	] ifTrue: [
		Transcript show:'Solo numeros de 1 cifra.'.
		^arr.
	]
].

^arr."