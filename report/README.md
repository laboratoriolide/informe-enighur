# Report

## Propósito

Texto, diseño y gráficos del PDF del informe, escritos en Typst.

## Contenido

- `informe.typ`: texto, notas y referencias del informe.
- `estilo.typ`: colores, tipografía, portada y pie de página.
- `graficos.typ`: los seis gráficos, dibujados desde `outputs/observable/`.
- `recursos/`: logo de LIDE y fuente Montserrat (licencia OFL).

## Compilar

Desde la raíz del repositorio:

```text
typst compile --root . --font-path report/recursos report/informe.typ outputs/pdf/informe-enighur.pdf
```

`--root .` permite que `graficos.typ` lea los JSON de `outputs/observable/`.
