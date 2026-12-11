#!/bin/bash
# Construye las ramas de la sesión 22 a partir de main. Se ejecuta una vez.
set -euo pipefail
git switch -q main
git rm -q setup.sh
mkdir -p .devcontainer
cat > .devcontainer/devcontainer.json <<'FIN_ARCHIVO'
{
  "name": "FP1 · S22 · Listas en memoria y CSV",
  "image": "mcr.microsoft.com/devcontainers/python:3.12",
  "postCreateCommand": "pip install --quiet pytest",
  "customizations": {
    "vscode": {
      "extensions": ["ms-python.python"],
      "settings": {
        "python.testing.pytestEnabled": true,
        "python.testing.unittestEnabled": false,
        "python.testing.pytestArgs": ["tests"],
        "files.encoding": "utf8"
      }
    }
  }
}
FIN_ARCHIVO
cat > .gitignore <<'FIN_ARCHIVO'
__pycache__/
.pytest_cache/
FIN_ARCHIVO
cat > PASO.md <<'FIN_ARCHIVO'
# Paso 0 · Inicio

**Actividad 1 · Dictado (5 min).**

Solo hay datos: `dictado.py` tiene las 10 partidas tal como se dictan, **como texto**. Todavía no hay programa.

Preguntas para el grupo:

- ¿Qué es una partida? ¿Qué datos tiene y de qué tipo es cada uno?
- ¿Qué partidas no deberían entrar en el registro? ¿Por qué?
- ¿Dónde vamos a guardar las partidas mientras el programa está abierto?

Siguiente: `git switch paso-1-modelo`
FIN_ARCHIVO
cat > README.md <<'FIN_ARCHIVO'
# FP1 · Sesión 22 · Listas en memoria y guardar en CSV

Fundamentos de la Programación I (AGCI1101) · Unidad 6: dónde viven los datos y cuánto cuesta usarlos.

**Pregunta guía:** ¿qué pasa con mis partidas cuando cierro el programa?

El registro de partidas de un videojuego se construye paso a paso. Cada paso es una rama, y cada rama parte de la anterior:

| Rama | Paso | Actividad |
|---|---|---|
| `paso-0-inicio` (= `main`) | Punto de partida: las 10 partidas dictadas, como texto | Actividad 1 · dictado |
| `paso-1-modelo` | **Modelo:** `Partida`, solo datos con su tipo | Actividad 1 |
| `paso-2-relaciones-e-interfaces` | **Relaciones e interfaces:** `Registro` tiene partidas y usa un `Almacen` | Actividad 1 |
| `paso-3-tests` | **Tests:** las normas y lo esperado, antes del código (todo en rojo) | Actividad 1 y 2 |
| `paso-4-comportamiento-lista` | **Comportamiento I:** validar, top 3 y filtrar en memoria | Actividad 1 |
| `paso-5-comportamiento-csv` | **Comportamiento II:** guardar la lista en `mis_partidas.csv` | Actividad 2 |
| `paso-6-cuanto-cuesta` | ¿Cuánto ocupa y cuándo se guarda? | Actividad 3 |
| `extra-cargar-al-arrancar` | Leer el CSV al arrancar (si sobra tiempo) | Margen |

Lo que hay que hacer en cada paso está en **`PASO.md`**.

## Cómo se usa

```bash
git switch paso-1-modelo                          # cambiar de paso (o desde la barra inferior de VS Code)
pytest                                            # ejecutar los tests (o el panel «Testing»)
python main.py                                    # ejecutar el programa (desde el paso 4)
git diff paso-3-tests paso-4-comportamiento-lista # ver qué ha cambiado entre dos pasos
```

## Normas de una partida

- El nombre del jugador no puede estar vacío.
- Los puntos están entre 0 y 9999.
- La duración (en segundos) es mayor que 0.

## Resultado esperado (igual para todo el grupo)

