# Sistema Dinámico Repulsor (SDR) · Pharo 14

Juego por turnos para dos jugadores sobre un tablero de casillas con flechas. En su turno, cada jugador avanza
en la dirección de la flecha de su casilla (dos lugares si la casilla es *doble*) y, al irse, esa flecha **gira 90°
en sentido horario**. El tablero cambia con cada jugada. Pierde el primero que sale del tablero.

Trabajo práctico integrador de *Paradigmas de Programación* (UTN FRRe, 2025). Equipo de 4 integrantes; mi rol
en el equipo fue de **programador**.

## Contenido

| Archivo | Qué es |
|---|---|
| `SDR-Pharo14.st` | Código fuente exportado de Pharo 14 (paquete `TPI-SDR`) |
| `prototipo-python/sdr.py` | Prototipo previo en Python + Tkinter, que usamos para validar las reglas y la interfaz antes de pasar a Smalltalk |
| `paper-sistema-dinamico-repulsor.pdf` | Paper del trabajo, con los datos personales censurados |

## Diseño (Pharo)

- **Modelo:** `SDRCasilla` (flecha y si es doble), `SDRTablero` (grilla y vecindad), `SDRJugador` (posición y estado)
  y `SDRJuego` (turnos, movimiento, fin de partida y ganador).
- **Interfaz con Spec 2:** una pantalla por presenter (`PantallaInicioPresenter`, `PantallaNombresPresenter`,
  `PantallaConfigMapaPresenter`, `PantallaReglasPresenter`) y `SDRApp`, que dibuja el tablero y la bitácora de jugadas.
- El tablero se genera a partir de una **semilla**, así una partida se puede repetir, y con una densidad
  configurable de casillas dobles.

### Cargarlo en Pharo

1. Abrir una imagen de Pharo 14.
2. Arrastrar `SDR-Pharo14.st` sobre la ventana y elegir *File in entire file*, o desde un Playground:
   `'SDR-Pharo14.st' asFileReference fileIn.`
3. Ejecutar en un Playground: `PantallaInicioPresenter abrir.`

### Prototipo en Python

```bash
cd prototipo-python
python sdr.py          # interfaz Tkinter
pytest -q              # reglas: rotación, casillas dobles, turnos, salida del tablero
```
