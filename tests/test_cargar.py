from almacen import AlmacenCsv
from dictado import PARTIDAS_DICTADAS
from registro import Registro


def test_si_no_hay_archivo_se_carga_una_lista_vacia(tmp_path):
    assert AlmacenCsv(str(tmp_path / "no_existe.csv")).cargar() == []


def test_ida_y_vuelta_lo_que_se_guarda_es_lo_que_se_carga(tmp_path):
    ruta = str(tmp_path / "mis_partidas.csv")
    registro = Registro(AlmacenCsv(ruta))
    for fila in PARTIDAS_DICTADAS:
        registro.registrar(*fila)
    registro.cerrar()

    otra_vez = Registro(AlmacenCsv(ruta))  # «cerrar y volver a abrir el programa»
    otra_vez.abrir()
    assert len(otra_vez) == 8
    assert [p.jugador for p in otra_vez.top(3)] == ["Íñigo", "Begoña", "Zoe"]
