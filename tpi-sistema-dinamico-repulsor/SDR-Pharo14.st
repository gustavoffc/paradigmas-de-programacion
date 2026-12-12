
SpPresenter subclass: #PantallaNombresPresenter
	instanceVariableNames: 'campoNombre1 campoNombre2 botonAceptar nombreJugador1 nombreJugador2 inicialJugador1 inicialJugador2'
	classVariableNames: ''
	package: 'TPI-SDR'!
PantallaNombresPresenter class
	instanceVariableNames: ''!
Object subclass: #SDRCasilla
	instanceVariableNames: 'flecha esDoble'
	classVariableNames: ''
	package: 'TPI-SDR'!
SDRCasilla class
	instanceVariableNames: ''!
SpPresenter subclass: #PantallaReglasPresenter
	instanceVariableNames: 'textoReglas botonVolver'
	classVariableNames: ''
	package: 'TPI-SDR'!
PantallaReglasPresenter class
	instanceVariableNames: ''!
SpPresenter subclass: #SDRApp
	instanceVariableNames: 'entradaFilas entradaColumnas entradaSemilla entradaDensidad botonGenerar botonColocarA botonColocarB botonPaso botonReiniciar botonMenu etiquetaEstado textoBitacora panelTablero botones juego modoColocacion nombreJugador1 nombreJugador2 inicialJugador1 inicialJugador2'
	classVariableNames: ''
	package: 'TPI-SDR'!
SDRApp class
	instanceVariableNames: ''!
SpPresenter subclass: #PantallaInicioPresenter
	instanceVariableNames: 'botonJugar botonReglas botonSalir etiquetaTitulo'
	classVariableNames: ''
	package: 'TPI-SDR'!
PantallaInicioPresenter class
	instanceVariableNames: ''!
Object subclass: #SDRJugador
	instanceVariableNames: 'nombre fila columna activo'
	classVariableNames: ''
	package: 'TPI-SDR'!
SDRJugador class
	instanceVariableNames: ''!
SpPresenter subclass: #PantallaConfigMapaPresenter
	instanceVariableNames: 'nombreJugador1 nombreJugador2 inicialJugador1 inicialJugador2 campoFilas campoColumnas campoDensidad campoSemilla botonAceptar botonVolver'
	classVariableNames: ''
	package: 'TPI-SDR'!
PantallaConfigMapaPresenter class
	instanceVariableNames: ''!
Object subclass: #SDRTablero
	instanceVariableNames: 'filas columnas casillas'
	classVariableNames: ''
	package: 'TPI-SDR'!
SDRTablero class
	instanceVariableNames: ''!
Object subclass: #SDRJuego
	instanceVariableNames: 'tablero jugadores indiceTurno terminado ganador'
	classVariableNames: ''
	package: 'TPI-SDR'!
SDRJuego class
	instanceVariableNames: ''!

!PantallaConfigMapaPresenter methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.43-03:00' prior: 0!
cerrarVentana
    owner ifNotNil: [ owner close ].! !

!PantallaConfigMapaPresenter methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.432-03:00' prior: 0!
configurarConNombres: n1 inicial1: i1 nombre2: n2 inicial2: i2
    nombreJugador1 := n1.
    inicialJugador1 := i1.
    nombreJugador2 := n2.
    inicialJugador2 := i2.! !

!PantallaConfigMapaPresenter methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.434-03:00' prior: 0!
continuarDespuesDeConfigurarMapa
    | filas columnas densidad semilla app |

    [ 
        filas := campoFilas text asInteger.
        columnas := campoColumnas text asInteger.
        densidad := campoDensidad text asNumber.
        semilla := campoSemilla text asInteger
    ] on: Error do: [
        ^ UIManager default inform: 'Revisá que todos los valores sean numéricos.' ].

    (filas <= 0 or: [ columnas <= 0 ]) ifTrue: [
        ^ UIManager default inform: 'Filas y columnas deben ser mayores que 0.' ].

    (densidad < 0 or: [ densidad > 1 ]) ifTrue: [
        ^ UIManager default inform: 'La densidad debe estar entre 0 y 1.' ].

    "Crear la app del juego"
    app := SDRApp new.

    "Cerrar esta ventana de parámetros"
    self cerrarVentana.

    "Abrir la ventana del juego (esto crea los widgets)"
    app open.

    "Pasarle todo: nombres, iniciales y parámetros del mapa"
    app
        configurarConNombres: nombreJugador1
        inicial1: inicialJugador1
        nombre2: nombreJugador2
        inicial2: inicialJugador2
        filas: filas
        columnas: columnas
        densidad: densidad
        semilla: semilla.! !

