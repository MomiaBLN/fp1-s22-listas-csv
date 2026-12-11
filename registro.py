from almacen import Almacen
from partida import Partida


class Registro:
    """El registro de partidas: tiene muchas Partida (en una lista) y usa un Almacen para guardarlas."""

    def __init__(self, almacen: Almacen, guardar_cada_partida: bool = False):
        self._partidas: list[Partida] = []  # relación: un Registro TIENE 0..n partidas, en memoria
        self._almacen = almacen             # relación: un Registro USA un Almacen (cualquiera)
        self._guardar_cada_partida = guardar_cada_partida  # ¿cuándo se guarda? (Actividad 3)
        self.descartadas = 0

    def __len__(self) -> int:
        """Cuántas partidas válidas hay en la lista."""
        return len(self._partidas)

    def registrar(self, jugador: str, puntos: str, duracion: str) -> bool:
        """Valida lo dictado y lo añade solo si cumple las normas. Devuelve si se ha añadido."""
        try:
            partida = Partida.desde_texto(jugador, puntos, duracion)
        except ValueError:
            self.descartadas += 1  # no cumple las normas: se descarta y el programa sigue
            return False
        self._partidas.append(partida)
        if self._guardar_cada_partida:
            self._almacen.guardar(self._partidas)  # seguro si el programa se cuelga, pero escribe muchas veces
        return True

    def top(self, n: int = 3) -> list[Partida]:
        """Las n partidas con más puntos, de mayor a menor. En empate, la que llegó antes."""
        # sorted es estable: si dos partidas empatan, conserva el orden en que llegaron.
        return sorted(self._partidas, key=lambda p: p.puntos, reverse=True)[:n]

    def de_jugador(self, jugador: str) -> list[Partida]:
        """Las partidas de un jugador, en orden de llegada."""
        return [p for p in self._partidas if p.jugador == jugador]

    def abrir(self) -> None:
        """Al arrancar el programa: recupera las partidas guardadas en el almacén."""
        self._partidas = self._almacen.cargar()

    def cerrar(self) -> None:
        """Al salir del programa: guarda todas las partidas en el almacén (si no estaba ya guardado)."""
        if not self._guardar_cada_partida:
            self._almacen.guardar(self._partidas)
