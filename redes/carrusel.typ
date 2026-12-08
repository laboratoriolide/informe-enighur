// Carrusel de redes del primer Informe de investigación LIDE.
// Seis láminas de 1080 x 1350 px. Se compila a PNG (ver redes/README.md).

#import "../report/estilo.typ": rojo, rojo-oscuro, azul, gris-texto, gris-titulo, gris-portada, gris-linea, azul-nota

#let repositorio = "github.com/laboratoriolide/informe-enighur"
#let total = 6
#let cian = rgb("#037391")
#let naranja = rgb("#eda253")

#set text(font: "Montserrat", fill: gris-texto, lang: "es", region: "EC")
#set smartquote(enabled: false)
#set page(width: 1080pt, height: 1350pt, margin: (x: 88pt, top: 88pt, bottom: 0pt), footer: none)
#set par(leading: 0.5em, spacing: 0.8em)

// Pie común: logo a la izquierda, número de lámina a la derecha.

#let pie(n) = place(bottom + left, dx: -88pt, float: false, block(width: 1080pt, inset: (x: 88pt, bottom: 62pt))[
  #line(length: 100%, stroke: 3pt + gris-linea)
  #v(14pt)
  #grid(
    columns: (1fr, auto),
    align: horizon,
    image("../report/recursos/logo-lide.png", height: 40pt, alt: "LIDE"),
    text(size: 30pt, weight: 700, fill: rojo-oscuro)[#n / #total],
  )
])

#let fuente = place(bottom + left, dy: -170pt, text(size: 28pt, fill: azul-nota)[Fuente: ENIGHUR 2024-2025, INEC.])

// Etiqueta de sección, título con línea roja y contenido.

#let lamina(n, etiqueta, titulo, tam: 80pt, cuerpo) = {
  pagebreak(weak: true)
  text(size: 38pt, weight: 700, fill: cian)[#etiqueta]
  v(20pt)
  line(length: 100%, stroke: 10pt + rojo)
  v(22pt)
  block(width: 100%, text(size: tam, weight: 800, fill: gris-titulo, tracking: -0.01em)[#titulo])
  par(leading: 0.2em, [])
  v(60pt)
  cuerpo
  pie(n)
}

// Cifra grande con su descripción al lado.

#let cifra(valor, texto) = grid(
  columns: (400pt, 1fr),
  column-gutter: 30pt,
  align: horizon,
  text(size: 150pt, weight: 800, fill: rojo-oscuro, tracking: -0.02em, valor),
  text(size: 42pt, texto),
)

// 1. Portada

#place(top + right, dx: 250pt, dy: -190pt, rotate(30deg, rect(width: 280pt, height: 280pt, radius: 26pt, fill: azul.transparentize(20%))))
#place(top + right, dx: 230pt, dy: -40pt, rotate(24deg, rect(width: 400pt, height: 250pt, radius: 26pt, fill: rojo.transparentize(20%))))
#place(top + right, dx: 210pt, dy: 110pt, rotate(-18deg, rect(width: 300pt, height: 214pt, radius: 26pt, fill: naranja.transparentize(20%))))
#image("../report/recursos/logo-lide.png", height: 92pt, alt: "LIDE")
#v(52pt)
#block(width: 740pt, text(size: 82pt, weight: 800, fill: gris-titulo, tracking: -0.01em)[Nuevos informes de investigación sobre el desarrollo del Ecuador])
#v(60pt)
#text(size: 38pt, weight: 700, fill: rojo-oscuro)[Informe de investigación LIDE]
#v(14pt)
#text(size: 42pt)[Análisis breves, claros y con datos.]
#place(bottom + left, dy: -70pt, block(width: 904pt)[
  #line(length: 100%, stroke: 3pt + gris-linea)
  #v(14pt)
  #grid(columns: (1fr, auto), text(size: 30pt, fill: azul-nota)[Desliza para ver el primero], text(size: 30pt, weight: 700, fill: rojo-oscuro)[1 / #total])
])

// 2. El primer informe, con tres datos de contexto

