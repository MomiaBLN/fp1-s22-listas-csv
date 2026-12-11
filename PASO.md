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
