import pytest

from partida import Partida


def test_una_partida_valida_conserva_sus_datos():
    partida = Partida.desde_texto("Lucía", "4200", "610")
    assert partida == Partida("Lucía", 4200, 610)


def test_los_puntos_de_texto_se_convierten_en_numero():
    assert Partida.desde_texto("Hugo", "7350", "900").puntos == 7350


@pytest.mark.parametrize("puntos", ["0", "9999"])
def test_los_limites_de_los_puntos_son_validos(puntos):
    assert Partida.desde_texto("Nerea", puntos, "450").puntos == int(puntos)


@pytest.mark.parametrize("puntos", ["-20", "10000", "abc", ""])
def test_puntos_que_no_cumplen_las_normas(puntos):
    with pytest.raises(ValueError):
        Partida.desde_texto("Zoe", puntos, "300")


@pytest.mark.parametrize("duracion", ["0", "-5", "diez"])
def test_duraciones_que_no_cumplen_las_normas(duracion):
    with pytest.raises(ValueError):
        Partida.desde_texto("Raúl", "6600", duracion)


@pytest.mark.parametrize("jugador", ["", "   "])
def test_el_nombre_no_puede_estar_vacio(jugador):
    with pytest.raises(ValueError):
        Partida.desde_texto(jugador, "6600", "820")