- 8 partidas en la lista y 2 descartadas.
- Top 3: Íñigo 9100, Begoña 9100 y Zoe 8800. El empate se resuelve por orden de llegada.
- `mis_partidas.csv`: 9 líneas (cabecera y 8 partidas), separadas por `;` y en UTF-8.
FIN_ARCHIVO
cat > dictado.py <<'FIN_ARCHIVO'
# Las 10 partidas que se dictan en clase, en este orden y tal como se dictan: texto.
# (jugador, puntos, duración en segundos)
# Dos no cumplen las normas: la 3 (puntos «abc») y la 6 (puntos negativos).
PARTIDAS_DICTADAS = [
    ("Lucía", "4200", "610"),
    ("Hugo", "7350", "900"),
    ("Zoe", "abc", "300"),
    ("Íñigo", "9100", "1200"),
    ("Nerea", "3800", "450"),
    ("Hugo", "-20", "100"),
    ("Begoña", "9100", "700"),
    ("Raúl", "6600", "820"),
    ("Zoe", "8800", "1500"),
    ("Lucía", "5100", "640"),
]
FIN_ARCHIVO
cat > pyproject.toml <<'FIN_ARCHIVO'
[tool.pytest.ini_options]
pythonpath = ["."]
testpaths = ["tests"]
FIN_ARCHIVO
git add -A
git commit -q -F - <<'FIN_MENSAJE'
Paso 0: dictado de partidas, devcontainer y guía de la sesión

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_011m8kr1xxoWHVYUGYKTyidJ
FIN_MENSAJE
git branch paso-0-inicio
git switch -q -c paso-1-modelo
cat > PASO.md <<'FIN_ARCHIVO'
# Paso 1 · Modelo

**Actividad 1.** Enfoque semántico (sesión 13): el sustantivo es *partida*.

`partida.py` define `Partida` **solo con datos y su tipo**, sin comportamientos:

| Dato | Tipo | Por qué |
|---|---|---|
| `jugador` | `str` | un nombre es texto |
| `puntos` | `int` | se comparan y se ordenan: tiene que ser un número, no `"4200"` |
| `duracion` | `int` | segundos enteros |

`frozen=True`: una partida terminada no cambia.

Para probar en la terminal:

```python
>>> from partida import Partida
>>> Partida("Lucía", 4200, 610)
>>> Partida("Zoe", "abc", 300)   # ¿la acepta? Todavía sí: no hay normas
```

Siguiente: `git switch paso-2-relaciones-e-interfaces`
FIN_ARCHIVO
cat > partida.py <<'FIN_ARCHIVO'
from dataclasses import dataclass


@dataclass(frozen=True)
class Partida:
    """Una partida terminada: quién jugó, cuántos puntos hizo y cuánto duró."""

    jugador: str   # nombre de quien juega
    puntos: int    # número entero
    duracion: int  # en segundos
FIN_ARCHIVO
git add -A
git commit -q -F - <<'FIN_MENSAJE'
Paso 1: modelo, Partida solo con datos y su tipo

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_011m8kr1xxoWHVYUGYKTyidJ
FIN_MENSAJE
git switch -q -c paso-2-relaciones-e-interfaces
cat > PASO.md <<'FIN_ARCHIVO'
# Paso 2 · Relaciones e interfaces

**Actividad 1.** Antes de programar nada, las piezas y cómo se relacionan. Solo **firmas**: cada método dice qué recibe, qué devuelve y qué promete, y lanza `NotImplementedError`.

```
                   usa (interfaz)
  Registro ─────────────────────────▶ «interfaz» Almacen
     │                                   guardar(partidas)
     │ tiene 0..n                          ▲          ▲
     ▼                                     │          │
  Partida                      AlmacenEnMemoria    AlmacenCsv
                                    (RAM)            (disco)
```

- **Registro tiene partidas:** una lista en memoria (`self._partidas`).
- **Registro usa un Almacen:** no sabe si guarda en RAM o en disco. Recuerdo de la estación de carga (sesión 19): la norma es una interfaz y cada estrategia la implementa.
- **Comportamientos (verbos):** `registrar`, `top`, `de_jugador`, `cerrar`, y en `Partida`, `desde_texto`.

Pregunta: ¿qué tendría que cambiar en `Registro` para guardar en una base de datos? Nada: otra clase que implemente `Almacen` (sesión 24).

Siguiente: `git switch paso-3-tests`
FIN_ARCHIVO
cat > almacen.py <<'FIN_ARCHIVO'
from abc import ABC, abstractmethod

