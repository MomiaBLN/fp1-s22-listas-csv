from abc import ABC, abstractmethod

from partida import Partida


class Almacen(ABC):
    """Interfaz: el sitio donde se guardan las partidas. Dice QUÉ hace, no CÓMO."""

    @abstractmethod
    def guardar(self, partidas: list[Partida]) -> None:
        """Guarda todas las partidas, sustituyendo lo que hubiera antes."""


class AlmacenEnMemoria(Almacen):
    """Guarda en una lista del propio programa (RAM). Al cerrar el programa, se pierde."""

    def __init__(self):
        self.guardadas: list[Partida] = []
        self.escrituras = 0  # cuántas veces se ha guardado: el coste

    def guardar(self, partidas: list[Partida]) -> None:
        self.guardadas = list(partidas)  # una copia de cómo está la lista ahora
        self.escrituras += 1


class AlmacenCsv(Almacen):
    """Guarda en un archivo CSV en disco. Sobrevive al cierre del programa."""

    CABECERA = "jugador;puntos;duracion"

    def __init__(self, ruta: str):
        self.ruta = ruta
        self.escrituras = 0  # cuántas veces se ha escrito el archivo: el coste

    def guardar(self, partidas: list[Partida]) -> None:
        # "w": se crea el archivo o se sustituye entero. UTF-8 para que «Íñigo» se lea igual en todas partes.
        with open(self.ruta, "w", encoding="utf-8", newline="") as archivo:
            archivo.write(self.CABECERA + "\n")
            for p in partidas:
                archivo.write(f"{p.jugador};{p.puntos};{p.duracion}\n")
        # al salir del "with", el archivo se cierra y los datos quedan en disco
        self.escrituras += 1
