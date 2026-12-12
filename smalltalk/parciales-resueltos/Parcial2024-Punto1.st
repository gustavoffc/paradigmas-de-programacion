"1) Solicitar una frase e informar cuántas palabras comienzan y terminan con la misma letra."

| frase letra cont palabra ultimaLetra |

frase:= (UIManager default request: 'Ingrese una frase').

cont:= 0.

"transforma el array como un array de palabras"
frase:= frase substrings.

1 to: (frase size) do: [ :i |

	"toma la i-ésima palabra de la frase"
	palabra:= frase at: i.
	
	"toma la letra como string"
	letra:= (palabra at: 1).

    "toma la ultima letra"
    ultimaLetra:= (palabra at: (palabra size)).
	
	"busca la ultima letra de la palabra y compara"
	(ultimaLetra = letra) ifTrue: [ 
		cont:= cont + 1.
	]
].

Transcript show: 'Número de palabras que comienzan y terminan con la misma letra son: ', cont printString.

"Separar la frase en palabras y guardarlas en un Array"
"palabrasArray := (frase findTokens: ' ') asArray."