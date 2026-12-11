from almacen import AlmacenEnMemoria
from dictado import PARTIDAS_DICTADAS
from registro import Registro


def dictar(registro):
    for jugador, puntos, duracion in PARTIDAS_DICTADAS:
        registro.registrar(jugador, puntos, duracion)


def test_guardar_al_salir_escribe_una_sola_vez():
    almacen = AlmacenEnMemoria()
    registro = Registro(almacen)
    dictar(registro)
    assert almacen.escrituras == 0
    registro.cerrar()
    assert almacen.escrituras == 1


def test_guardar_al_salir_si_el_programa_se_cuelga_se_pierde_todo():
    almacen = AlmacenEnMemoria()
    dictar(Registro(almacen))  # nunca se llega a llamar a cerrar()
    assert almacen.guardadas == []


def test_guardar_cada_partida_escribe_una_vez_por_partida_valida():
    almacen = AlmacenEnMemoria()
    registro = Registro(almacen, guardar_cada_partida=True)
    dictar(registro)
    registro.cerrar()
    assert almacen.escrituras == 8


def test_guardar_cada_partida_si_el_programa_se_cuelga_no_se_pierde_nada():
    almacen = AlmacenEnMemoria()
    dictar(Registro(almacen, guardar_cada_partida=True))  # sin cerrar()
    assert len(almacen.guardadas) == 8
