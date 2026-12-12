"""
Sistema Dinámico Repulsor
-------------------------
Intento de SDR por medio de
Python para probar las clases
y como manejar las flechas en
el tablero, y tambien intentamos
armar la interfaz (en este caso
con Tkinter).
"""

from __future__ import annotations
import tkinter as tk
from tkinter import ttk, messagebox
from dataclasses import dataclass
import random
from typing import List, Tuple, Optional

# -------------------- Lógica del juego --------------------

DIRECCIONES = ('N', 'E', 'S', 'O')  # Norte, Este, Sur, Oeste
ROTACION_HORARIA = {'N': 'E', 'E': 'S', 'S': 'O', 'O': 'N'}
DELTA = {'N': (-1, 0), 'E': (0, 1), 'S': (1, 0), 'O': (0, -1)}
SIMBOLO = {'N': '↑', 'E': '→', 'S': '↓', 'O': '←'}

@dataclass
class Casilla:
    flecha: str  # 'Norte','Este','Sur','Oeste', o sea en el sentido del reloj
    es_doble: bool = False

    def rotar(self) -> None:
        self.flecha = ROTACION_HORARIA[self.flecha]

    def pasos(self) -> int:
        return 2 if self.es_doble else 1


class Tablero:
    def __init__(self, filas: int = 8, columnas: int = 8,
                 semilla: Optional[int] = None, densidad_dobles: float = 0.15) -> None:
        if semilla is not None:
            random.seed(semilla)
        self.filas = filas
        self.columnas = columnas
        self.casillas: List[List[Casilla]] = []
        for _ in range(filas):
            fila = []
            for _c in range(columnas):
                flecha = random.choice(DIRECCIONES)
                es_doble = random.random() < densidad_dobles
                fila.append(Casilla(flecha=flecha, es_doble=es_doble))
            self.casillas.append(fila)

    def en_rango(self, f: int, c: int) -> bool:
        return 0 <= f < self.filas and 0 <= c < self.columnas

    def es_borde(self, f: int, c: int) -> bool:
        return f == 0 or c == 0 or f == self.filas - 1 or c == self.columnas - 1

    def flecha_apunta_fuera(self, f: int, c: int) -> bool:
        dir = self.casillas[f][c].flecha
        df, dc = DELTA[dir]
        return not self.en_rango(f + df, c + dc)


class Jugador:
    def __init__(self, nombre: str, fila: int, columna: int) -> None:
        self.nombre = nombre  # Los jugadores se representan con "A" o "B"
        self.fila = fila
        self.columna = columna
        self.activo = True

    def posicion(self) -> Tuple[int, int]:
        return (self.fila, self.columna)


class Juego:
    def __init__(self, tablero: Tablero, jugador1: Jugador, jugador2: Jugador) -> None:
        self.tablero = tablero
        self.jugadores: List[Jugador] = [jugador1, jugador2]
        self.turno = 0  # índice del jugador al que le toca
        self.historial: List[str] = []

    def jugador_actual(self) -> Jugador:
        return self.jugadores[self.turno]

    def alternar_turno(self) -> None:
        self.turno = 1 - self.turno

    def jugada(self) -> None:
        j = self.jugador_actual()
        if not j.activo:
            return

        f0, c0 = j.fila, j.columna
        casilla_origen = self.tablero.casillas[f0][c0]
        dir = casilla_origen.flecha

        # Salida directa por borde
        if self.tablero.es_borde(f0, c0) and self.tablero.flecha_apunta_fuera(f0, c0):
            j.activo = False
            self.historial.append(
                f"{j.nombre} sale del tablero desde {f0,c0} (borde, flecha {dir})."
            )
            return  # NO se rota casilla al salir porque el juego ya termino

        pasos = casilla_origen.pasos()
        df, dc = DELTA[dir]
        f, c = f0, c0
        for i in range(pasos):
            f += df
            c += dc
            if not self.tablero.en_rango(f, c):
                j.activo = False
                self.historial.append(
                    f"{j.nombre} sale del tablero moviéndose desde {f0,c0} hacia {dir} (paso {i+1}/{pasos})."
                )
                return  # NO se rota casilla al salir porque el juego ya termino

        # Movimiento válido
        j.fila, j.columna = f, c
        casilla_origen.rotar()
        self.historial.append(
            f"{j.nombre} se movió de {f0,c0} a {f,c} (pasos={pasos}); la flecha en {f0,c0} ahora es {casilla_origen.flecha}."
        )
        self.alternar_turno()

    def terminado(self) -> bool:
        activos = [j for j in self.jugadores if j.activo]
        return len(activos) < 2

    def ganador(self) -> Optional[Jugador]:
        activos = [j for j in self.jugadores if j.activo]
        if len(activos) == 1:
            return activos[0]
        return None


# -------------------- Interfaz Tk --------------------

