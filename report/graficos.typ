// ============================================================
// Gráficos del Informe de investigación LIDE
// Author: Daniel Sánchez Pazmiño
// Purpose: Dibujar los seis gráficos del informe desde los JSON que
//   escribe code/analysis/08_export_observable_json.R. Ningún valor
//   está escrito a mano aquí: cada barra, caja y celda sale del JSON.
// Inputs:  outputs/observable/grafico1.json ... grafico6.json
// Outputs: Funciones grafico-1 ... grafico-6 que usa informe.typ
// ============================================================

#import "estilo.typ": *

// Los gráficos se diseñaron en un lienzo de 666 unidades de ancho. Una
// unidad mide 0,75 pt, que es lo que cabe en el ancho del texto.

#let escala = 0.75
#let u(v) = v * escala * 1pt

// Formato en español: punto para los miles y coma para los decimales.

#let miles(n) = {
  let s = str(int(calc.round(n)))
  let r = ""
  for (i, c) in s.clusters().enumerate() {
    if i > 0 and calc.rem(s.len() - i, 3) == 0 { r += "." }
    r += c
  }
  r
}

#let usd(n) = "$" + miles(n)

#let dec(x) = {
  let s = str(calc.round(x, digits: 1))
  if "." not in s { s += ".0" }
  s.replace(".", ",")
}

#let usd-dec(x) = "$" + dec(x)

#let pct(x) = dec(x) + "%"

// Texto ubicado por su línea base, con anclaje a la izquierda, al centro
// o a la derecha del punto (x, y) del lienzo.

#let rotulo(x, y, cuerpo, ancla: left, tam: 11, peso: 400, color: azul-nota) = {
  let w = 280
  let dx = if ancla == right { x - w } else if ancla == center { x - w / 2 } else { x }
  place(top + left, dx: u(dx), dy: u(y), box(
    width: u(w),
    align(ancla, text(
      size: u(tam), weight: peso, fill: color,
      top-edge: "baseline", bottom-edge: "baseline", cuerpo,
    )),
  ))
}

#let linea(x1, y1, x2, y2, color: gris-linea, grosor: 1, trazo: none) = place(
  top + left,
  line(start: (u(x1), u(y1)), end: (u(x2), u(y2)), stroke: (
    paint: color, thickness: u(grosor) , dash: trazo,
  )),
)

#let barra(x, y, w, h, relleno, borde: none, radio: 0) = place(
  top + left, dx: u(x), dy: u(y),
  rect(width: u(w), height: u(h), fill: relleno, stroke: borde, radius: u(radio)),
)

// Gráfico 1. Del ingreso monetario al gasto corriente y sus componentes.

