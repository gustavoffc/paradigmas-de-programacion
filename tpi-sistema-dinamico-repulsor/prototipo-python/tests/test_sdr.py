import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from sdr import Casilla, Juego, Jugador, Tablero  # noqa: E402


def tablero_fijo(flechas, dobles=()):
    t = Tablero(len(flechas), len(flechas[0]), semilla=0)
    t.casillas = [[Casilla(f, (i, j) in dobles) for j, f in enumerate(fila)] for i, fila in enumerate(flechas)]
    return t


def test_rotacion_horaria():
    c = Casilla("N")
    for esperado in ["E", "S", "O", "N"]:
        c.rotar()
        assert c.flecha == esperado


def test_mismo_tablero_con_misma_semilla():
    a, b = Tablero(8, 8, semilla=42), Tablero(8, 8, semilla=42)
    assert [[(c.flecha, c.es_doble) for c in f] for f in a.casillas] == [[(c.flecha, c.es_doble) for c in f] for f in b.casillas]


def test_jugada_mueve_rota_y_pasa_el_turno():
    t = tablero_fijo([["E", "S", "S"], ["N", "S", "O"], ["N", "N", "O"]])
    j = Juego(t, Jugador("A", 1, 1), Jugador("B", 0, 0))
    j.jugada()
    assert j.jugadores[0].posicion() == (2, 1)
    assert t.casillas[1][1].flecha == "O"  # la casilla de origen gira en sentido horario
    assert j.jugador_actual().nombre == "B"


def test_casilla_doble_avanza_dos():
    t = tablero_fijo([["E", "E", "E"], ["N", "N", "N"], ["N", "N", "N"]], dobles={(0, 0)})
    j = Juego(t, Jugador("A", 0, 0), Jugador("B", 2, 2))
    j.jugada()
    assert j.jugadores[0].posicion() == (0, 2)


def test_salir_del_tablero_termina_el_juego():
    t = tablero_fijo([["N", "N"], ["N", "N"]])
    j = Juego(t, Jugador("A", 0, 0), Jugador("B", 1, 1))
    j.jugada()
    assert j.terminado()
    assert j.ganador().nombre == "B"