#lamina(2, "Primer informe", "Ingresos y gastos de los ecuatorianos, doce años después", tam: 84pt)[
  #text(size: 42pt)[La primera encuesta nacional de ingresos y gastos de los hogares desde 2011-2012: cuánto ganan, en qué gastan y cómo cambia según ingreso y provincia.]
  #v(56pt)
  #grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 20pt,
    ..(
      ("41.184", "viviendas encuestadas"),
      ("12 años", "desde la medición anterior"),
      ("Dic 2024 – Nov 2025", "periodo de levantamiento"),
    ).map(((c, t)) => block(width: 100%, height: 250pt, fill: gris-portada, radius: 20pt, inset: 26pt)[
      #text(size: if c.len() > 8 { 38pt } else { 56pt }, weight: 800, fill: rojo-oscuro)[#c]
      #v(8pt)
      #text(size: 30pt)[#t]
    ]),
  )
  #fuente
]

// 3. Ingreso y gasto

#lamina(3, "Ingresos y gastos", "Un hogar típico con poco margen")[
  #v(70pt)
  #cifra("$889", [ingreso mensual del hogar promedio])
  #v(110pt)
  #cifra("77%", [de ese ingreso se destina a gasto])
  #fuente
]

// 4. Distribución del ingreso

#lamina(4, "Distribución del ingreso", "La mayoría de hogares gana menos de $1.000 al mes", tam: 76pt)[
  #v(50pt)
  #cifra("$620", [mediana del ingreso mensual de los hogares])
  #v(90pt)
  #cifra("7,1%", [del ingreso total lo concentra el 1% de hogares con mayores ingresos])
  #fuente
]

// 5. Gasolina: gráfico de barras por quintil

#let g4 = json("../outputs/observable/grafico4.json")
#let quintiles = ("Q5 (más rico)", "Q4", "Q3", "Q2", "Q1 (más pobre)")

#lamina(5, "Gasto en gasolina", "La gasolina es un gasto de los hogares de mayores ingresos", tam: 76pt)[
  #text(size: 34pt, weight: 700, fill: gris-titulo)[Porcentaje de hogares que compra gasolina, por quintil de ingreso]
  #v(34pt)
  #for q in quintiles {
    let r = g4.data.find(x => x.quintil == q)
    let destacado = q == "Q5 (más rico)" or q == "Q1 (más pobre)"
    grid(
      columns: (300pt, 1fr, 130pt),
      column-gutter: 18pt,
      align: horizon,
      align(right, text(size: 30pt, weight: if destacado { 700 } else { 400 })[#q]),
      block(width: 100%, height: 54pt, fill: gris-portada, radius: 6pt)[
        #block(width: r.hogares_compran * 1%, height: 54pt, radius: 6pt, fill: if q == "Q5 (más rico)" { rojo } else { rgb("#587a90") })
      ],
      text(size: 34pt, weight: 800, fill: if destacado { rojo-oscuro } else { gris-titulo })[#str(r.hogares_compran).replace(".", ",")%],
    )
    v(26pt)
  }
  #fuente
]

// 6. Cierre con enlace al informe

#lamina(6, "Lo que viene", "Un tema nuevo en cada informe", tam: 96pt)[
  #for t in ("Salud y desnutrición", "Empleo y mercado laboral", "Datos y estadística oficial", "Y más temas del desarrollo") {
    grid(
      columns: (52pt, 1fr),
      align: horizon,
      circle(radius: 10pt, fill: azul),
      text(size: 44pt)[#t],
    )
    v(44pt)
  }
  #v(40pt)
  #block(width: 100%, fill: gris-portada, radius: 20pt, inset: 34pt)[
    #text(size: 32pt, weight: 700, fill: rojo-oscuro)[Lee el informe completo]
    #v(6pt)
    #text(size: 36pt, weight: 700, fill: cian)[#repositorio]
  ]
  #v(30pt)
  #text(size: 40pt, weight: 700, fill: rojo-oscuro)[Síguenos para no perderte el siguiente.]
]