class AppTk(tk.Tk):
    def __init__(self) -> None:
        super().__init__()
        self.title("Sistema Dinámico Repulsor - Tkinter")
        self.resizable(False, False)

        # Estado
        self.tablero: Optional[Tablero] = None
        self.jugadorA: Optional[Jugador] = None
        self.jugadorB: Optional[Jugador] = None
        self.juego: Optional[Juego] = None
        self.colocando: Optional[str] = None  # "A" o "B"
        self.jugando_auto: bool = False
        self.retraso_ms: int = 400  # velocidad de juego automático

        # Parte de arriba (controles)
        marco_controles = ttk.Frame(self, padding=8)
        marco_controles.grid(row=0, column=0, sticky="ew")

        ttk.Label(marco_controles, text="Filas:").grid(row=0, column=0)
        self.var_filas = tk.StringVar(value="8")
        ttk.Entry(marco_controles, textvariable=self.var_filas, width=5).grid(row=0, column=1)

        ttk.Label(marco_controles, text="Columnas:").grid(row=0, column=2)
        self.var_columnas = tk.StringVar(value="8")
        ttk.Entry(marco_controles, textvariable=self.var_columnas, width=5).grid(row=0, column=3)

        ttk.Label(marco_controles, text="Densidad dobles (0-1):").grid(row=0, column=4)
        self.var_densidad = tk.StringVar(value="0.15")
        ttk.Entry(marco_controles, textvariable=self.var_densidad, width=6).grid(row=0, column=5)

        ttk.Label(marco_controles, text="Semilla:").grid(row=0, column=6)
        self.var_semilla = tk.StringVar(value="123")
        ttk.Entry(marco_controles, textvariable=self.var_semilla, width=7).grid(row=0, column=7)

        ttk.Button(marco_controles, text="Generar tablero", command=self.accion_generar).grid(row=0, column=8, padx=(8, 0))

        ttk.Separator(marco_controles, orient="horizontal").grid(row=1, column=0, columnspan=9, sticky="ew", pady=6)

        self.btn_colocarA = ttk.Button(marco_controles, text="Colocar A", command=lambda: self.comenzar_colocacion("A"))
        self.btn_colocarA.grid(row=2, column=0, columnspan=2, sticky="ew", pady=2)

        self.btn_colocarB = ttk.Button(marco_controles, text="Colocar B", command=lambda: self.comenzar_colocacion("B"))
        self.btn_colocarB.grid(row=2, column=2, columnspan=2, sticky="ew", pady=2)

        self.btn_iniciar = ttk.Button(marco_controles, text="Iniciar juego", command=self.iniciar_juego, state="disabled")
        self.btn_iniciar.grid(row=2, column=4, sticky="ew", padx=4)

        self.btn_paso = ttk.Button(marco_controles, text="Paso", command=self.paso, state="disabled")
        self.btn_paso.grid(row=2, column=5, sticky="ew")

        self.btn_jugar = ttk.Button(marco_controles, text="Jugar", command=self.jugar_auto, state="disabled")
        self.btn_jugar.grid(row=2, column=6, sticky="ew")

        self.btn_pausar = ttk.Button(marco_controles, text="Pausar", command=self.pausar, state="disabled")
        self.btn_pausar.grid(row=2, column=7, sticky="ew")

        self.btn_reiniciar = ttk.Button(marco_controles, text="Reiniciar", command=self.reiniciar_todo)
        self.btn_reiniciar.grid(row=2, column=8, sticky="ew")

        # Marco del tablero
        self.marco_tablero = ttk.Frame(self, padding=8)
        self.marco_tablero.grid(row=1, column=0)

        self.botones: List[List[tk.Button]] = []

        # Historial
        self.txt_historial = tk.Text(self, height=10, width=72, state="disabled")
        self.txt_historial.grid(row=2, column=0, padx=8, pady=(0,8))

        # Crear un tablero inicial por asi no aparece tan vacio
        self.accion_generar()

    # -------------------- Acciones de UI --------------------
    def accion_generar(self) -> None:
        try:
            filas = int(self.var_filas.get())
            columnas = int(self.var_columnas.get())
            densidad = float(self.var_densidad.get())
            semilla = int(self.var_semilla.get())
        except ValueError:
            messagebox.showerror("Error", "Parámetros inválidos.")
            return

        self.tablero = Tablero(filas=filas, columnas=columnas, semilla=semilla, densidad_dobles=densidad)
        self.jugadorA = None
        self.jugadorB = None
        self.juego = None
        self.colocando = None
        self.jugando_auto = False

        # reconstruir grilla de botones
        for fila in self.botones:
            for b in fila:
                b.destroy()
        self.botones = []

        for f in range(filas):
            fila_btn = []
            for c in range(columnas):
                b = tk.Button(self.marco_tablero, width=4, height=2, command=lambda ff=f, cc=c: self.click_celda(ff, cc))
                b.grid(row=f, column=c, padx=1, pady=1)
                fila_btn.append(b)
            self.botones.append(fila_btn)

        self.redibujar()
        self.actualizar_estado_botones()

        self.escribir_historial("Tablero generado. Coloque A y B.")

    def redibujar(self) -> None:
        if self.tablero is None:
            return
        filas, columnas = self.tablero.filas, self.tablero.columnas

        # Mapa de jugadores activos
        mapa_j = {}
        for j in (self.jugadorA, self.jugadorB):
            if j and j.activo:
                mapa_j[(j.fila, j.columna)] = j.nombre

        for f in range(filas):
            for c in range(columnas):
                cas = self.tablero.casillas[f][c]
                texto = SIMBOLO[cas.flecha] + ("•" if cas.es_doble else " ")
                if (f, c) in mapa_j:
                    # Mostrar jugador en primera línea y la flecha debajo
                    texto = f"{mapa_j[(f,c)]}\n{SIMBOLO[cas.flecha]}{'•' if cas.es_doble else ''}"
                self.botones[f][c].configure(text=texto)

    def comenzar_colocacion(self, quien: str) -> None:
        if self.tablero is None:
            return
        if self.juego is not None:
            messagebox.showwarning("Aviso", "El juego ya comenzó. Reinicie para recolocar jugadores.")
            return
        self.colocando = quien
        self.escribir_historial(f"Colocando jugador {quien}. Haga clic en una casilla.")

    def click_celda(self, f: int, c: int) -> None:
        if self.colocando is None:
            return
        if self.tablero is None:
            return

        if self.colocando == "A":
            self.jugadorA = Jugador("A", f, c)
            self.colocando = None
            self.escribir_historial(f"Jugador A colocado en {(f, c)}.")
        elif self.colocando == "B":
            self.jugadorB = Jugador("B", f, c)
            self.colocando = None
            self.escribir_historial(f"Jugador B colocado en {(f, c)}.")

        self.redibujar()
        self.actualizar_estado_botones()

    def iniciar_juego(self) -> None:
        if self.tablero is None or self.jugadorA is None or self.jugadorB is None:
            messagebox.showerror("Error", "Debe colocar A y B antes de iniciar.")
            return
        self.juego = Juego(self.tablero, self.jugadorA, self.jugadorB)
        self.escribir_historial("Juego iniciado. Turno de A.")
        self.actualizar_estado_botones()

    def paso(self) -> None:
        if self.juego is None:
            return
        self.juego.jugada()
        self.sincronizar_desde_juego()

    def jugar_auto(self) -> None:
        if self.juego is None:
            return
        self.jugando_auto = True
        self.btn_pausar.configure(state="normal")
        self.btn_jugar.configure(state="disabled")
        self.loop_auto()

    def loop_auto(self) -> None:
        if not self.jugando_auto:
            return
        if self.juego is None:
            return
        if not self.juego.terminado():
            self.juego.jugada()
            self.sincronizar_desde_juego()
            self.after(self.retraso_ms, self.loop_auto)

    def pausar(self) -> None:
        self.jugando_auto = False
        self.btn_jugar.configure(state="normal")
        self.btn_pausar.configure(state="disabled")

    def reiniciar_todo(self) -> None:
        self.jugando_auto = False
        self.juego = None
        self.jugadorA = None
        self.jugadorB = None
        self.colocando = None
        self.redibujar()
        self.actualizar_estado_botones()
        self.escribir_historial("Reiniciado. Coloque A y B o genere un tablero nuevo.")

    # -------------------- Utilidades de sincronización/UI --------------------
    def sincronizar_desde_juego(self) -> None:
        if self.juego is None:
            return
        # Copiar estado de jugadores (por si fueron eliminados)
        self.jugadorA = self.juego.jugadores[0]
        self.jugadorB = self.juego.jugadores[1]

        # Actualizar historial
        if self.juego.historial:
            self.escribir_historial(self.juego.historial[-1])

        # Redibujar tablero
        self.redibujar()

        # Terminado?
        if self.juego.terminado():
            self.jugando_auto = False
            ganador = self.juego.ganador()
            if ganador:
                messagebox.showinfo("Fin del juego", f"Ganó: {ganador.nombre}")
            else:
                messagebox.showinfo("Fin del juego", "Sin ganador.")
            self.actualizar_estado_botones()
        else:
            self.actualizar_estado_botones()

    def escribir_historial(self, texto: str) -> None:
        self.txt_historial.configure(state="normal")
        self.txt_historial.insert("end", texto + "\n")
        self.txt_historial.see("end")
        self.txt_historial.configure(state="disabled")

    def actualizar_estado_botones(self) -> None:
        # Iniciar está habilitado si hay tablero y ambos jugadores colocados y no hay juego en curso
        puede_iniciar = self.tablero is not None and self.jugadorA is not None and self.jugadorB is not None and self.juego is None
        self.btn_iniciar.configure(state="normal" if puede_iniciar else "disabled")

        en_partida = self.juego is not None and not self.juego.terminado()
        self.btn_paso.configure(state="normal" if en_partida else "disabled")
        self.btn_jugar.configure(state="normal" if en_partida and not self.jugando_auto else "disabled")
        self.btn_pausar.configure(state="normal" if en_partida and self.jugando_auto else "disabled")


if __name__ == "__main__":
    AppTk().mainloop()