from partida import Partida


class Almacen(ABC):
    """Interfaz: el sitio donde se guardan las partidas. Dice QUÉ hace, no CÓMO."""

    @abstractmethod
    def guardar(self, partidas: list[Partida]) -> None:
        """Guarda todas las partidas, sustituyendo lo que hubiera antes."""


class AlmacenEnMemoria(Almacen):
    """Guarda en una lista del propio programa (RAM). Al cerrar el programa, se pierde."""

    def __init__(self):
        self.guardadas: list[Partida] = []

    def guardar(self, partidas: list[Partida]) -> None:
        raise NotImplementedError("Paso 4: comportamiento")


class AlmacenCsv(Almacen):
    """Guarda en un archivo CSV en disco. Sobrevive al cierre del programa."""

    CABECERA = "jugador;puntos;duracion"

    def __init__(self, ruta: str):
        self.ruta = ruta

    def guardar(self, partidas: list[Partida]) -> None:
        raise NotImplementedError("Paso 5: comportamiento (CSV)")
FIN_ARCHIVO
cat > partida.py <<'FIN_ARCHIVO'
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
FIN_ARCHIVO
cat > registro.py <<'FIN_ARCHIVO'
from almacen import Almacen
from partida import Partida


class Registro:
    """El registro de partidas: tiene muchas Partida (en una lista) y usa un Almacen para guardarlas."""

    def __init__(self, almacen: Almacen):
        self._partidas: list[Partida] = []  # relación: un Registro TIENE 0..n partidas, en memoria
        self._almacen = almacen             # relación: un Registro USA un Almacen (cualquiera)
        self.descartadas = 0

    def __len__(self) -> int:
        """Cuántas partidas válidas hay en la lista."""
        raise NotImplementedError("Paso 4: comportamiento")

    def registrar(self, jugador: str, puntos: str, duracion: str) -> bool:
        """Valida lo dictado y lo añade solo si cumple las normas. Devuelve si se ha añadido."""
        raise NotImplementedError("Paso 4: comportamiento")

    def top(self, n: int = 3) -> list[Partida]:
        """Las n partidas con más puntos, de mayor a menor. En empate, la que llegó antes."""
        raise NotImplementedError("Paso 4: comportamiento")

    def de_jugador(self, jugador: str) -> list[Partida]:
        """Las partidas de un jugador, en orden de llegada."""
        raise NotImplementedError("Paso 4: comportamiento")

    def cerrar(self) -> None:
        """Al salir del programa: guarda todas las partidas en el almacén."""
        raise NotImplementedError("Paso 4: comportamiento")
FIN_ARCHIVO
git add -A
git commit -q -F - <<'FIN_MENSAJE'
Paso 2: relaciones e interfaces, Registro tiene partidas y usa un Almacen

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_011m8kr1xxoWHVYUGYKTyidJ
FIN_MENSAJE
git switch -q -c paso-3-tests
cat > PASO.md <<'FIN_ARCHIVO'
# Paso 3 · Tests

**Actividades 1 y 2.** Pruebas primero (sesión 16): definir «hecho» antes de construir. Las normas y los resultados esperados se convierten en tests.

```bash
pytest          # todo en rojo: aún no hay comportamiento
```

| Archivo | Qué comprueba |
|---|---|
| `tests/test_partida.py` | Las normas: puntos entre 0 y 9999, duración mayor que 0, nombre no vacío, texto que no es número |
| `tests/test_registro.py` | 8 válidas y 2 descartadas, top 3 con empate por orden de llegada, partidas de un jugador, `cerrar` guarda |
| `tests/test_almacen_csv.py` | Cabecera, `;`, UTF-8, una línea por partida, 9 líneas con el dictado |

Fijaos en los casos límite (0 y 9999) y en los de error («abc», «-20», nombre en blanco). Son los mismos tipos de casos de la rúbrica.

