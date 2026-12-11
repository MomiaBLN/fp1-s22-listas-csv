from dataclasses import dataclass


@dataclass(frozen=True)
class Partida:
    """Una partida terminada: quién jugó, cuántos puntos hizo y cuánto duró."""

    jugador: str   # nombre de quien juega
    puntos: int    # número entero
    duracion: int  # en segundos