!PantallaConfigMapaPresenter methodsFor: 'layout' stamp: '2025-11-30T15:23:20.436-03:00' prior: 0!
defaultLayout
    | layoutPrincipal espArriba espAbajo
      contenedorCentro layoutCentro
      columna filaFilas filaColumnas filaDensidad filaSemilla
      filaBotones espIzqCentro espDerCentro |

    "Layout principal (vertical)"
    layoutPrincipal := SpBoxLayout newVertical.
    layoutPrincipal spacing: 10.

    "Espacios vacíos para centrar verticalmente"
    espArriba := SpPresenter new.
    espArriba layout: (SpBoxLayout newVertical).

    espAbajo := SpPresenter new.
    espAbajo layout: (SpBoxLayout newVertical).

    "Contenedor central para centrar horizontalmente"
    contenedorCentro := SpPresenter new.
    layoutCentro := SpBoxLayout newHorizontal.
    contenedorCentro layout: layoutCentro.

    espIzqCentro := SpPresenter new.
    espIzqCentro layout: (SpBoxLayout newHorizontal).

    espDerCentro := SpPresenter new.
    espDerCentro layout: (SpBoxLayout newHorizontal).

    "Columna con los campos y botones"
    columna := SpBoxLayout newVertical.
    columna spacing: 8.

    filaFilas := SpBoxLayout newHorizontal.
    filaFilas
        add: (self newLabel
                label: 'Filas:';
                yourself)
            expand: false;
        add: campoFilas
            withConstraints: [ :c | c width: 80 ].

    filaColumnas := SpBoxLayout newHorizontal.
    filaColumnas
        add: (self newLabel
                label: 'Columnas:';
                yourself)
            expand: false;
        add: campoColumnas
            withConstraints: [ :c | c width: 80 ].

    filaDensidad := SpBoxLayout newHorizontal.
    filaDensidad
        add: (self newLabel
                label: 'Densidad (0 a 1):';
                yourself)
            expand: false;
        add: campoDensidad
            withConstraints: [ :c | c width: 80 ].

    filaSemilla := SpBoxLayout newHorizontal.
    filaSemilla
        add: (self newLabel
                label: 'Semilla:';
                yourself)
            expand: false;
        add: campoSemilla
            withConstraints: [ :c | c width: 80 ].

    "Fila de botones, más chicos y centrados"
    filaBotones := SpBoxLayout newHorizontal.
    filaBotones spacing: 10.
    filaBotones
        add: botonAceptar
            withConstraints: [ :c | c width: 140 ];
        add: botonVolver
            withConstraints: [ :c | c width: 140 ].

    columna
        add: (self newLabel
                label: 'Configuración del mapa';
                yourself)
            expand: false;
        add: filaFilas expand: false;
        add: filaColumnas expand: false;
        add: filaDensidad expand: false;
        add: filaSemilla expand: false;
        add: filaBotones expand: false.

    "Centrado horizontal"
    layoutCentro
        add: espIzqCentro  expand: true;
        add: columna        expand: false;
        add: espDerCentro  expand: true.

    "Centrado vertical"
    layoutPrincipal
        add: espArriba        expand: true;
        add: contenedorCentro expand: false;
        add: espAbajo         expand: true.

    ^ layoutPrincipal
! !

!PantallaConfigMapaPresenter methodsFor: 'initialization' stamp: '2025-11-30T15:23:20.438-03:00' prior: 0!
initializePresenters
    super initializePresenters.

    campoFilas := self newTextInput.
    campoFilas text: '10'.

    campoColumnas := self newTextInput.
    campoColumnas text: '10'.

    campoDensidad := self newTextInput.
    campoDensidad text: '0.3'.

    campoSemilla := self newTextInput.
    campoSemilla text: '12345'.

    botonAceptar := self newButton.
    botonAceptar
        label: 'Aceptar';
        action: [ self continuarDespuesDeConfigurarMapa ].

    botonVolver := self newButton.
    botonVolver
        label: 'Volver';
        action: [ self volverAPantallaNombres ].! !

!PantallaConfigMapaPresenter methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.439-03:00' prior: 0!
volverAPantallaNombres
    | pantalla |
    pantalla := PantallaNombresPresenter new.
    self cerrarVentana.
    pantalla open.! !

!PantallaInicioPresenter class methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.441-03:00' prior: 0!
abrir
    ^ self new open! !

!PantallaInicioPresenter methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.443-03:00' prior: 0!
abrirPantallaNombres
    | pantalla |
    pantalla := PantallaNombresPresenter new.
    self cerrarVentana. "cerrar esta pantalla"
    pantalla open.! !

!PantallaInicioPresenter methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.444-03:00' prior: 0!
abrirPantallaReglas
    | pantalla |
    pantalla := PantallaReglasPresenter new.
    self cerrarVentana.
    pantalla open.! !

!PantallaInicioPresenter methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.446-03:00' prior: 0!
cerrarVentana
    owner ifNotNil: [ owner close ].! !