Siguiente: `git switch paso-4-comportamiento-lista`
FIN_ARCHIVO
mkdir -p tests
cat > tests/test_almacen_csv.py <<'FIN_ARCHIVO'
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
FIN_ARCHIVO
mkdir -p tests
cat > tests/test_partida.py <<'FIN_ARCHIVO'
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
FIN_ARCHIVO
mkdir -p tests
cat > tests/test_registro.py <<'FIN_ARCHIVO'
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
FIN_ARCHIVO
git add -A
git commit -q -F - <<'FIN_MENSAJE'
Paso 3: tests de las normas, la lista y el CSV, antes del código

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_011m8kr1xxoWHVYUGYKTyidJ
FIN_MENSAJE
git switch -q -c paso-4-comportamiento-lista
cat > PASO.md <<'FIN_ARCHIVO'
# Paso 4 · Comportamiento I: la lista en memoria

**Actividad 1 · Programa y comparación.**

```bash
git diff paso-3-tests paso-4-comportamiento-lista   # qué se ha programado
pytest                                              # partida y registro en verde; CSV, aún en rojo
python main.py
```

| Comportamiento | Dónde | Idea |
|---|---|---|
| Normas | `Partida.__post_init__` | una partida inválida no llega a existir (invariante) |
| `desde_texto` | `Partida` | `int("abc")` lanza `ValueError`: el texto también pasa por las normas |
| `registrar` | `Registro` | `try/except`: se descarta y el programa sigue |
| `top` | `Registro` | `sorted` es estable: Íñigo va delante de Begoña porque llegó antes |
| `de_jugador` | `Registro` | recorrer la lista y filtrar |

**Comparación:** 8 partidas. Top 3: Íñigo 9100, Begoña 9100 y Zoe 8800. ¿Quién ha puesto a Begoña delante?

**Actividad 2 · La pregunta:** se cierra el programa y se vuelve a abrir. ¿Qué queda de las 8 partidas? Nada: `AlmacenEnMemoria` vive en la RAM del programa.

Siguiente: `git switch paso-5-comportamiento-csv`
FIN_ARCHIVO
cat > almacen.py <<'FIN_ARCHIVO'
from abc import ABC, abstractmethod

from partida import Partida


class Almacen(ABC):
    """Interfaz: el sitio donde se guardan las partidas. Dice QUÉ hace, no CÓMO."""

    @abstractmethod
    def guardar(self, partidas: list[Partida]) -> None:
        """Guarda todas las partidas, sustituyendo lo que hubiera antes."""


class AlmacenEnMemoria(Almacen):
    """Guarda en una lista del propio programa (RAM). Al cerrar el programa, se pierde."""

    def __init__(self):
        self.guardadas: list[Partida] = []

    def guardar(self, partidas: list[Partida]) -> None:
        self.guardadas = list(partidas)  # una copia de cómo está la lista ahora


class AlmacenCsv(Almacen):
    """Guarda en un archivo CSV en disco. Sobrevive al cierre del programa."""

    CABECERA = "jugador;puntos;duracion"

    def __init__(self, ruta: str):
        self.ruta = ruta

    def guardar(self, partidas: list[Partida]) -> None:
        raise NotImplementedError("Paso 5: comportamiento (CSV)")
FIN_ARCHIVO
cat > main.py <<'FIN_ARCHIVO'
from almacen import AlmacenEnMemoria
from dictado import PARTIDAS_DICTADAS
from registro import Registro


def main():
    registro = Registro(AlmacenEnMemoria())

    for jugador, puntos, duracion in PARTIDAS_DICTADAS:
        if not registro.registrar(jugador, puntos, duracion):
            print(f"Descartada: {jugador} {puntos} {duracion}")

    print(f"\nPartidas en la lista: {len(registro)} (descartadas: {registro.descartadas})")

    print("\nTop 3:")
    for posicion, partida in enumerate(registro.top(3), start=1):
        print(f"  {posicion}. {partida.jugador} {partida.puntos}")

    print("\nPartidas de Lucía:", [p.puntos for p in registro.de_jugador("Lucía")])

    registro.cerrar()  # ¿dónde ha ido a parar? A la memoria del programa, que se acaba aquí


if __name__ == "__main__":
    main()
FIN_ARCHIVO
cat > partida.py <<'FIN_ARCHIVO'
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
FIN_ARCHIVO
cat > registro.py <<'FIN_ARCHIVO'
from almacen import Almacen
from partida import Partida


