# Ficha del informe

Es el único lugar con datos propios del informe; el README explica cómo se
genera el PDF.

## Identificación

- **Título:** Ingresos y gastos de los ecuatorianos, doce años después
- **Serie:** Informe de investigación LIDE
- **Autoría:** Daniel Sánchez Pazmiño
- **Fecha del informe:** octubre de 2026
- **Artículo que adapta:** https://elquantificador.org/post/economia/2026-06-01-enighur-ingresos-gastos-ecuador/
  (publicado el 2026-06-05; última modificación 2026-10-01)
- **Repositorio:** https://github.com/laboratoriolide/informe-enighur
- **Categoría:** Economía

## Estado

El informe está generado en `outputs/pdf/informe-enighur.pdf`. Su texto está en
`report/informe.typ` y sus seis gráficos se dibujan desde
`outputs/observable/grafico1.json` a `grafico6.json`. El código y los datos
parten del repositorio `elquantificador/enighur-quantificador`, copiados sin
cambios en el análisis. Sin las bases del INEC en `data/raw/`, `MASTER.R` corre
de punta a punta solo la parte que usa datos versionados (el gráfico 1) y
compila el PDF con los JSON versionados. La corrida completa con las bases del
INEC (ENIGHUR 2024-2025 y 2011-2012, tabulados y ENEMDU 2025) se verificó el
8 de diciembre de 2026 con `Rscript MASTER.R`: los seis JSON de
`outputs/observable/`, las tablas y el PDF coinciden con los versionados.

## Pregunta y alcance

El informe pregunta cuánto ganan los hogares de Ecuador y en qué gastan su
dinero. Usa la ENIGHUR 2024-2025 del INEC (recolección de diciembre de 2024 a
noviembre de 2025), con cobertura nacional, y compara puntualmente con la
ENIGHUR 2011-2012. La ENEMDU 2025 sirve de contraste para el ingreso del
hogar. La unidad de análisis es el hogar, desagregado por quintil de ingreso,
provincia y región.

## Requisitos

- R 4.5.2 (la corrida de verificación; `outputs/tables/session_info.txt`
  guarda el registro).
- Paquetes de R: cowplot, dplyr, ggplot2, haven, htmlwidgets, janitor,
  openxlsx, plotly, purrr, readr, readxl, scales, tidyverse. Para revisar el
  estilo: lintr y styler. Los scripts los verifican con `ensure_packages()` y
  no los instalan.
- Pasos manuales: descargar las bases del INEC y colocarlas en `data/raw/`
  (ver Fuentes de datos).

## Fuentes de datos

| Fuente | Institución | Periodo | Acceso | Script |
|---|---|---|---|---|
| ENIGHUR 2024-2025: bases de trabajo, bases primarias y tabulados | INEC | 2024-12 a 2025-11 | Manual | `code/analysis/01` a `06` |
| ENIGHUR 2011-2012: ingresos y gastos del hogar, sintaxis del agregado del gasto y tabulados | INEC, catálogo ANDA | 2011-2012 | Manual | `01_plot_ingresos_gastos_hogares.R`, `05_summarise_gasto_componentes_2025.R` |
| ENEMDU 2025 anual, personas | INEC | 2025 | Manual | `03_summarise_ingresos_enemdu_2025.R`, `04_summarise_ingresos_hogares_2025.R` |
| Extractos de los tabulados ENIGHUR 2024-2025 (cuadros 2.1.1, 2.1.3 y 2.2.1) | INEC; copia versionada | 2024-12 a 2025-11 | En el repositorio | `code/cleaning/01_prepare_grafico1.R` |

Ningún script descarga datos. Coloca las bases así, desde la raíz:

