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
