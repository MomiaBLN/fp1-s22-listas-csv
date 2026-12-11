import os
from abc import ABC, abstractmethod

from partida import Partida


class Almacen(ABC):
    """Interfaz: el sitio donde se guardan las partidas. Dice QUÉ hace, no CÓMO."""

    @abstractmethod
    def guardar(self, partidas: list[Partida]) -> None:
        """Guarda todas las partidas, sustituyendo lo que hubiera antes."""

    @abstractmethod
    def cargar(self) -> list[Partida]:
        """Devuelve las partidas guardadas. Si no hay nada guardado, una lista vacía."""


class AlmacenEnMemoria(Almacen):
    """Guarda en una lista del propio programa (RAM). Al cerrar el programa, se pierde."""

    def __init__(self):
        self.guardadas: list[Partida] = []
        self.escrituras = 0  # cuántas veces se ha guardado: el coste

    def guardar(self, partidas: list[Partida]) -> None:
        self.guardadas = list(partidas)  # una copia de cómo está la lista ahora
        self.escrituras += 1

    def cargar(self) -> list[Partida]:
        return list(self.guardadas)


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

    def cargar(self) -> list[Partida]:
        if not os.path.exists(self.ruta):
            return []  # primera vez: todavía no hay nada guardado
        partidas = []
        with open(self.ruta, encoding="utf-8") as archivo:
            next(archivo)  # saltar la cabecera
            for linea in archivo:
                jugador, puntos, duracion = linea.rstrip("\n").split(";")
                partidas.append(Partida.desde_texto(jugador, puntos, duracion))
        # ¿y si una línea está mal? Eso es la sesión 23
        return partidas