class Registro:
    """El registro de partidas: tiene muchas Partida (en una lista) y usa un Almacen para guardarlas."""

    def __init__(self, almacen: Almacen):
        self._partidas: list[Partida] = []  # relación: un Registro TIENE 0..n partidas, en memoria
        self._almacen = almacen             # relación: un Registro USA un Almacen (cualquiera)
        self.descartadas = 0

    def __len__(self) -> int:
        """Cuántas partidas válidas hay en la lista."""
        return len(self._partidas)

    def registrar(self, jugador: str, puntos: str, duracion: str) -> bool:
        """Valida lo dictado y lo añade solo si cumple las normas. Devuelve si se ha añadido."""
        try:
            partida = Partida.desde_texto(jugador, puntos, duracion)
        except ValueError:
            self.descartadas += 1  # no cumple las normas: se descarta y el programa sigue
            return False
        self._partidas.append(partida)
        return True

    def top(self, n: int = 3) -> list[Partida]:
        """Las n partidas con más puntos, de mayor a menor. En empate, la que llegó antes."""
        # sorted es estable: si dos partidas empatan, conserva el orden en que llegaron.
        return sorted(self._partidas, key=lambda p: p.puntos, reverse=True)[:n]

    def de_jugador(self, jugador: str) -> list[Partida]:
        """Las partidas de un jugador, en orden de llegada."""
        return [p for p in self._partidas if p.jugador == jugador]

    def cerrar(self) -> None:
        """Al salir del programa: guarda todas las partidas en el almacén."""
        self._almacen.guardar(self._partidas)
FIN_ARCHIVO
git add -A
git commit -q -F - <<'FIN_MENSAJE'
Paso 4: comportamiento en memoria, validar, top 3 y filtrar

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_011m8kr1xxoWHVYUGYKTyidJ
FIN_MENSAJE
git switch -q -c paso-5-comportamiento-csv
cat > PASO.md <<'FIN_ARCHIVO'
# Paso 5 · Comportamiento II: guardar en CSV

**Actividad 2 · Guardar y comprobar.**

```bash
git diff paso-4-comportamiento-lista paso-5-comportamiento-csv
pytest            # todo en verde
python main.py
cat mis_partidas.csv
wc -l mis_partidas.csv    # 9 líneas: cabecera y 8 partidas
```

- **Solo cambia `AlmacenCsv.guardar` y una línea de `main.py`.** `Registro` no se ha tocado: usa la interfaz `Almacen`, no sabe dónde se guarda.
- Formato: cabecera, una línea por partida, `;` como separador y UTF-8.
- Abrid `mis_partidas.csv` en el editor (clic en el explorador) y descargadlo para abrirlo con una hoja de cálculo. ¿Detecta el `;`? ¿Se ven bien las tildes?
- Recuerdo de la sesión 6: la RAM se olvida al apagar; lo que debe sobrevivir necesita otro sitio.

Siguiente: `git switch paso-6-cuanto-cuesta`
FIN_ARCHIVO
cat > almacen.py <<'FIN_ARCHIVO'
from abc import ABC, abstractmethod

from partida import Partida


class Almacen(ABC):
    """Interfaz: el sitio donde se guardan las partidas. Dice QUÉ hace, no CÓMO."""

    @abstractmethod
    def guardar(self, partidas: list[Partida]) -> None:
        """Guarda todas las partidas, sustituyendo lo que hubiera antes."""


class AlmacenEnMemoria(Almacen):
    """Guarda en una lista del propio programa (RAM). Al cerrar el programa, se pierde."""

    def __init__(self):
        self.guardadas: list[Partida] = []

    def guardar(self, partidas: list[Partida]) -> None:
        self.guardadas = list(partidas)  # una copia de cómo está la lista ahora


class AlmacenCsv(Almacen):
    """Guarda en un archivo CSV en disco. Sobrevive al cierre del programa."""

    CABECERA = "jugador;puntos;duracion"

    def __init__(self, ruta: str):
        self.ruta = ruta

    def guardar(self, partidas: list[Partida]) -> None:
        # "w": se crea el archivo o se sustituye entero. UTF-8 para que «Íñigo» se lea igual en todas partes.
        with open(self.ruta, "w", encoding="utf-8", newline="") as archivo:
            archivo.write(self.CABECERA + "\n")
            for p in partidas:
                archivo.write(f"{p.jugador};{p.puntos};{p.duracion}\n")
        # al salir del "with", el archivo se cierra y los datos quedan en disco
