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
