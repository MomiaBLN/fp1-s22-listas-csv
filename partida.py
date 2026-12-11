from dataclasses import dataclass


@dataclass(frozen=True)
class Partida:
    """Una partida terminada: quién jugó, cuántos puntos hizo y cuánto duró."""

    jugador: str   # nombre de quien juega
    puntos: int    # número entero
    duracion: int  # en segundos

    @classmethod
    def desde_texto(cls, jugador: str, puntos: str, duracion: str) -> "Partida":
        """Convierte lo dictado (texto) en una Partida. Lanza ValueError si no cumple las normas."""
        raise NotImplementedError("Paso 4: comportamiento")