FIN_ARCHIVO
cat > main.py <<'FIN_ARCHIVO'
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
FIN_ARCHIVO
git add -A
git commit -q -F - <<'FIN_MENSAJE'
Paso 5: comportamiento, guardar la lista en mis_partidas.csv

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_011m8kr1xxoWHVYUGYKTyidJ
FIN_MENSAJE
git switch -q -c paso-6-cuanto-cuesta
cat > PASO.md <<'FIN_ARCHIVO'
# Paso 6 · ¿Cuánto cuesta guardar?

**Actividad 3 · Puesta en común.**

```bash
python cuanto_cuesta.py
pytest tests/test_cuando_se_guarda.py
```

**Cuánto ocupa.** `mis_partidas.csv` ocupa 149 bytes. «Hugo» ocupa 4 bytes e «Íñigo», 7: la Í y la ñ ocupan 2 bytes cada una en UTF-8 (sesión 2).

**Cuándo se guarda.** Es la primera decisión de coste de la unidad, y es una opción de `Registro` (`guardar_cada_partida`):

| Estrategia | Escrituras (8 partidas) | Si el programa se cuelga |
|---|---|---|
| Al salir | 1 | se pierde todo |
| Cada partida | 8 | no se pierde nada |

Con 2.000 partidas la diferencia ya se nota: guardar al salir son 2 ms y guardar cada partida, más de medio segundo, porque se reescribe el archivo entero cada vez (mide en el codespace; los tiempos cambian de una máquina a otra).

Los tests nuevos de `tests/test_cuando_se_guarda.py` describen las dos estrategias, incluido qué pasa si nunca se llama a `cerrar()`.

**Gancho:** «El próximo día el archivo no lo escribís vosotros: lo recibís con 200 partidas y algún error».

Si sobra tiempo: `git switch extra-cargar-al-arrancar`
FIN_ARCHIVO
cat > almacen.py <<'FIN_ARCHIVO'
from abc import ABC, abstractmethod

from partida import Partida


class Almacen(ABC):
    """Interfaz: el sitio donde se guardan las partidas. Dice QUÉ hace, no CÓMO."""

    @abstractmethod
    def guardar(self, partidas: list[Partida]) -> None:
        """Guarda todas las partidas, sustituyendo lo que hubiera antes."""


class AlmacenEnMemoria(Almacen):
    """Guarda en una lista del propio programa (RAM). Al cerrar el programa, se pierde."""

    def __init__(self):
        self.guardadas: list[Partida] = []
        self.escrituras = 0  # cuántas veces se ha guardado: el coste

    def guardar(self, partidas: list[Partida]) -> None:
        self.guardadas = list(partidas)  # una copia de cómo está la lista ahora
        self.escrituras += 1


class AlmacenCsv(Almacen):
    """Guarda en un archivo CSV en disco. Sobrevive al cierre del programa."""

    CABECERA = "jugador;puntos;duracion"

    def __init__(self, ruta: str):
        self.ruta = ruta
        self.escrituras = 0  # cuántas veces se ha escrito el archivo: el coste

    def guardar(self, partidas: list[Partida]) -> None:
        # "w": se crea el archivo o se sustituye entero. UTF-8 para que «Íñigo» se lea igual en todas partes.
        with open(self.ruta, "w", encoding="utf-8", newline="") as archivo:
            archivo.write(self.CABECERA + "\n")
            for p in partidas:
                archivo.write(f"{p.jugador};{p.puntos};{p.duracion}\n")
        # al salir del "with", el archivo se cierra y los datos quedan en disco
        self.escrituras += 1
FIN_ARCHIVO
cat > cuanto_cuesta.py <<'FIN_ARCHIVO'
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
FIN_ARCHIVO
cat > registro.py <<'FIN_ARCHIVO'
from almacen import Almacen
from partida import Partida


