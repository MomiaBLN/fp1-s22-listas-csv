from almacen import AlmacenCsv
from dictado import PARTIDAS_DICTADAS
from registro import Registro

RUTA = "mis_partidas.csv"


def main():
    registro = Registro(AlmacenCsv(RUTA))  # el único cambio: otro Almacen, el Registro no se entera

    for jugador, puntos, duracion in PARTIDAS_DICTADAS:
        if not registro.registrar(jugador, puntos, duracion):
            print(f"Descartada: {jugador} {puntos} {duracion}")

    print(f"\nPartidas en la lista: {len(registro)} (descartadas: {registro.descartadas})")

    print("\nTop 3:")
    for posicion, partida in enumerate(registro.top(3), start=1):
        print(f"  {posicion}. {partida.jugador} {partida.puntos}")

    print("\nPartidas de Lucía:", [p.puntos for p in registro.de_jugador("Lucía")])

    registro.cerrar()
    print(f"\nGuardado en {RUTA}")


if __name__ == "__main__":
    main()
