// ============================================================
// Estilo del Informe de investigación LIDE
// Author: Daniel Sánchez Pazmiño
// Purpose: Colores, tipografía, portada y bloques comunes del informe.
//   Parte del diseño "Informe de investigación LIDE: ENIGHUR".
// Inputs:  recursos/logo-lide.png y la fuente Montserrat (recursos/)
// Outputs: Funciones que usa informe.typ
// ============================================================

#let rojo = rgb("#f14b52")
#let rojo-oscuro = rgb("#c80f1a")
#let azul = rgb("#04a1ca")
#let gris-texto = rgb("#4f5055")
#let gris-titulo = rgb("#59585e")
#let gris-portada = rgb("#edeef0")
#let gris-linea = rgb("#c8cdd2")
#let azul-nota = rgb("#46677c")

// Página, tipografía y encabezados del informe. El pie de página
// cambia en la primera hoja y repite el título en las demás.

#let estilo(titulo-corto, cuerpo) = {
  set text(font: "Montserrat", size: 10.5pt, fill: gris-texto, lang: "es", region: "EC")
  set smartquote(enabled: false)
  set par(leading: 0.54em, spacing: 0.97em)
  set list(
    marker: box(baseline: -2pt, circle(radius: 2.25pt, fill: azul)),
    body-indent: 7pt,
    spacing: 0.75em,
  )
  set page(
    paper: "a4",
    margin: (top: 42pt, bottom: 49pt, x: 48pt),
    footer-descent: 45%,
    footer: context [
      #line(length: 100%, stroke: 0.65pt + gris-linea)
      #v(4pt)
      #set text(size: 7.5pt, fill: azul-nota)
      #grid(
        columns: (1fr, auto),
        column-gutter: 1em,
        [
          #text(weight: 700, fill: rojo-oscuro)[Informe de investigación LIDE] ·
          #if counter(page).get().first() == 1 {
            [Laboratorio de Investigación para el Desarrollo del Ecuador]
          } else {
            titulo-corto
          }
        ],
        counter(page).display("1 / 1", both: true),
      )
    ],
  )

  show heading: it => block(width: 100%, above: 17pt, below: 8pt, sticky: true)[
    #line(length: 100%, stroke: 3pt + rojo)
    #v(6pt)
    #text(size: 15pt, weight: 800, fill: gris-titulo, it.body)
  ]
  show link: set text(fill: azul-nota)
  show link: underline
  set figure(gap: 4pt)
  set figure.caption(position: top, separator: [. ])
  show figure.caption: it => align(left, text(size: 9.5pt, weight: 700, fill: gris-titulo)[
    #text(fill: rojo-oscuro)[#it.supplement #context it.counter.display(it.numbering).] #it.body
  ])

  cuerpo
}

// Portada: tarjeta gris con el logo, la serie, el título y la autoría.

#let portada(serie, titulo, entradilla, datos) = block(
  width: 100%,
  fill: gris-portada,
  radius: 20pt,
  clip: true,
  inset: (x: 33pt, top: 31pt, bottom: 22pt),
  below: 8pt,
)[
  #place(top + right, dx: 12pt, dy: -87pt, rotate(
    30deg, rect(width: 132pt, height: 106pt, radius: 13pt, fill: azul.transparentize(14%)),
  ))
  #place(top + right, dx: 51pt, dy: -24pt, rotate(
    24deg, rect(width: 180pt, height: 112pt, radius: 14pt, fill: rojo.transparentize(18%)),
  ))
  #place(top + right, dx: 73pt, dy: 34pt, rotate(
    -18deg, rect(width: 100pt, height: 94pt, radius: 12pt, fill: rgb("#eda253").transparentize(17%)),
  ))

  #image("recursos/logo-lide.png", width: 108pt, alt: "Laboratorio LIDE")
  #v(26pt)
  #text(size: 9.5pt, weight: 700, fill: rojo-oscuro, serie)
  #v(7pt)
  #block(width: 82%)[
    #set par(leading: 0.29em)
    #text(size: 28pt, weight: 800, fill: gris-titulo, titulo)
  ]
  #v(12pt)
  #block(width: 94%)[
    #set par(leading: 0.54em)
    #text(size: 10.5pt, entradilla)
  ]
  #v(14pt)
  #text(size: 9pt, fill: azul-nota, datos.join([ #h(5pt) · #h(5pt) ]))
]

// Marca de cita en el texto, por ejemplo [1] o [3, 4].

#let cita(cuerpo) = text(size: 0.85em, weight: 600, fill: rojo-oscuro)[[#cuerpo]]

// Marca de nota al final del informe, por ejemplo el 1 en rojo.

#let nota(numero) = super(text(weight: 700, fill: rojo-oscuro, str(numero)))

// Cada gráfico lleva su título arriba y su fuente y nota debajo. Flota
// hacia el borde de la página para no dejar huecos en el texto.

#let grafico(titulo, fuente, cuerpo) = figure(
  block(width: 100%, stack(
    dir: ttb,
    spacing: 7pt,
    align(center, cuerpo),
    align(left, text(size: 8.4pt, fill: azul-nota, fuente)),
  )),
  kind: image,
  supplement: [Gráfico],
  caption: titulo,
  placement: auto,
)