#let grafico-1() = {
  let d = json("../outputs/observable/grafico1.json")
  let nodos = d.nodes
  let enlaces = d.links
  let esc = 289.4 / nodos.at(0).value
  let hueco-medio = 64
  let hueco-der = 29.8
  let oscuro = rgb("#5a5a5e")

  // Posición vertical de cada nodo: apilados desde y = 4 con un hueco fijo
  // entre ellos en cada columna.

  let medios = nodos.filter(n => n.stage == 1)
  let derecha = nodos.filter(n => n.stage == 2)
  let pos = (root: (4, nodos.at(0).value * esc))
  let y = 4
  for n in medios {
    pos.insert(n.node_id, (y, n.value * esc))
    y += n.value * esc + hueco-medio
  }
  y = 4
  for n in derecha {
    pos.insert(n.node_id, (y, n.value * esc))
    y += n.value * esc + hueco-der
  }

  let colores-medio = (rgb("#c9d6de"), rgb("#dde1e5"), rgb("#a6dded"))
  let x-raiz = 82
  let x-medio = 300
  let x-der = 462

  box(width: u(666), height: u(425), {
    // Bandas de flujo: raíz a medio y medio a derecha.
    let desde-raiz = 4
    for (i, e) in enlaces.filter(e => e.source == "root").enumerate() {
      let alto = e.value * esc
      let (ty, _) = pos.at(e.target)
      let xm = (x-raiz + x-medio) / 2
      place(top + left, curve(
        fill: colores-medio.at(i), stroke: none,
        curve.move((u(x-raiz), u(desde-raiz))),
        curve.cubic((u(xm), u(desde-raiz)), (u(xm), u(ty)), (u(x-medio), u(ty))),
        curve.line((u(x-medio), u(ty + alto))),
        curve.cubic((u(xm), u(ty + alto)), (u(xm), u(desde-raiz + alto)), (u(x-raiz), u(desde-raiz + alto))),
        curve.close(mode: "straight"),
      ))
      desde-raiz += alto
    }
    let desde-gasto = 4
    for e in enlaces.filter(e => e.source == "mid-1") {
      let alto = e.value * esc
      let (ty, _) = pos.at(e.target)
      let xm = (x-medio + 10 + x-der - 10) / 2
      let relleno = if e.target == "right-1" { rgb("#f9bdc0") } else { rgb("#dce3e8") }
      place(top + left, curve(
        fill: relleno, stroke: none,
        curve.move((u(x-medio + 10), u(desde-gasto))),
        curve.cubic((u(xm), u(desde-gasto)), (u(xm), u(ty)), (u(x-der), u(ty))),
        curve.line((u(x-der), u(ty + alto))),
        curve.cubic((u(xm), u(ty + alto)), (u(xm), u(desde-gasto + alto)), (u(x-medio + 10), u(desde-gasto + alto))),
        curve.close(mode: "straight"),
      ))
      desde-gasto += alto
    }

    // Nodos (barras verticales).
    barra(x-raiz - 10, 4, 10, nodos.at(0).value * esc, oscuro)
    for n in medios { barra(x-medio, pos.at(n.node_id).at(0), 10, n.value * esc, oscuro) }
    for n in derecha {
      let relleno = if n.node_id == "right-1" { rojo } else { oscuro }
      barra(x-der, pos.at(n.node_id).at(0), 10, n.value * esc, relleno)
    }

    // Rótulos de la raíz.
    let cy = 4 + nodos.at(0).value * esc / 2
    rotulo(64, cy - 10, "Ingreso", ancla: right, tam: 12, peso: 600, color: oscuro)
    rotulo(64, cy + 5, "monetario", ancla: right, tam: 12, peso: 600, color: oscuro)
    rotulo(64, cy + 22, usd(nodos.at(0).value), ancla: right, tam: 13, peso: 800, color: oscuro)

    // Rótulos del medio: gasto corriente, otro gasto y ahorro.
    let (n1, n2, n3) = medios
    let (y1, h1) = pos.at(n1.node_id)
    rotulo(191, y1 + h1 / 2 - 4, "Gasto corriente", ancla: center, tam: 12.5, peso: 700, color: rgb("#2e4656"))
    rotulo(191, y1 + h1 / 2 + 13, usd(n1.value) + " · " + pct(100 * n1.share), ancla: center, tam: 12, color: rgb("#2e4656"))
    let (y2, h2) = pos.at(n2.node_id)
    rotulo(294, y2 + h2 + 13.3, "Otro gto.", ancla: right, tam: 12, peso: 700, color: oscuro)
    rotulo(294, y2 + h2 + 27.3, usd(n2.value) + " · " + pct(100 * n2.share), ancla: right, tam: 12, color: oscuro)
    let (y3, h3) = pos.at(n3.node_id)
    let origen-ahorro = 4 + (n1.value + n2.value) * esc + n3.value * esc / 2
    let yc-ahorro = (origen-ahorro + y3 + h3 / 2) / 2
    rotulo(206, yc-ahorro + 14.3, "Ahorro", ancla: center, tam: 12.5, peso: 700, color: rgb("#023e50"))
    rotulo(206, yc-ahorro + 30.3, usd(n3.value) + " · " + pct(100 * n3.share), ancla: center, tam: 12, color: rgb("#023e50"))

    // Rótulos de los ocho componentes del gasto corriente.
    for n in derecha {
      let (ny, nh) = pos.at(n.node_id)
      let cy = ny + nh / 2
      rotulo(480, cy - 2, n.label, tam: 12, peso: 700, color: oscuro)
      rotulo(480, cy + 12, usd(n.value) + " · " + pct(100 * n.share), tam: 11.5)
    }
  })
}

// Gráfico 2. Distribución del ingreso monetario mensual del hogar.

