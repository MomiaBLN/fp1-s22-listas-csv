from almacen import AlmacenCsv
from dictado import PARTIDAS_DICTADAS
from partida import Partida
from registro import Registro

PARTIDAS = [
    Partida("Lucía", 4200, 610),
    Partida("Íñigo", 9100, 1200),
    Partida("Hugo", 7350, 900),
]


def lineas_de(ruta):
    return ruta.read_text(encoding="utf-8").splitlines()


def test_la_primera_linea_es_la_cabecera(tmp_path):
    ruta = tmp_path / "mis_partidas.csv"
    AlmacenCsv(str(ruta)).guardar(PARTIDAS)
    assert lineas_de(ruta)[0] == "jugador;puntos;duracion"


def test_una_linea_por_partida_separada_por_punto_y_coma(tmp_path):
    ruta = tmp_path / "mis_partidas.csv"
    AlmacenCsv(str(ruta)).guardar(PARTIDAS)
    assert lineas_de(ruta)[1:] == ["Lucía;4200;610", "Íñigo;9100;1200", "Hugo;7350;900"]


def test_el_archivo_esta_en_utf8(tmp_path):
    ruta = tmp_path / "mis_partidas.csv"
    AlmacenCsv(str(ruta)).guardar(PARTIDAS)
    assert "Íñigo".encode("utf-8") in ruta.read_bytes()


def test_sin_partidas_solo_queda_la_cabecera(tmp_path):
    ruta = tmp_path / "mis_partidas.csv"
    AlmacenCsv(str(ruta)).guardar([])
    assert lineas_de(ruta) == ["jugador;puntos;duracion"]


def test_guardar_otra_vez_sustituye_lo_anterior(tmp_path):
    ruta = tmp_path / "mis_partidas.csv"
    almacen = AlmacenCsv(str(ruta))
    almacen.guardar(PARTIDAS)
    almacen.guardar(PARTIDAS[:1])
    assert len(lineas_de(ruta)) == 2


def test_el_dictado_completo_deja_9_lineas(tmp_path):
    ruta = tmp_path / "mis_partidas.csv"
    registro = Registro(AlmacenCsv(str(ruta)))
    for jugador, puntos, duracion in PARTIDAS_DICTADAS:
        registro.registrar(jugador, puntos, duracion)
    registro.cerrar()
    assert len(lineas_de(ruta)) == 9