!PantallaInicioPresenter methodsFor: 'initialization' stamp: '2025-11-30T15:23:20.448-03:00' prior: 0!
defaultLayout
    | main center buttons |

    "Layout vertical principal"
    main := SpBoxLayout newVertical.
    main spacing: 30.

    "Este presenter vacío se expande y empuja el contenido hacia el centro vertical"
    main add: (SpPresenter new
                    layout: SpBoxLayout newVertical;
                    yourself)
         expand: true.

    "Columna con título + botones"
    center := SpBoxLayout newVertical.
    center spacing: 20.

    "Columna de botones con ancho fijo"
    buttons := SpBoxLayout newVertical.
    buttons spacing: 10.
    buttons
        add: botonJugar  withConstraints: [ :c | c width: 220 ];
        add: botonReglas withConstraints: [ :c | c width: 220 ];
        add: botonSalir  withConstraints: [ :c | c width: 220 ].

    "Ponemos el título centrado horizontalmente"
    center add: (SpPresenter new
                    layout: (SpBoxLayout newHorizontal
                                add: (SpPresenter new layout: SpBoxLayout newVertical; yourself) expand: true;
                                add: etiquetaTitulo expand: false;
                                add: (SpPresenter new layout: SpBoxLayout newVertical; yourself) expand: true;
                                yourself);
                    yourself)
           expand: false.

    "Ponemos los botones centrados horizontalmente"
    center add: (SpPresenter new
                    layout: (SpBoxLayout newHorizontal
                                add: (SpPresenter new layout: SpBoxLayout newVertical; yourself) expand: true;
                                add: (SpPresenter new layout: buttons; yourself) expand: false;
                                add: (SpPresenter new layout: SpBoxLayout newVertical; yourself) expand: true;
                                yourself);
                    yourself)
           expand: false.

    "Otro espacio elástico abajo"
    main add: center expand: false.
    main add: (SpPresenter new
                    layout: SpBoxLayout newVertical;
                    yourself)
         expand: true.

    ^ main! !

!PantallaInicioPresenter methodsFor: 'initialization' stamp: '2025-11-30T15:23:20.449-03:00' prior: 0!
initializePresenters
    super initializePresenters.

    etiquetaTitulo := self newLabel.
    etiquetaTitulo
        label: 'Sistema Dinámico Repulsor';
        whenBuiltDo: [ :ann |
            | baseFont bigFont |
            "Tomamos la fuente por defecto y armamos otra más grande"
            baseFont := StandardFonts defaultFont.
            bigFont := LogicalFont
                familyName: baseFont familyName
                pointSize: 70.   "probá 28, 30, etc."

            ann widget font: bigFont ].

    botonJugar := self newButton.
    botonJugar
        label: 'Jugar';
        action: [ self abrirPantallaNombres ].

    botonReglas := self newButton.
    botonReglas
        label: 'Reglas';
        action: [ self abrirPantallaReglas ].

    botonSalir := self newButton.
    botonSalir
        label: 'Salir';
        action: [ self cerrarVentana ].! !

!PantallaInicioPresenter methodsFor: 'initialization' stamp: '2025-11-30T15:23:20.451-03:00' prior: 0!
initializeWindow: aWindow
    super initializeWindow: aWindow.
    aWindow
        title: 'Sistema Dinámico Repulsor';
        initialExtent: 1024@600.! !

!PantallaNombresPresenter methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.453-03:00' prior: 0!
cerrarVentana
    owner ifNotNil: [ owner close ].! !

!PantallaNombresPresenter methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.454-03:00' prior: 0!
continuarDespuesDeIngresarNombres
    | n1 n2 i1 i2 pantallaConfig |

    n1 := campoNombre1 text.
    n1 isEmpty ifTrue: [ n1 := 'Jugador 1' ].

    n2 := campoNombre2 text.
    n2 isEmpty ifTrue: [ n2 := 'Jugador 2' ].

    nombreJugador1 := n1.
    nombreJugador2 := n2.

    i1 := (n1 first asUppercase) asString.
    i2 := (n2 first asUppercase) asString.

    inicialJugador1 := i1.
    inicialJugador2 := i2.

    pantallaConfig := PantallaConfigMapaPresenter new.
    pantallaConfig
        configurarConNombres: nombreJugador1
        inicial1: inicialJugador1
        nombre2: nombreJugador2
        inicial2: inicialJugador2.

    self cerrarVentana.
    pantallaConfig open.! !

!PantallaNombresPresenter methodsFor: 'layout' stamp: '2025-11-30T15:23:20.456-03:00' prior: 0!
defaultLayout
    | columna |
    columna := SpBoxLayout newVertical.
    columna spacing: 10.

    columna
        add: (self newLabel
                label: 'Ingresá los nombres de los jugadores';
                yourself)
            expand: false;
        add: campoNombre1 expand: false;
        add: campoNombre2 expand: false;
        add: botonAceptar expand: false;
        yourself.

    ^ columna! !

!PantallaNombresPresenter methodsFor: 'initialization' stamp: '2025-11-30T15:23:20.457-03:00' prior: 0!
initializePresenters
    super initializePresenters.

    campoNombre1 := self newTextInput.
    campoNombre1 placeholder: 'Nombre del Jugador 1'.

    campoNombre2 := self newTextInput.
    campoNombre2 placeholder: 'Nombre del Jugador 2'.

    botonAceptar := self newButton.
    botonAceptar
        label: 'Aceptar';
        action: [ self continuarDespuesDeIngresarNombres ].! !

!PantallaReglasPresenter methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.459-03:00' prior: 0!
 cerrarVentana
    owner ifNotNil: [ owner close ].
! !

!PantallaReglasPresenter methodsFor: 'layout' stamp: '2025-11-30T15:23:20.461-03:00' prior: 0!
defaultLayout
    | layout |
    layout := SpBoxLayout newVertical.
    layout spacing: 10.

    layout
        add: (self newLabel label: 'Reglas del juego'; yourself) expand: false;
        add: textoReglas withConstraints: [ :c | c height: 300 ] ;
        add: botonVolver expand: false;
        yourself.

    ^ layout! !