#let grafico-2() = {
  let d = json("../outputs/observable/grafico2.json")
  let base = 222
  let alto-pct = 196 / 12
  let ancho-tramo = 24.64
  let x0 = 44

  box(width: u(666), height: u(262), {
    for p in (0, 3, 6, 9, 12) {
      let yy = base - p * alto-pct
      linea(x0, yy, 660, yy, color: rgb("#d3d5d9"))
      rotulo(36, yy + 4, str(p) + "%", ancla: right, tam: 11)
    }
    for b in d.data {
      let h = b.porcentaje * alto-pct
      barra(x0 + b.xmin / 100 * ancho-tramo + 1, base - h, 22.6, h, rgb("#587a90"))
    }
    for v in (0, 500, 1000, 1500, 2000, 2500) {
      rotulo(x0 + v / 100 * ancho-tramo, 239, "$" + miles(v), ancla: center, tam: 11)
    }
    rotulo(352, 258, d.config.x_label, ancla: center, tam: 11)

    // Mediana: línea punteada con su rótulo.
    let m = d.config.reference_lines.mediana
    let xm = x0 + m.value / 100 * ancho-tramo
    linea(xm, 20, xm, base, color: rojo-oscuro, grosor: 1.5, trazo: (4pt * escala, 3pt * escala))
    rotulo(xm + 6, 30, m.label, tam: 11.5, peso: 700, color: rojo-oscuro)
  })
}

// Gráfico 3. Gasto monetario total por quintil de ingreso: mediana,
// percentiles 25 y 75 (caja) y percentiles 10 y 90 (bigotes).

#let grafico-3() = {
  let d = json("../outputs/observable/grafico3.json")
  let base = 262
  let por-dolar = (262 - 19.7) / 2500
  let ejey(v) = base - v * por-dolar
  let rellenos = (rgb("#e6edf2"), rgb("#ccdae3"), rgb("#b1c5d3"), rgb("#97b0c2"), rgb("#7c9bb1"))
  let azul-caja = rgb("#587a90")

  box(width: u(666), height: u(300), {
    for v in (0, 500, 1000, 1500, 2000, 2500) {
      linea(58, ejey(v), 660, ejey(v), color: rgb("#d3d5d9"))
      rotulo(50, ejey(v) + 4, "$" + miles(v), ancla: right, tam: 11)
    }
    for (i, q) in d.data.enumerate() {
      let cx = 118.2 + i * 120.4
      linea(cx, ejey(q.p90), cx, ejey(q.p10), color: azul-caja, grosor: 1.5)
      linea(cx - 12, ejey(q.p10), cx + 12, ejey(q.p10), color: azul-caja, grosor: 1.5)
      linea(cx - 12, ejey(q.p90), cx + 12, ejey(q.p90), color: azul-caja, grosor: 1.5)
      barra(cx - 31, ejey(q.p75), 62, ejey(q.p25) - ejey(q.p75), rellenos.at(i), borde: u(1) + azul-caja, radio: 3)
      linea(cx - 31, ejey(q.p50), cx + 31, ejey(q.p50), color: rojo-oscuro, grosor: 2.5)
      if i == 4 {
        rotulo(cx - 37, ejey(q.p50) + 4, "$" + miles(q.p50), ancla: right, tam: 12, peso: 700, color: rojo-oscuro)
      } else {
        rotulo(cx, ejey(q.p90) - 5.6, "$" + miles(q.p50), ancla: center, tam: 12, peso: 700, color: rojo-oscuro)
      }
      rotulo(cx, 280, q.quintil, ancla: center, tam: 12, color: gris-texto)
    }
    rotulo(359, 298, d.config.x_label, ancla: center, tam: 11)
  })
}

// Filas de barras horizontales con un rótulo a la izquierda y un valor a
// la derecha; las usan los gráficos 4 y 5.

#let filas-barras(filas, maximo, alto, col-rotulo, col-valor, fuente-tam: 9.4pt) = {
  grid(
    columns: (col-rotulo, 1fr, col-valor),
    column-gutter: 9pt,
    row-gutter: 8pt,
    align: (right + horizon, left + horizon, left + horizon),
    ..for f in filas {
      (
        text(size: fuente-tam, weight: f.at("peso", default: 400), f.rotulo),
        layout(size => box(
          width: 100%, height: alto, fill: rgb("#f3f5f7"), radius: 2pt,
          align(left, box(width: size.width * f.valor / maximo, height: alto, fill: f.color, radius: 2pt)),
        )),
        text(size: fuente-tam, f.texto),
      )
    },
  )
}

