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

    def guardar(self, partidas: list[Partida]) -> None:
        self.guardadas = list(partidas)  # una copia de cómo está la lista ahora


class AlmacenCsv(Almacen):
    """Guarda en un archivo CSV en disco. Sobrevive al cierre del programa."""

    CABECERA = "jugador;puntos;duracion"

    def __init__(self, ruta: str):
        self.ruta = ruta

    def guardar(self, partidas: list[Partida]) -> None:
        raise NotImplementedError("Paso 5: comportamiento (CSV)")