!PantallaReglasPresenter methodsFor: 'initialization' stamp: '2025-11-30T15:23:20.462-03:00' prior: 0!
initializePresenters
    super initializePresenters.

    textoReglas := self newText.
    textoReglas beNotEditable.
    textoReglas text: 
'							Reglas del Sistema Dinámico Repulsor

- El tablero es una grilla de N filas por M columnas.
- Cada casilla tiene una flecha (↑ → ↓ ←) y puede ser simple o ×2.
- Un jugador se mueve en la dirección de la flecha tantas casillas
  como indique la casilla (1 o 2).
- Después de usar una casilla, su flecha gira 90° a la derecha.
- Si un movimiento hace que el jugador salga del tablero, gana el otro jugador.
- El juego termina cuando uno de los jugadores sale del tablero
  o ya no hay movimientos posibles.
- La casilla "Densidad" sirve para establecer la posibilidad de que
  una casilla sea doble.'.

    botonVolver := self newButton.
    botonVolver
        label: 'Volver';
        action: [ self volverAlMenu ].! !

!PantallaReglasPresenter methodsFor: 'initialization' stamp: '2025-11-30T15:23:20.464-03:00' prior: 0!
initializeWindow: aWindow
    aWindow
        title: 'Reglas del Sistema Dinámico Repulsor';
        initialExtent: 600@500.! !

!PantallaReglasPresenter methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.466-03:00' prior: 0!
volverAlMenu
    | menu |
    menu := PantallaInicioPresenter new.
    self cerrarVentana.
    menu open.! !

!SDRApp class methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.467-03:00' prior: 0!
abrir
    ^ self new open
! !

!SDRApp methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.469-03:00' prior: 0!
clickEnFila: i columna: j
    juego ifNil: [ ^ self ].
    modoColocacion ifNil: [ ^ self ].
    (juego terminado) ifTrue: [ ^ self ].

    juego ponerJugador: modoColocacion enFila: i columna: j.
    etiquetaEstado label: 'Jugador ' , modoColocacion , ' colocado en (' , i asString , ',' , j asString , ')'.
    modoColocacion := nil.
    self refrescarTablero
! !

!SDRApp methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.471-03:00' prior: 0!
configurarConNombres: n1
    inicial1: i1
    nombre2: n2
    inicial2: i2
    filas: f
    columnas: c
    densidad: d
    semilla: s

    "Guardar nombres e iniciales en la app"
    nombreJugador1 := n1.
    inicialJugador1 := i1.
    nombreJugador2 := n2.
    inicialJugador2 := i2.

    "Actualizar los textos de los botones de colocación (Colocar G / Colocar F, etc.)"
    botonColocarA label: 'Colocar ', inicialJugador1.
    botonColocarB label: 'Colocar ', inicialJugador2.

    "Cargar los parámetros del tablero en los campos (aunque no se vean en el layout)"
    entradaFilas text: f asString.
    entradaColumnas text: c asString.
    entradaDensidad text: d asString.
    entradaSemilla text: s asString.

    "Bloquear edición y deshabilitar la generación manual"
    entradaFilas beNotEditable.
    entradaColumnas beNotEditable.
    entradaDensidad beNotEditable.
    entradaSemilla beNotEditable.
    botonGenerar enabled: false.

    "Generar el tablero según esos parámetros"
    self generarTablero.

    "Poner los nombres completos en los jugadores del modelo"
    juego ifNotNil: [
        | j1 j2 |
        j1 := juego jugadores first.
        j2 := juego jugadores second.
        j1 nombre: nombreJugador1.
        j2 nombre: nombreJugador2 ].! !

!SDRApp methodsFor: 'initialization' stamp: '2025-11-30T15:23:20.472-03:00' prior: 0!
connectPresenters
    botonGenerar action: [ self generarTablero ].
    botonColocarA action: [
        modoColocacion := 'A'.
        etiquetaEstado label: 'Click en una casilla para colocar A' ].
    botonColocarB action: [
        modoColocacion := 'B'.
        etiquetaEstado label: 'Click en una casilla para colocar B' ].
    botonPaso action: [ self hacerPaso ].
    botonReiniciar action: [ self reiniciar ].
    botonMenu action: [ self volverAlMenu ].! !

!SDRApp methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.474-03:00' prior: 0!
construirGrilla
    | f c |
    f := juego tablero filas.
    c := juego tablero columnas.

    "Layout vertical para el panel del tablero"
    panelTablero layout: (SpBoxLayout newTopToBottom spacing: 1).

    "Recrear matriz de botones"
    botones := Array new: f.

    1 to: f do: [:i |
        | filaPresenter filaLayout filaBtns |
        "Presenter contenedor para la fila"
        filaPresenter := SpPresenter new.
        filaLayout := SpBoxLayout newLeftToRight spacing: 1.
        filaPresenter layout: filaLayout.

        "Botones de la fila i"
        filaBtns := Array new: c.
        1 to: c do: [:j |
            | b |
            b := self newButton.
            b label: (self etiquetaParaCasillaFila: i columna: j).
            b action: [ self clickEnFila: i columna: j ].
           filaLayout add: b withConstraints: [ :cons | cons width: 48. cons height: 32 ].
            filaBtns at: j put: b
        ].

        botones at: i put: filaBtns.
        panelTablero layout add: filaPresenter  "⟵ agrego el PRESENTER de fila al layout del panel"
    ].

    self refrescarTablero
