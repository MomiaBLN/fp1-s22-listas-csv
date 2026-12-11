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
