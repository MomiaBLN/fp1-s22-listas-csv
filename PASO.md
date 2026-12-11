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