// Gráfico 4. Gasto mensual promedio en gasolina por quintil de ingreso.

#let grafico-4() = {
  let d = json("../outputs/observable/grafico4.json")
  let orden = d.config.category_order
  let fila(nombre) = {
    let r = d.data.find(x => x.quintil == nombre)
    let nacional = nombre == "Nacional"
    (
      rotulo: nombre,
      peso: if nacional { 700 } else { 400 },
      valor: r.gasto,
      color: if nombre == "Q5 (más rico)" { rojo } else if nacional { gris-titulo } else { rgb("#587a90") },
      texto: [#text(weight: 700, usd-dec(r.gasto)) · #pct(r.participacion) del gasto],
    )
  }
  let quintiles = orden.slice(0, 5).map(fila)
  filas-barras(quintiles, 60, 15pt, 84pt, 112pt)
  v(2pt)
  line(length: 100%, stroke: 0.6pt + rgb("#d3d5d9"))
  v(2pt)
  filas-barras((fila("Nacional"),), 60, 15pt, 84pt, 112pt)
}

// Gráfico 5. Mediana del gasto corriente total en cinco provincias.

#let grafico-5() = {
  let d = json("../outputs/observable/grafico5.json")
  let referencia = d.config.reference_x
  let maximo = 1700
  let col-rotulo = 75pt
  let col-pista = 315pt
  let separacion = 9pt
  let filas = d.data.enumerate().map(((i, r)) => (
    rotulo: r.provincia,
    valor: r.mediana,
    color: if i == 0 { rojo } else { rgb("#587a90") },
    texto: text(weight: 700, usd(r.mediana)),
  ))
  block(width: 100%, breakable: false)[
    #grid(
      columns: (col-rotulo, col-pista, 1fr),
      column-gutter: separacion,
      row-gutter: 8pt,
      align: (right + horizon, left + horizon, left + horizon),
      ..for f in filas {
        (
          text(size: 9.4pt, f.rotulo),
          box(width: 100%, height: 16.5pt, fill: rgb("#f3f5f7"), radius: 2pt,
            align(left, box(width: 100% * f.valor / maximo, height: 16.5pt, fill: f.color, radius: 2pt))),
          text(size: 9.4pt, f.texto),
        )
      },
    )
    #place(top + left, dx: col-rotulo + separacion + col-pista * referencia / maximo, dy: -3pt,
      line(angle: 90deg, length: 5 * 16.5pt + 4 * 8pt + 6pt, stroke: (paint: gris-titulo, thickness: 1.1pt, dash: "dashed")))
    #v(2pt)
    #align(left, pad(left: col-rotulo + separacion + col-pista * referencia / maximo + 6pt,
      text(size: 8.6pt, weight: 700, fill: gris-titulo, d.config.reference_label)))
  ]
}

// Gráfico 6. Productos de la compra del hogar, nacional y por región.

#let grafico-6() = {
  let d = json("../outputs/observable/grafico6.json")
  let regiones = d.config.x_domain
  let productos = d.config.y_domain
  let nombres = ("Leche entera": "Leche entera en funda")
  let color-celda(p) = if p >= 70 { rgb("#4f6e82") } else if p >= 50 { rgb("#9db5c4") } else if p >= 35 { rgb("#c6d5df") } else if p >= 20 { rgb("#e1e9ee") } else { rgb("#f3f6f8") }
  table(
    columns: (118pt, 1fr, 1fr, 1fr, 1fr),
    stroke: 1.5pt + white,
    inset: (y: 5.5pt, x: 4pt),
    align: (x, y) => if x == 0 { right + horizon } else { center + horizon },
    table.header(
      [], ..regiones.map(r => text(weight: 700, fill: gris-titulo, size: 9.4pt, r)),
    ),
    ..for prod in productos {
      (text(size: 9.4pt, weight: 500, fill: gris-titulo, nombres.at(prod, default: prod)),)
      for reg in regiones {
        let r = d.data.find(x => x.producto == prod and x.region == reg)
        (table.cell(
          fill: color-celda(r.porcentaje),
          text(size: 9.4pt, weight: 600, fill: if r.porcentaje >= 70 { white } else { black }, pct(r.porcentaje)),
        ),)
      }
    },
  )
}
