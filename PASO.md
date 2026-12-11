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