! !

!SDRApp methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.475-03:00' prior: 0!
etiquetaParaCasillaFila: i columna: j
    | cas flechaTxt mark |
    cas := juego tablero casillaEnFila: i columna: j.
    flechaTxt := cas flechaComoCaracter.
    mark := self marcadorEnFila: i columna: j.
    ^ (mark isEmpty ifTrue: [ flechaTxt ] ifFalse: [ mark , flechaTxt ])
        , (cas esDoble ifTrue: [ '×2' ] ifFalse: [ '' ])
! !

!SDRApp methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.477-03:00' prior: 0!
generarTablero
    | f c sem dens |
    f := entradaFilas text asInteger.
    c := entradaColumnas text asInteger.
    sem := entradaSemilla text asInteger.
    dens := entradaDensidad text asNumber.

    juego := SDRJuego conTablero: (SDRTablero desdeSemilla: sem filas: f columnas: c densidadDobles: dens).
    etiquetaEstado label: 'Tablero generado (' , f asString , 'x' , c asString , ')'.
    textoBitacora text: ''.
    modoColocacion := nil.
    self construirGrilla! !

!SDRApp methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.479-03:00' prior: 0!
hacerPaso
    | res |
    juego ifNil: [
        etiquetaEstado label: 'Genere un tablero primero'.
        ^ self ].
    (juego listoParaIniciar) ifFalse: [
        etiquetaEstado label: 'Coloque A y B antes de iniciar'.
        ^ self ].

    res := juego paso.
    self refrescarTablero.
    textoBitacora text: (textoBitacora text , res , String cr).

    (juego terminado)
    ifTrue: [
        | msg |
        msg := 'Ganador: ' , (juego ganador ifNil: ['(ninguno)']).
        etiquetaEstado label: msg.
        self mostrarVictoria: msg
    ]
    ifFalse: [
        etiquetaEstado label: 'Turno de ' , juego jugadorActual nombre
    ].
! !

!SDRApp methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.484-03:00' prior: 0!
inicializarConFilas: arg1 columnas: arg2 densidad: arg3 semilla: arg4 jugador1: arg5 jugador2: arg6

	| tmp1 tmp2 |
	entradaFilas text: arg1 asString.
	entradaColumnas text: arg2 asString.
	entradaDensidad text: arg3 asString.
	entradaSemilla text: arg4 asString.
	entradaFilas beNotEditable.
	entradaColumnas beNotEditable.
	entradaDensidad beNotEditable.
	entradaSemilla beNotEditable.
	botonGenerar enabled: false.
	self generarTablero.
	juego ifNotNil: [
			tmp1 := juego jugadores first.
			tmp2 := juego jugadores second.
			tmp1 nombre: arg5.
			tmp2 nombre: arg6 ]! !

!SDRApp methodsFor: 'initialization' stamp: '2025-11-30T15:23:20.486-03:00' prior: 0!
initializeLayout
    | barraSuperior layoutSuperior layoutPrincipal
      contenedorCentro layoutCentro
      espIzqSup espDerSup
      espIzqCentro espDerCentro |

    "Barra superior con botones centrados"
    barraSuperior := SpPresenter new.
    layoutSuperior := SpBoxLayout newLeftToRight spacing: 8.
    barraSuperior layout: layoutSuperior.

    espIzqSup := SpPresenter new.
    espIzqSup layout: (SpBoxLayout newLeftToRight).

    espDerSup := SpPresenter new.
    espDerSup layout: (SpBoxLayout newLeftToRight).

    layoutSuperior
        add: espIzqSup expand: true;
        add: botonColocarA  withConstraints: [ :c | c width: 110 ];
        add: botonColocarB  withConstraints: [ :c | c width: 110 ];
        add: botonPaso      withConstraints: [ :c | c width: 90 ];
        add: botonReiniciar withConstraints: [ :c | c width: 110 ];
        add: botonMenu      withConstraints: [ :c | c width: 90 ];
        add: espDerSup expand: true.

    "Contenedor centrador para el tablero"
    contenedorCentro := SpPresenter new.
    layoutCentro := SpBoxLayout newLeftToRight spacing: 0.
    contenedorCentro layout: layoutCentro.

    espIzqCentro := SpPresenter new.
    espIzqCentro layout: (SpBoxLayout newLeftToRight).

    espDerCentro := SpPresenter new.
    espDerCentro layout: (SpBoxLayout newLeftToRight).

    layoutCentro
        add: espIzqCentro expand: true;
        add: panelTablero expand: false;
        add: espDerCentro expand: true.

    "Layout principal"
    layoutPrincipal := SpBoxLayout newTopToBottom spacing: 10.
    self layout: layoutPrincipal.

    layoutPrincipal
        add: barraSuperior expand: false;
        add: etiquetaEstado expand: false;
        add: contenedorCentro expand: true;
        add: textoBitacora withConstraints: [ :cons | cons height: 180 ].! !

