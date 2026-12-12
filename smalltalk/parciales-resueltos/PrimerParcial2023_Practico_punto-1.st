"Realizar la conversión de grados sexagesimales a radian. Considere el ingreso de grados a 
convertir en el formato: grados, minutos y segundos, por ejemplo: 127° 15’ 26’’
El resultado a mostrar, redondeado a 4 decimales, siguiendo el ejemplo, sería: 2,2211 rad
En el caso de que el grado ingresado no sea bien formado (escrito correctamente)
devolver nil.

si pi=180º, 60'=1º y 360''=1º

entonces pi/180=1º, (pi/180) * 60 = 1º  y  (pi/180) * 360 = 1º
o bien pi/(180*60) = 1º/60'  y   pi/(180*360) = 1º/360''
"

|grados minutos segundos radianes|

grados:= (UIManager default request: ('Ingrese los valores del grado')) asInteger.

minutos:= (UIManager default request: ('Ingrese los valores del minuto')) asInteger.

segundos:= (UIManager default request: ('Ingrese los valores del segundo')) asInteger.

"1 grado = 60 minutos = 3600 segundos; 180 grados = pi radianes"
radianes := (Float pi / 180) * (grados + (minutos / 60) + (segundos / 3600)).
radianes := radianes roundTo: 0.0001.

Transcript show: ('Los grados en radianes es: ', radianes printString); cr.
