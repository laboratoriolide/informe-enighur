# Arte para redes

Carrusel de seis láminas (1080 × 1350 px) del primer Informe de investigación
LIDE. `carrusel.typ` usa el mismo estilo del informe (`report/estilo.typ`) y
dibuja el gráfico de la lámina 5 desde `outputs/observable/grafico4.json`.

Para regenerar los PNG, desde la raíz del repositorio:

```text
typst compile --root . --font-path report/recursos --format png --ppi 72 redes/carrusel.typ "redes/png/lamina-{n}.png"
```
