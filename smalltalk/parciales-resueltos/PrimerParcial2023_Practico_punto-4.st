"(5%) Dado el siguiente arreglo: #('parcial' #($a 1 3 5) 6) indicar como obtener el valor 
numérico 3."

|mi_valor|

mi_valor:= (#('parcial' #($a 1 3 5) 6) at: 2) at: 3.

^mi_valor.