!SDRApp methodsFor: 'initialization' stamp: '2025-11-30T15:23:20.488-03:00' prior: 0!
initializePresenters
    entradaFilas     := self newTextInput.  entradaFilas text: '10'.
    entradaColumnas  := self newTextInput.  entradaColumnas text: '10'.
    entradaSemilla   := self newTextInput.  entradaSemilla text: '12345'.
    entradaDensidad  := self newTextInput.  entradaDensidad text: '0.15'.

    botonGenerar   := self newButton label: 'Generar tablero'.
    botonColocarA  := self newButton label: 'Colocar J1'.
    botonColocarB  := self newButton label: 'Colocar J2'.
    botonPaso      := self newButton label: 'Paso'.
    botonReiniciar := self newButton label: 'Reiniciar'.
    botonMenu      := self newButton label: 'Menú'.

    etiquetaEstado := self newLabel label: 'Listo'.

    textoBitacora := self newText.
    textoBitacora beNotEditable.

    panelTablero := SpPresenter new.
    panelTablero layout: (SpBoxLayout newTopToBottom spacing: 1).

    botones := #().
    modoColocacion := nil.

    self initializeLayout.
    self connectPresenters.! !

!SDRApp methodsFor: 'initialization' stamp: '2025-11-30T15:23:20.49-03:00' prior: 0!
initializeWindow: aWindow
    aWindow
        title: 'Sistema Dinámico Repulsor (TPI)';
        initialExtent: 1050@650.
! !

!SDRApp methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.492-03:00' prior: 0!
marcadorEnFila: fila columna: columna

    | marcas |
    juego ifNil: [ ^ '' ].

    marcas := ''.
    juego jugadores withIndexDo: [:jug :idx |
        ((jug activo) and: [ jug fila = fila and: [ jug columna = columna ] ]) ifTrue: [
            | inicial |
            (jug nombre isNil or: [ jug nombre isEmpty ])
                ifTrue: [  "fallback a A/B si no hay nombre cargado (por si abrís SDRApp directo)"
                    inicial := idx = 1
                        ifTrue: [ 'A' ]
                        ifFalse: [ 'B' ] ]
                ifFalse: [
                    inicial := jug nombre first asUppercase asString ].
            marcas := marcas , inicial ] ].

    ^ marcas! !

!SDRApp methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.493-03:00' prior: 0!
mostrarVictoria: msg
    UIManager default inform: msg.
! !

!SDRApp methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.495-03:00' prior: 0!
refrescarBotonFila: i columna: j
    | b |
    b := (botones at: i) at: j.
    b label: (self etiquetaParaCasillaFila: i columna: j)! !

!SDRApp methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.497-03:00' prior: 0!
refrescarTablero

    | f c |
	 juego ifNil: [ ^ self ].
    f := juego tablero filas.
    c := juego tablero columnas.
    1 to: f do: [:i |
        1 to: c do: [:j |
            | b |
            b := (botones at: i) at: j.
            b label: (self etiquetaParaCasillaFila: i columna: j) ] ].
! !

!SDRApp methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.499-03:00' prior: 0!
reiniciar
    | pantallaConfig |
    pantallaConfig := PantallaConfigMapaPresenter new.
    pantallaConfig
        configurarConNombres: nombreJugador1
        inicial1: inicialJugador1
        nombre2: nombreJugador2
        inicial2: inicialJugador2.

    owner ifNotNil: [ owner close ].
    pantallaConfig open.! !

!SDRApp methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.501-03:00' prior: 0!
resaltarJugadores
    | a b |
    a := juego jugadores first.
    b := juego jugadores second.
    etiquetaEstado label:
        'A: (' , (a fila ifNil: ['-']) printString , ',' , (a columna ifNil: ['-']) printString , ')  '
        , 'B: (' , (b fila ifNil: ['-']) printString , ',' , (b columna ifNil: ['-']) printString , ')'! !

!SDRApp methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.502-03:00' prior: 0!
volverAlMenu
    | pantallaInicio |
    pantallaInicio := PantallaInicioPresenter new.
    owner ifNotNil: [ owner close ].
    pantallaInicio open.! !

!SDRCasilla methodsFor: 'accessing' stamp: '2025-11-30T15:23:20.504-03:00' prior: 0!
esDoble
    ^ esDoble! !

!SDRCasilla methodsFor: 'accessing' stamp: '2025-11-30T15:23:20.506-03:00' prior: 0!
flecha
    ^ flecha! !

!SDRCasilla methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.507-03:00' prior: 0!
flechaComoCaracter
    ^ (Dictionary new
        at: #arriba   put: '↑';
        at: #derecha  put: '→';
        at: #abajo    put: '↓';
        at: #izquierda put: '←';
        yourself) at: flecha ifAbsent: [ '?' ].
! !

!SDRCasilla methodsFor: 'initialization' stamp: '2025-11-30T15:23:20.508-03:00' prior: 0!
initializeConFlecha: unaDireccion esDoble: unBooleano
    flecha := unaDireccion.   "Símbolos: #arriba #derecha #abajo #izquierda"
    esDoble := unBooleano! !