class Registro:
    """El registro de partidas: tiene muchas Partida (en una lista) y usa un Almacen para guardarlas."""

    def __init__(self, almacen: Almacen, guardar_cada_partida: bool = False):
        self._partidas: list[Partida] = []  # relación: un Registro TIENE 0..n partidas, en memoria
        self._almacen = almacen             # relación: un Registro USA un Almacen (cualquiera)
        self._guardar_cada_partida = guardar_cada_partida  # ¿cuándo se guarda? (Actividad 3)
        self.descartadas = 0

    def __len__(self) -> int:
        """Cuántas partidas válidas hay en la lista."""
        return len(self._partidas)

    def registrar(self, jugador: str, puntos: str, duracion: str) -> bool:
        """Valida lo dictado y lo añade solo si cumple las normas. Devuelve si se ha añadido."""
        try:
            partida = Partida.desde_texto(jugador, puntos, duracion)
        except ValueError:
            self.descartadas += 1  # no cumple las normas: se descarta y el programa sigue
            return False
        self._partidas.append(partida)
        if self._guardar_cada_partida:
            self._almacen.guardar(self._partidas)  # seguro si el programa se cuelga, pero escribe muchas veces
        return True

    def top(self, n: int = 3) -> list[Partida]:
        """Las n partidas con más puntos, de mayor a menor. En empate, la que llegó antes."""
        # sorted es estable: si dos partidas empatan, conserva el orden en que llegaron.
        return sorted(self._partidas, key=lambda p: p.puntos, reverse=True)[:n]

    def de_jugador(self, jugador: str) -> list[Partida]:
        """Las partidas de un jugador, en orden de llegada."""
        return [p for p in self._partidas if p.jugador == jugador]

    def cerrar(self) -> None:
        """Al salir del programa: guarda todas las partidas en el almacén (si no estaba ya guardado)."""
        if not self._guardar_cada_partida:
            self._almacen.guardar(self._partidas)
FIN_ARCHIVO
mkdir -p tests
cat > tests/test_cuando_se_guarda.py <<'FIN_ARCHIVO'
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
FIN_ARCHIVO
git add -A
git commit -q -F - <<'FIN_MENSAJE'
Paso 6: cuánto ocupa el archivo y cuándo se guarda

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_011m8kr1xxoWHVYUGYKTyidJ
FIN_MENSAJE
git switch -q -c extra-cargar-al-arrancar
cat > PASO.md <<'FIN_ARCHIVO'
# Extra · Cargar al arrancar

**Margen (si sobra tiempo).** Avance de la sesión 23.

```bash
git diff paso-6-cuanto-cuesta extra-cargar-al-arrancar
rm -f mis_partidas.csv
python main.py    # no hay nada guardado: registra el dictado y guarda
python main.py    # recupera las 8 partidas del archivo
pytest
```

- La interfaz `Almacen` gana un verbo: `cargar()`. Las dos implementaciones lo cumplen.
- `Registro.abrir()` sustituye la lista en memoria por lo que haya en el almacén.
- Prueba de **ida y vuelta**: lo que se guarda es lo que se carga.

Pregunta para el próximo día: ¿qué pasa si alguien edita `mis_partidas.csv` a mano y escribe `Zoe;abc;300`? Probadlo.
FIN_ARCHIVO
cat > almacen.py <<'FIN_ARCHIVO'
import os
from abc import ABC, abstractmethod

from partida import Partida


class Almacen(ABC):
    """Interfaz: el sitio donde se guardan las partidas. Dice QUÉ hace, no CÓMO."""

    @abstractmethod
    def guardar(self, partidas: list[Partida]) -> None:
        """Guarda todas las partidas, sustituyendo lo que hubiera antes."""

    @abstractmethod
    def cargar(self) -> list[Partida]:
        """Devuelve las partidas guardadas. Si no hay nada guardado, una lista vacía."""


class AlmacenEnMemoria(Almacen):
    """Guarda en una lista del propio programa (RAM). Al cerrar el programa, se pierde."""

    def __init__(self):
        self.guardadas: list[Partida] = []
        self.escrituras = 0  # cuántas veces se ha guardado: el coste

    def guardar(self, partidas: list[Partida]) -> None:
        self.guardadas = list(partidas)  # una copia de cómo está la lista ahora
        self.escrituras += 1

    def cargar(self) -> list[Partida]:
        return list(self.guardadas)


