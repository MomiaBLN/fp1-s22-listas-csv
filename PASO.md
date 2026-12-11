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