!SDRCasilla methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.51-03:00' prior: 0!
pasos
    ^ esDoble ifTrue: [ 2 ] ifFalse: [ 1 ]! !

!SDRCasilla methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.512-03:00' prior: 0!
rotarDerecha
    "gira 90°: arriba→derecha→abajo→izquierda→arriba"
    | mapa |
    mapa := IdentityDictionary newFromPairs:
        #(#arriba #derecha  #derecha #abajo  #abajo #izquierda  #izquierda #arriba).
    flecha := mapa at: flecha ifAbsent: [ #arriba ].
! !

!SDRJuego class methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.514-03:00' prior: 0!
conTablero: unTablero
    ^ self new
        tablero: unTablero;
        yourself! !

!SDRJuego methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.515-03:00' prior: 0!
alternarTurno
    indiceTurno := (indiceTurno = 1 ifTrue: [ 2 ] ifFalse: [ 1 ])! !

!SDRJuego methodsFor: 'accessing' stamp: '2025-11-30T15:23:20.517-03:00' prior: 0!
ganador
    ^ ganador ifNotNil: [ ganador nombre ] ifNil: [ nil ]! !

!SDRJuego methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.519-03:00' prior: 0!
jugadorActual ^ jugadores at: indiceTurno! !

!SDRJuego methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.521-03:00' prior: 0!
jugadorActualNombreCorto
    ^ self nombreCortoDe: self jugadorActual! !

!SDRJuego methodsFor: 'accessing' stamp: '2025-11-30T15:23:20.522-03:00' prior: 0!
jugadores ^ jugadores! !

!SDRJuego methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.525-03:00' prior: 0!
listoParaIniciar
    ^ (jugadores first fila notNil) and: [ (jugadores second fila notNil) ]! !

!SDRJuego methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.526-03:00' prior: 0!
nombreCortoDe: unJugador

    "Si no tiene nombre, uso A/B como fallback (por si se abre SDRApp directo)"
    (unJugador nombre isNil or: [ unJugador nombre isEmpty ]) ifTrue: [
        ^ (unJugador == jugadores first
                ifTrue: [ 'A' ]
                ifFalse: [ 'B' ]) ].

    "Si tiene nombre, uso la inicial mayúscula"
    ^ unJugador nombre first asUppercase asString! !

!SDRJuego methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.531-03:00' prior: 0!
otroJugador ^ jugadores at: (indiceTurno = 1 ifTrue: [2] ifFalse: [1])! !

!SDRJuego methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.532-03:00' prior: 0!
paso
    "Devuelve una descripción del movimiento."
    | j i c pasos destino texto filaDestino colDestino inicio |

    terminado ifTrue: [ ^ 'Juego terminado' ].

    j := self jugadorActual.
    i := j fila.
    c := j columna.

    (tablero enRangoFila: i columna: c) ifFalse: [
        terminado := true.  ganador := self otroJugador.
        j activo: false.
        ^ 'Salió del tablero — Ganó ' , (self nombreCortoDe: ganador) ].

    (tablero apuntaAfueraEnFila: i columna: c) ifTrue: [
        terminado := true.  ganador := self otroJugador.
        j activo: false.
        ^ 'Salió del tablero — Ganó ' , (self nombreCortoDe: ganador) ].

    pasos := (tablero casillaEnFila: i columna: c) pasos.
    destino := tablero siguienteDesdeFila: i columna: c pasos: pasos.

    "Rotar solo la casilla de partida"
    (tablero casillaEnFila: i columna: c) rotarDerecha.

    (tablero enRangoFila: destino y columna: destino x)
        ifFalse: [
            terminado := true. ganador := self otroJugador. j activo: false.
            ^ 'Salió del tablero — Ganó ' , (self nombreCortoDe: ganador) ].

    "mueve"
    j posicion: destino.

    filaDestino := destino y.
    colDestino  := destino x.
    inicio := '(' , i asString , ',' , c asString , ')'.
    texto  := (self jugadorActualNombreCorto) , ' de ' , inicio , ' → (' , filaDestino asString , ',' , colDestino asString , ')'.

    "Cambiar turno"
    self alternarTurno.

    ^ texto
! !

!SDRJuego methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.534-03:00' prior: 0!
ponerJugador: unNombre enFila: i columna: j
    | jug |
    jug := (unNombre = 'A')
        ifTrue: [ jugadores first ]
        ifFalse: [ jugadores second ].
    jug activo: true.
    jug posicion: (j @ i).
! !

!SDRJuego methodsFor: 'accessing' stamp: '2025-11-30T15:23:20.535-03:00' prior: 0!
tablero ^ tablero! !

!SDRJuego methodsFor: 'accessing' stamp: '2025-11-30T15:23:20.537-03:00' prior: 0!
tablero: t
    tablero := t.
    jugadores := { (SDRJugador new nombre: 'A'; activo: false; yourself).
                   (SDRJugador new nombre: 'B'; activo: false; yourself) }.
    indiceTurno := 1.
    terminado := false.
    ganador := nil! !

!SDRJuego methodsFor: 'accessing' stamp: '2025-11-30T15:23:20.538-03:00' prior: 0!
terminado ^ terminado! !

!SDRJugador methodsFor: 'accessing' stamp: '2025-11-30T15:23:20.54-03:00' prior: 0!
activo
    ^ activo ifNil: [ true ].! !

!SDRJugador methodsFor: 'accessing' stamp: '2025-11-30T15:23:20.542-03:00' prior: 0!
activo: unBool
    activo := unBool! !

!SDRJugador methodsFor: 'accessing' stamp: '2025-11-30T15:23:20.543-03:00' prior: 0!
columna ^ columna! !

!SDRJugador methodsFor: 'accessing' stamp: '2025-11-30T15:23:20.544-03:00' prior: 0!
fila ^ fila! !

!SDRJugador methodsFor: 'initialization' stamp: '2025-11-30T15:23:20.546-03:00' prior: 0!
initialize
    super initialize.
    activo := true.! !

!SDRJugador methodsFor: 'accessing' stamp: '2025-11-30T15:23:20.547-03:00' prior: 0!
nombre ^ nombre! !

!SDRJugador methodsFor: 'accessing' stamp: '2025-11-30T15:23:20.549-03:00' prior: 0!
nombre: unNombre
    nombre := unNombre! !

!SDRJugador methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.55-03:00' prior: 0!
posicion
    ^ columna @ fila.! !

!SDRJugador methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.552-03:00' prior: 0!
posicion: unPoint
    fila := unPoint y asInteger.
    columna := unPoint x asInteger.! !

!SDRTablero class methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.553-03:00' prior: 0!
desdeSemilla: unaSemilla filas: f columnas: c densidadDobles: densidad
    | rng direcciones t filas columnas densidadNormalizada |
    "Normalizar entradas"
    filas := (f asInteger max: 1).
    columnas := (c asInteger max: 1).
    densidadNormalizada := ((densidad asNumber min: 1.0) max: 0.0).

    direcciones := #(arriba derecha abajo izquierda).
    rng := Random new seed: unaSemilla.

    t := self new.
    t inicializarFilas: filas columnas: columnas.

    1 to: filas do: [:i |
        1 to: columnas do: [:j |
            | idx dir esDoble |
            "ENTERO 1..direcciones size"
            idx := (rng nextInteger: direcciones size) asInteger.
            dir := direcciones at: idx.

            "Casilla doble con probabilidad 'densidadNormalizada'"
            esDoble := (rng next < densidadNormalizada).

            t enFila: i columna: j ponerCasilla:
                (SDRCasilla new
                    initializeConFlecha: dir
                    esDoble: esDoble;
                    yourself) ] ].
    ^ t
! !

!SDRTablero methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.555-03:00' prior: 0!
apuntaAfueraEnFila: i columna: j
    | c |
    c := self casillaEnFila: i columna: j.
    ^ ((i = 1 and: [ c flecha = #arriba ])
        or: [ i = filas and: [ c flecha = #abajo ] ])
        or: [ (j = 1 and: [ c flecha = #izquierda ])
        or: [ j = columnas and: [ c flecha = #derecha ] ] ]
! !

!SDRTablero methodsFor: 'accessing' stamp: '2025-11-30T15:23:20.556-03:00' prior: 0!
casillaEnFila: i columna: j
    ^ (casillas at: i asInteger) at: j asInteger
! !

!SDRTablero methodsFor: 'accessing' stamp: '2025-11-30T15:23:20.558-03:00' prior: 0!
columnas ^ columnas! !

!SDRTablero methodsFor: 'accessing' stamp: '2025-11-30T15:23:20.56-03:00' prior: 0!
enFila: i columna: j ponerCasilla: unaCasilla
    (casillas at: i asInteger) at: j asInteger put: unaCasilla
! !

!SDRTablero methodsFor: 'accessing' stamp: '2025-11-30T15:23:20.561-03:00' prior: 0!
enRangoFila: i columna: j
    ^ (i between: 1 and: filas)
        and: [ j between: 1 and: columnas ]
! !

!SDRTablero methodsFor: 'accessing' stamp: '2025-11-30T15:23:20.563-03:00' prior: 0!
filas ^ filas! !

!SDRTablero methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.564-03:00' prior: 0!
inicializarFilas: f columnas: c
    filas := f.
    columnas := c.
    casillas := Array new: filas.
    1 to: filas do: [:i |
        casillas at: i put: (Array new: columnas) ].
! !

!SDRTablero methodsFor: 'as yet unclassified' stamp: '2025-11-30T15:23:20.566-03:00' prior: 0!
siguienteDesdeFila: i columna: j pasos: n
    | cas di dj nuevaFila nuevaCol |
    cas := self casillaEnFila: i columna: j.

    di := 0. dj := 0.
    cas flecha = #arriba    ifTrue: [ di := -1 ].
    cas flecha = #abajo     ifTrue: [ di :=  1 ].
    cas flecha = #izquierda ifTrue: [ dj := -1 ].
    cas flecha = #derecha   ifTrue: [ dj :=  1 ].

    nuevaFila := i asInteger + (di * n).
    nuevaCol  := j asInteger + (dj * n).
    ^ nuevaCol @ nuevaFila
! !
SDRJugador initialize!