"""Actividad 3: ¿cuánto cuesta guardar? Cuánto ocupa el archivo y cuándo se escribe."""

import os
import time

from almacen import AlmacenCsv
from dictado import PARTIDAS_DICTADAS
from registro import Registro

RUTA = "mis_partidas.csv"


def cuanto_ocupa():
    registro = Registro(AlmacenCsv(RUTA))
    for fila in PARTIDAS_DICTADAS:
        registro.registrar(*fila)
    registro.cerrar()

    print(f"1. Cuánto ocupa {RUTA}: {os.path.getsize(RUTA)} bytes\n")
    for nombre in ("Hugo", "Zoe", "Lucía", "Íñigo", "Begoña"):
        print(f"   {nombre:<7} {len(nombre)} letras -> {len(nombre.encode('utf-8'))} bytes en UTF-8")


def cuando_se_guarda(n_partidas):
    ruta = "prueba_coste.csv"
    print(f"\n2. Cuándo se guarda ({n_partidas} partidas)\n")
    for cada_partida, nombre in ((False, "al salir"), (True, "cada partida")):
        almacen = AlmacenCsv(ruta)
        registro = Registro(almacen, guardar_cada_partida=cada_partida)
        inicio = time.perf_counter()
        for i in range(n_partidas):
            registro.registrar(f"Jugador{i}", str(i % 10000), "60")
        registro.cerrar()
        milisegundos = (time.perf_counter() - inicio) * 1000
        print(f"   {nombre:<13} {almacen.escrituras:>5} escrituras en disco  {milisegundos:9.1f} ms")
    os.remove(ruta)


if __name__ == "__main__":
    cuanto_ocupa()
    cuando_se_guarda(8)
    cuando_se_guarda(2000)
