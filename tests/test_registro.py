from almacen import AlmacenEnMemoria
from dictado import PARTIDAS_DICTADAS
from registro import Registro


def registro_con_el_dictado(almacen=None):
    registro = Registro(almacen or AlmacenEnMemoria())
    for jugador, puntos, duracion in PARTIDAS_DICTADAS:
        registro.registrar(jugador, puntos, duracion)
    return registro


def test_un_registro_nuevo_esta_vacio():
    assert len(Registro(AlmacenEnMemoria())) == 0


def test_registrar_una_partida_valida_la_anade():
    registro = Registro(AlmacenEnMemoria())
    assert registro.registrar("Lucía", "4200", "610") is True
    assert len(registro) == 1


def test_registrar_una_partida_invalida_la_descarta_sin_caerse():
    registro = Registro(AlmacenEnMemoria())
    assert registro.registrar("Zoe", "abc", "300") is False
    assert len(registro) == 0
    assert registro.descartadas == 1


def test_el_dictado_deja_8_partidas_y_2_descartadas():
    registro = registro_con_el_dictado()
    assert len(registro) == 8
    assert registro.descartadas == 2


def test_top_3_por_puntos_de_mayor_a_menor():
    top = registro_con_el_dictado().top(3)
    assert [(p.jugador, p.puntos) for p in top] == [("Íñigo", 9100), ("Begoña", 9100), ("Zoe", 8800)]


def test_en_empate_va_primero_la_que_llego_antes():
    registro = Registro(AlmacenEnMemoria())
    registro.registrar("Begoña", "9100", "700")
    registro.registrar("Íñigo", "9100", "1200")
    assert [p.jugador for p in registro.top(2)] == ["Begoña", "Íñigo"]


def test_top_con_menos_partidas_que_n_devuelve_las_que_hay():
    registro = Registro(AlmacenEnMemoria())
    registro.registrar("Hugo", "7350", "900")
    assert len(registro.top(3)) == 1


def test_partidas_de_un_jugador_en_orden_de_llegada():
    registro = registro_con_el_dictado()
    assert [p.puntos for p in registro.de_jugador("Lucía")] == [4200, 5100]
    assert [p.puntos for p in registro.de_jugador("Hugo")] == [7350]
    assert registro.de_jugador("Nadie") == []


def test_cerrar_guarda_todas_las_partidas_en_el_almacen():
    almacen = AlmacenEnMemoria()
    registro = registro_con_el_dictado(almacen)
    registro.cerrar()
    assert len(almacen.guardadas) == 8
