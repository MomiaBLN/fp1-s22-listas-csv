from almacen import AlmacenCsv
from dictado import PARTIDAS_DICTADAS
from registro import Registro

RUTA = "mis_partidas.csv"


def main():
    registro = Registro(AlmacenCsv(RUTA))
    registro.abrir()  # recupera lo que se guardó la última vez

    if len(registro) > 0:
        print(f"Recuperadas de {RUTA}: {len(registro)} partidas")
    else:
        print("No había partidas guardadas: se registra el dictado")
        for jugador, puntos, duracion in PARTIDAS_DICTADAS:
            if not registro.registrar(jugador, puntos, duracion):
                print(f"Descartada: {jugador} {puntos} {duracion}")

    print(f"\nPartidas en la lista: {len(registro)}")

    print("\nTop 3:")
    for posicion, partida in enumerate(registro.top(3), start=1):
        print(f"  {posicion}. {partida.jugador} {partida.puntos}")

    registro.cerrar()
    print(f"\nGuardado en {RUTA}. Ejecutadlo otra vez.")


if __name__ == "__main__":
    main()