- `data/raw/enighur/2025/Enighur_Bases_de_datos_R/Bases de trabajo/Bases_trabajo_R/Bases_trabajo.RData`
- `data/raw/enighur/2025/Bases_primarias/Bases_primarias.RData`
- `data/raw/enighur/2025/Tabulados_ENIGHUR_2024-2025.xlsx`
- `data/raw/enighur/2012/required/ENIGHUR11_INGRESOS_H.sav` y
  `ENIGHUR11_GASTOS_HMO.sav` (los scripts aceptan también la ruta original
  del INEC bajo
  `data/raw/enighur/2012/bbd_ingresos_gastos_2011-2012/2011-2012/Ingresos_Gastos/02 BASE DE DATOS/02 TABLAS DE TRABAJO/`)
- `data/raw/enighur/2012/04_SINTAXIS/04 SINTAXIS/AGREGADO DEL GASTO.sps`
  (lo lee `05_summarise_gasto_componentes_2025.R`)
- `data/raw/enighur/2012/TABULADOS ENIGHUR 2011-2012.xlsx`
- `data/raw/enemdu/1_BDD_ENEMDU_2025_SPSS/BDDenemdu_personas_2025_anual.sav`

Enlaces: ENIGHUR 2024-2025 en
https://www.ecuadorencifras.gob.ec/encuesta-nacional-de-ingresos-y-gastos-de-los-hogares-urbanos-y-rurales/;
ENIGHUR 2011-2012 en https://anda.inec.gob.ec/anda5/index.php/catalog/291;
ENEMDU 2025 en
https://www.ecuadorencifras.gob.ec/documentos/web-inec/EMPLEO/2025/anual/1_BDD_ENEMDU_2025_SPSS.zip.

`MASTER.R` revisa si están las cinco bases principales (bases de trabajo,
bases primarias, tabulados 2025 y 2012, ENEMDU). Si falta alguna, corre solo
`01_prepare_grafico1.R` y `07_plot_grafico1.R`.

Datos versionados (excepciones en `.gitignore`):

- `data/raw/tabulados_enighur_2025/*.rds`: extractos de los tabulados del INEC
  y copia del mapeo, usados para el gráfico 1.
- `data/intermediate/mapeo_categorias_gasto.csv`: mapeo propio de las
  categorías de gasto del INEC (ENIGHUR) a las del informe.
- `data/intermediate/grafico1_processed.rds`: base del gráfico 1; la reescribe
  `01_prepare_grafico1.R`.

## Salidas

| Gráfico del informe | Datos que lee el PDF | Script que los escribe |
|---|---|---|
| Gráfico 1, ingresos y gastos promedio del hogar | `outputs/observable/grafico1.json` | `08_export_observable_json.R` |
| Gráfico 2, distribución del ingreso monetario | `outputs/observable/grafico2.json` | `08_export_observable_json.R` |
| Gráfico 3, gasto total por quintil | `outputs/observable/grafico3.json` | `08_export_observable_json.R` |
| Gráfico 4, gasto en gasolina por quintil | `outputs/observable/grafico4.json` | `08_export_observable_json.R` |
| Gráfico 5, gasto mediano por provincia | `outputs/observable/grafico5.json` | `08_export_observable_json.R` |
| Gráfico 6, productos más presentes por región | `outputs/observable/grafico6.json` | `08_export_observable_json.R` |

Los scripts 01 a 07 también escriben figuras de trabajo en `outputs/graphs/`
(`.png` y `.svg`). Esas figuras no se versionan y el informe no las usa.

Tablas en `outputs/tables/`:

- `enemdu_2025_ingreso_hogar_summary.xlsx`: resumen del ingreso del hogar con
  la ENEMDU 2025 (script 03).
- `enighur_ingresos_y_gastos_resumen.xlsx`: resumen de ingresos y gastos
  (script 05).
- `productos_alimentos_mas_presentes_region_2025.csv`: productos de alimentos
  por región (script 06).
- `session_info.txt`: registro de la corrida.

## Compilar el PDF

```text
typst compile --root . --font-path report/recursos report/informe.typ outputs/pdf/informe-enighur.pdf
```

Requiere Typst 0.15 o posterior. La fuente Montserrat está en
`report/recursos/`.
