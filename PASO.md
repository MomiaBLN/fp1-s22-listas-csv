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
