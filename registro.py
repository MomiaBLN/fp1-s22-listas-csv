from almacen import Almacen
from partida import Partida


class Registro:
    """El registro de partidas: tiene muchas Partida (en una lista) y usa un Almacen para guardarlas."""

    def __init__(self, almacen: Almacen):
        self._partidas: list[Partida] = []  # relación: un Registro TIENE 0..n partidas, en memoria
        self._almacen = almacen             # relación: un Registro USA un Almacen (cualquiera)
        self.descartadas = 0

    def __len__(self) -> int:
        """Cuántas partidas válidas hay en la lista."""
        raise NotImplementedError("Paso 4: comportamiento")

    def registrar(self, jugador: str, puntos: str, duracion: str) -> bool:
        """Valida lo dictado y lo añade solo si cumple las normas. Devuelve si se ha añadido."""
        raise NotImplementedError("Paso 4: comportamiento")

    def top(self, n: int = 3) -> list[Partida]:
        """Las n partidas con más puntos, de mayor a menor. En empate, la que llegó antes."""
        raise NotImplementedError("Paso 4: comportamiento")

    def de_jugador(self, jugador: str) -> list[Partida]:
        """Las partidas de un jugador, en orden de llegada."""
        raise NotImplementedError("Paso 4: comportamiento")

    def cerrar(self) -> None:
        """Al salir del programa: guarda todas las partidas en el almacén."""
        raise NotImplementedError("Paso 4: comportamiento")
