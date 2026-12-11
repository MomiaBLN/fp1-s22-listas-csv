from dataclasses import dataclass

PUNTOS_MIN = 0
PUNTOS_MAX = 9999


@dataclass(frozen=True)
class Partida:
    """Una partida terminada: quién jugó, cuántos puntos hizo y cuánto duró."""

    jugador: str   # nombre de quien juega
    puntos: int    # entre 0 y 9999
    duracion: int  # en segundos, mayor que 0

    def __post_init__(self):
        # Normas (invariantes): una Partida que no las cumple no llega a existir.
        if not self.jugador.strip():
            raise ValueError("El nombre del jugador no puede estar vacío")
        if not PUNTOS_MIN <= self.puntos <= PUNTOS_MAX:
            raise ValueError(f"Los puntos deben estar entre {PUNTOS_MIN} y {PUNTOS_MAX}: {self.puntos}")
        if self.duracion <= 0:
            raise ValueError(f"La duración debe ser mayor que 0: {self.duracion}")

    @classmethod
    def desde_texto(cls, jugador: str, puntos: str, duracion: str) -> "Partida":
        """Convierte lo dictado (texto) en una Partida. Lanza ValueError si no cumple las normas."""
        # int("abc") ya lanza ValueError: el texto que no es un número tampoco pasa.
        return cls(jugador.strip(), int(puntos), int(duracion))