class AlmacenCsv(Almacen):
    """Guarda en un archivo CSV en disco. Sobrevive al cierre del programa."""

    CABECERA = "jugador;puntos;duracion"

    def __init__(self, ruta: str):
        self.ruta = ruta
        self.escrituras = 0  # cuántas veces se ha escrito el archivo: el coste

    def guardar(self, partidas: list[Partida]) -> None:
        # "w": se crea el archivo o se sustituye entero. UTF-8 para que «Íñigo» se lea igual en todas partes.
        with open(self.ruta, "w", encoding="utf-8", newline="") as archivo:
            archivo.write(self.CABECERA + "\n")
            for p in partidas:
                archivo.write(f"{p.jugador};{p.puntos};{p.duracion}\n")
        # al salir del "with", el archivo se cierra y los datos quedan en disco
        self.escrituras += 1

    def cargar(self) -> list[Partida]:
        if not os.path.exists(self.ruta):
            return []  # primera vez: todavía no hay nada guardado
        partidas = []
        with open(self.ruta, encoding="utf-8") as archivo:
            next(archivo)  # saltar la cabecera
            for linea in archivo:
                jugador, puntos, duracion = linea.rstrip("\n").split(";")
                partidas.append(Partida.desde_texto(jugador, puntos, duracion))
        # ¿y si una línea está mal? Eso es la sesión 23
        return partidas
FIN_ARCHIVO
cat > main.py <<'FIN_ARCHIVO'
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
FIN_ARCHIVO
cat > registro.py <<'FIN_ARCHIVO'
from almacen import Almacen
from partida import Partida


class Registro:
    """El registro de partidas: tiene muchas Partida (en una lista) y usa un Almacen para guardarlas."""

    def __init__(self, almacen: Almacen, guardar_cada_partida: bool = False):
        self._partidas: list[Partida] = []  # relación: un Registro TIENE 0..n partidas, en memoria
        self._almacen = almacen             # relación: un Registro USA un Almacen (cualquiera)
        self._guardar_cada_partida = guardar_cada_partida  # ¿cuándo se guarda? (Actividad 3)
        self.descartadas = 0

    def __len__(self) -> int:
        """Cuántas partidas válidas hay en la lista."""
        return len(self._partidas)

    def registrar(self, jugador: str, puntos: str, duracion: str) -> bool:
        """Valida lo dictado y lo añade solo si cumple las normas. Devuelve si se ha añadido."""
        try:
            partida = Partida.desde_texto(jugador, puntos, duracion)
        except ValueError:
            self.descartadas += 1  # no cumple las normas: se descarta y el programa sigue
            return False
        self._partidas.append(partida)
        if self._guardar_cada_partida:
            self._almacen.guardar(self._partidas)  # seguro si el programa se cuelga, pero escribe muchas veces
        return True

    def top(self, n: int = 3) -> list[Partida]:
        """Las n partidas con más puntos, de mayor a menor. En empate, la que llegó antes."""
        # sorted es estable: si dos partidas empatan, conserva el orden en que llegaron.
        return sorted(self._partidas, key=lambda p: p.puntos, reverse=True)[:n]

    def de_jugador(self, jugador: str) -> list[Partida]:
        """Las partidas de un jugador, en orden de llegada."""
        return [p for p in self._partidas if p.jugador == jugador]

    def abrir(self) -> None:
        """Al arrancar el programa: recupera las partidas guardadas en el almacén."""
        self._partidas = self._almacen.cargar()

    def cerrar(self) -> None:
        """Al salir del programa: guarda todas las partidas en el almacén (si no estaba ya guardado)."""
        if not self._guardar_cada_partida:
            self._almacen.guardar(self._partidas)
FIN_ARCHIVO
mkdir -p tests
cat > tests/test_cargar.py <<'FIN_ARCHIVO'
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
FIN_ARCHIVO
git add -A
git commit -q -F - <<'FIN_MENSAJE'
Extra: cargar el CSV al arrancar

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_011m8kr1xxoWHVYUGYKTyidJ
FIN_MENSAJE
git switch -q main
git push -q origin --all
git branch -a
echo 'Ramas creadas.'
