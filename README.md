# Ingresos y gastos de los ecuatorianos, doce años después

Informe de investigación LIDE sobre la ENIGHUR 2024-2025 del INEC. Este
repositorio reúne todo lo necesario para reproducirlo: los datos de entrada y
su fuente, el código de análisis en R, el texto del informe y la rutina de
Typst que genera el PDF.

- **PDF:** [`outputs/pdf/informe-enighur.pdf`](outputs/pdf/informe-enighur.pdf)
- **Autoría:** Daniel Sánchez Pazmiño, Laboratorio de Investigación para el
  Desarrollo del Ecuador (LIDE)
- **Artículo original:** el informe adapta el artículo
  [publicado en El Quantificador](https://elquantificador.org/post/economia/2026-06-01-enighur-ingresos-gastos-ecuador/)
  el 5 de junio de 2026. El código y los datos parten de
  [`elquantificador/enighur-quantificador`](https://github.com/elquantificador/enighur-quantificador).

Los datos propios del informe (fuentes, requisitos, salidas y estado) están en
[`documentation/ficha.md`](documentation/ficha.md).

## Cómo se genera el PDF

El PDF sale de tres piezas, en este orden:

1. **Datos.** Los scripts de R de `code/` leen las bases del INEC y escriben
   un JSON por gráfico en `outputs/observable/` (`grafico1.json` a
   `grafico6.json`).
2. **Texto.** `report/informe.typ` contiene el texto del informe, sus notas y
   sus referencias. `report/estilo.typ` define el diseño (portada, colores,
   tipografía, pie de página).
3. **Gráficos.** `report/graficos.typ` dibuja los seis gráficos directamente
   desde los JSON. Ningún valor de un gráfico está escrito a mano en Typst.

Para compilar solo el PDF, desde la raíz del repositorio:

```text
typst compile --root . --font-path report/recursos report/informe.typ outputs/pdf/informe-enighur.pdf
```

Esto no necesita las bases del INEC: los JSON de `outputs/observable/` están
versionados. Requiere [Typst](https://typst.app/) 0.15 o posterior. La fuente
Montserrat viene en `report/recursos/` (licencia OFL).

## Cómo reproducir los resultados desde los datos

1. Descarga las bases del INEC y colócalas en `data/raw/` como indica
   `documentation/ficha.md`. Las bases no se versionan.
2. Instala los paquetes de R que figuran en la ficha. Los scripts no instalan
   paquetes.
3. Corre desde la raíz:

   ```text
   Rscript MASTER.R
   ```

`MASTER.R` corre los scripts en orden, vuelve a escribir los JSON y compila el
PDF. Sin las bases del INEC, solo corre el gráfico 1, que usa extractos de los
tabulados que sí están en el repositorio, y compila el PDF con los JSON
versionados.

## Estructura

```text
MASTER.R               Punto de entrada: corre el análisis y compila el PDF
code/cleaning/         Preparación de la base del gráfico 1
code/analysis/         Cálculos, tablas, figuras y JSON de los gráficos
code/functions/        Funciones compartidas por más de un script
code/setup/            Herramientas fuera del pipeline (estilo y lint)
data/raw/              Bases del INEC (no se versionan) y extractos de tabulados
data/intermediate/     Base procesada del gráfico 1 y mapeo de categorías de gasto
documentation/         Ficha del informe y lista de fuentes
outputs/observable/    JSON con los datos de cada gráfico (los lee el PDF)
outputs/tables/        Tablas generadas por el código
outputs/pdf/           PDF del informe (se versiona)
report/                Texto, estilo y gráficos del PDF en Typst
```

## Datos

Las bases son del INEC y conservan sus propios términos de uso; ver
[`DATA-NOTICE.md`](DATA-NOTICE.md) y `documentation/fuentes.csv`.

## Licencias y cómo citar

- **Código:** [MIT](LICENSE).
- **Texto, figuras y tablas:** [CC BY-NC 4.0](LICENSE-content).
- **Fuente Montserrat:** SIL Open Font License
  ([`report/recursos/Montserrat-OFL.txt`](report/recursos/Montserrat-OFL.txt)).
- **Datos de terceros:** conservan los términos de su fuente.
- **Nombre y logotipos:** todos los derechos reservados.

Cita sugerida: Sánchez Pazmiño, D. (2026). *Ingresos y gastos de los
ecuatorianos, doce años después*. Informe de investigación LIDE. Laboratorio de
Investigación para el Desarrollo del Ecuador.
https://github.com/laboratoriolide/informe-enighur. Ver también
[`CITATION.cff`](CITATION.cff) y [`CONTRIBUTING.md`](CONTRIBUTING.md).
