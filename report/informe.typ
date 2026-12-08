// ============================================================
// Ingresos y gastos de los ecuatorianos, doce años después
// Author: Daniel Sánchez Pazmiño
// Purpose: Texto y estructura del Informe de investigación LIDE sobre la
//   ENIGHUR 2024-2025. Los gráficos se dibujan desde los JSON de
//   outputs/observable/ (ver graficos.typ).
// Inputs:  estilo.typ, graficos.typ, outputs/observable/grafico1-6.json
// Outputs: outputs/pdf/informe-enighur.pdf
// ============================================================

#import "estilo.typ": *
#import "graficos.typ": *

#let titulo = "Ingresos y gastos de los ecuatorianos, doce años después"
#let repositorio = "https://github.com/laboratoriolide/informe-enighur"

#set document(
  title: titulo,
  author: "Daniel Sánchez Pazmiño",
  keywords: ("ENIGHUR", "ingresos", "gastos", "hogares", "Ecuador", "INEC"),
  date: datetime(year: 2026, month: 10, day: 1),
)

#show: estilo.with(titulo)

#portada(
  [Informe de investigación LIDE · Octubre 2026],
  titulo,
  [¿Cuánto ganan los hogares de Ecuador y en qué gastan su dinero? Daniel Sánchez responde estas preguntas con la ENIGHUR 2024-2025 del INEC, la primera encuesta nacional de ingresos y gastos desde 2011-2012. El análisis compara ingresos, consumo y diferencias entre hogares según su nivel de ingreso y provincia.],
  ([#text(weight: 700, fill: gris-titulo)[Daniel Sánchez Pazmiño]], [Datos: ENIGHUR 2024-2025, INEC], [Economía]),
)

= Resumen ejecutivo

La ENIGHUR 2024-2025 es la primera medición nacional de ingresos y gastos de los hogares desde 2011-2012. Muestra un hogar típico con poco margen y diferencias grandes según ingreso y provincia.

- El hogar promedio tiene un ingreso monetario de \$889 al mes y gasta \$684, el 77% de ese ingreso. La mitad de los hogares ahorra \$69 o menos.
- La mayoría de hogares gana menos de \$1.000 al mes y la mediana es \$620. Solo 14,7% llega a \$1.500, mientras el 1% de mayores ingresos concentra 7,1% del ingreso de todos los hogares.
- Los bienes esenciales pesan más en los hogares más pobres. Por eso las alzas de precios de alimentos y del IVA los golpean con más fuerza.
- La gasolina es, sobre todo, un gasto de los hogares de mayores ingresos: la compra 60,8% del quintil más rico y 8,8% del más pobre.
- El costo de vida cambia mucho entre provincias. En Galápagos, la mediana del gasto corriente es más del doble de la nacional.
- La canasta también cambia por región: la Costa compra cebolla, tomate y verde; la Sierra, pan.

= ¿De qué sirven las encuestas de ingreso y gasto?

Las agencias estadísticas de un país reportan información crucial sobre su sociedad y economía, para así orientar mejor la toma de decisiones en todos los sectores de la sociedad. En Ecuador, dicha agencia es el Instituto Nacional de Estadística y Censos (INEC), que tiene el mandato de llevar a cabo el censo decenal, así como varias encuestas y la recolección de datos administrativos.

Uno de estos productos es la _Encuesta Nacional de Ingresos y Gastos de los Hogares Urbanos y Rurales_ (ENIGHUR). Esta encuesta es la fuente principal para comprender el ingreso y gasto de los hogares. Aunque la encuesta de empleo (ENEMDU) también recoge información sobre ingresos, la ENIGHUR ofrece un nivel de detalle mucho mayor sobre los montos y las fuentes de ingreso de los hogares, además de numerosas variables complementarias.

La ENIGHUR es especialmente importante porque es la única encuesta con información detallada sobre el gasto de los hogares. Una de las estadísticas más importantes, la inflación, depende del porcentaje de gastos dedicados a cada uno de los componentes del índice de precios al consumidor. Sin esto, es imposible calcular una tasa de inflación representativa para el consumidor promedio. La última ENIGHUR se realizó hace más de una década (2011-2012). Sin estos datos actualizados, la inflación en todos estos años, particularmente en los últimos, podría estar mal calculada.

Su nivel de detalle permite, además, abordar temas específicos, como los alimentos que los hogares compran con mayor frecuencia o las diferencias de consumo entre la Sierra y la Costa. Este informe presenta los patrones más relevantes de la ENIGHUR y varios resultados que contribuyen a comprender mejor a la sociedad ecuatoriana.

= El hogar ecuatoriano promedio gana \$889 y gasta el 77% de ese ingreso

Según la encuesta, durante 2025#nota(1), el promedio del ingreso monetario de los hogares fue de \$889#nota(2). Este promedio es un poco más optimista que el de la ENEMDU, dependiendo de cómo se lo calcule. El hogar ecuatoriano promedio tuvo 3,3 personas en 2025.

El gráfico 1 muestra cómo el ingreso de los hogares se distribuye en diferentes tipos de gasto para el hogar promedio. La gran mayoría de este ingreso se dedica a gasto corriente, con un promedio de \$642 (72,2% del total). El gasto corriente es gasto de "corto plazo"#nota(3). Un pequeño porcentaje se dedica a gasto de no consumo, es decir, impuestos, pensiones alimenticias, matriculaciones y transferencias a otros hogares o instituciones. Entre los dos rubros, el gasto total del hogar promedio llega a \$684, que es el 77% del ingreso mencionado en el título de esta sección. Además, se observa que:

- El componente de mayor peso en el presupuesto de los hogares es el gasto en alimentos y restaurantes: \$203 en promedio, lo que representa el 22,8% del ingreso y el 32% del gasto de consumo total. De acuerdo con la teoría económica y la investigación empírica, este alto porcentaje es muy común en países en desarrollo #cita[1]. Como comparación, los hogares canadienses dedicaron el 15,7% de sus gastos a comida en 2023 #cita[2].
- La categoría de vivienda y servicios representa un 7,8% del ingreso, seguida de muebles (4,4%) y vestimenta (4,5%). Estos valores, especialmente en dólares, pueden parecer relativamente bajos. Es importante recordar que aquí se promedian hogares rurales y urbanos, por lo que los valores más pequeños de los hogares rurales empujan el promedio hacia abajo.
- Los hogares han cambiado su forma de gastar, pero no de manera drástica respecto a 2012. El componente que más ha cambiado es el de vivienda y servicios, que en 2025 representa el 10,9% del gasto de consumo del hogar, frente al 7,4% en 2012 (ambas cifras como proporción del gasto de consumo, no del ingreso).
- El ahorro o diferencia entre ingresos y gastos promedio es de \$205, representando el 23,1% del ingreso#nota(4).

#grafico(
  [Ingresos y gastos promedio de los hogares, nacional, 2025],
  [Fuente: ENIGHUR 2024-2025, INEC. Nota: Todos los valores del gráfico son promedios mensuales de los hogares a nivel nacional en 2025. El tamaño promedio del hogar fue de 3,3 personas. El ahorro se calcula como la diferencia entre el ingreso monetario y los gastos del hogar. Otros incluye bebidas alcohólicas, tabaco y estupefacientes; información y comunicación; seguros y servicios financieros; y cuidado personal, previsión social y bienes diversos. "Otro gto." corresponde al gasto de no consumo. Esta categorización es propia, #link(repositorio)[revisar repositorio] para más detalles.],
  grafico-1(),
)

= La mayoría de hogares en Ecuador ganan menos de \$1.000 mensuales

La mediana del ingreso según ENIGHUR fue de \$620, lo que quiere decir que el 50% de los hogares gana hasta ese valor y el otro 50% gana más. Como el promedio nacional es mucho más alto, de \$889, esto ya anticipa una distribución sesgada hacia arriba: hay relativamente pocos hogares con ingresos altos, pero empujan el promedio hacia arriba. El gráfico 2 muestra esa distribución para 2025.

#grafico(
  [Distribución del ingreso monetario mensual de los hogares en 2025],
  [Fuente: ENIGHUR 2024-2025, INEC. Nota: Las barras muestran el porcentaje de hogares en cada tramo de ingreso. La línea punteada marca la mediana. El gráfico llega hasta el percentil 95 del ingreso monetario del hogar en 2025.],
  grafico-2(),
)

En términos generales, se observa que:

- El 71,3% de los hogares gana menos de \$1.000 al mes. Solo el 28,7% supera ese umbral, que además marca de forma aproximada la entrada al quintil más alto de ingresos.
- Análisis recientes han examinado cuántos hogares ganan \$1.500 o más #cita[3, 4]. La ENIGHUR confirma, con claridad, lo que también sugiere la ENEMDU: solo 14,7% de los hogares llega a ese nivel.
- En el extremo más alto de la distribución, el 1% de hogares gana \$4.465 mensuales o más. Ese grupo muy pequeño concentra 7,1% de todo el ingreso monetario de los hogares del país, una señal bastante nítida de la desigualdad que existe en Ecuador.
- En otras palabras, la mayor parte del país está concentrada en los primeros tramos de la distribución, mientras que la cola derecha es larga y delgada. Hay pocos hogares con ingresos muy altos, pero son suficientes para alejar marcadamente al promedio de la mediana.

= Los productos esenciales pesan más en los hogares más pobres

A propósito de las diferencias entre los hogares más ricos y pobres, es posible realizar una comparación de gastos por quintil de ingresos. El Gráfico 3 ordena a los hogares por estos grupos y muestra cómo cambia la distribución del gasto monetario total. Como es previsible, el gasto crece de manera sostenida al pasar de los hogares más pobres a los hogares más ricos.

- Entre los hogares más pobres, la canasta está mucho más comprimida: la mediana mensual en alimentos y restaurantes es de apenas \$71, en vivienda y servicios de \$15, en transporte de \$6 y en salud de \$6. Aunque los montos absolutos son bajos, esto también implica una canasta mucho más concentrada en bienes esenciales.
- En recreación y educación, la mediana entre los hogares más pobres es directamente \$0. Esto sugiere que estos hogares tienen poco margen para destinar recursos a ese tipo de bienes.
- Entre los hogares más ricos, todas las partidas se expanden: la mediana mensual sube a \$309 en alimentos y restaurantes, \$69 en vivienda y servicios, \$129 en transporte, \$54 en salud y \$64 en recreación y educación. La canasta se vuelve bastante más diversificada y menos dominada por bienes básicos.

#grafico(
  [Gasto monetario total mensual del hogar por quintil de ingreso],
  [Fuente: ENIGHUR 2024-2025, INEC. Nota: Q1 corresponde al quintil de menores ingresos y Q5 al de mayores ingresos. La línea central marca la mediana. La caja va del percentil 25 al 75 y los bigotes muestran los percentiles 10 y 90.],
  grafico-3(),
)

Este patrón es consistente con lo que encuentra la literatura económica. El Banco Mundial documenta que, conforme aumenta el gasto total, la participación de alimentos y bebidas tiende a bajar, mientras que transporte gana peso #cita[1]. La implicación para inflación es importante: no todas las familias enfrentan la misma "inflación efectiva". Un trabajo del Fondo Monetario Internacional muestra que aumentos en precios de alimentos afectan de forma desproporcionada a hogares de menores ingresos, porque esos rubros ocupan una parte mayor de su canasta y porque, ante esos choques, suelen recortar cantidad o calidad de alimentos y también gasto en salud y educación #cita[5].

Esto también explica por qué el aumento del IVA de 12% a 15%, vigente desde el 1 de abril de 2024 #cita[6], afecta en mayor medida a los hogares de menores ingresos: al ser un impuesto al consumo, y al concentrarse su gasto en bienes esenciales, su efecto es regresivo en la práctica. Por eso, cuando suben más rápido los precios de bienes esenciales, o cuando se encarece el consumo por impuestos indirectos, la presión sobre las familias más pobres es mayor.

= La gasolina es, sobre todo, un gasto de hogares de mayores ingresos

La gasolina está mucho más concentrada en los hogares de mayores ingresos que otros componentes del gasto. A nivel nacional, el gasto mensual promedio en gasolina es de \$20,5 por hogar, pero la mediana es 0. Eso quiere decir que más de la mitad de hogares no registra este gasto.

- Ese rubro representa alrededor de 3,0% del gasto monetario corriente nacional.
- Entre los hogares más pobres, el gasto promedio apenas llega a \$2,8 al mes y solo 8,8% reporta alguna compra de gasolina.
- Entre los hogares más ricos, en cambio, el promedio sube a \$55,8 y 60,8% de hogares sí registra este gasto.

#grafico(
  [Gasto mensual promedio en gasolina del hogar por quintil de ingreso],
  [Fuente: ENIGHUR 2024-2025, INEC. Nota: Gasolina incluye eco país, extra y súper. Las etiquetas muestran el gasto promedio mensual en gasolina y su proporción sobre el gasto monetario corriente total del hogar, ambos calculados sobre todos los hogares del quintil, incluyendo los que no reportan gasto en gasolina.],
  grafico-4(),
)

- Incluso entre quienes sí gastan en gasolina, las diferencias siguen siendo grandes: la mediana entre los hogares compradores es de \$23,2 entre los hogares más pobres y de \$85,8 entre los más ricos.
- Esto no significa necesariamente que los hogares pobres no usen transporte, sino que la gasolina para vehículo particular está mucho menos extendida en su canasta.

= Galápagos es la provincia donde más gastan los hogares

Los totales nacionales no reflejan por igual la realidad de cada región. Las familias de cada provincia gastan de forma distinta, tanto en cantidad como en composición. Entre los resultados principales:

- Al comparar la mediana del gasto corriente total del hogar entre provincias, Galápagos aparece claramente en primer lugar, llegando a \$1.632. Esto es más del doble de la mediana nacional.
- Después vienen Azuay con \$873 y Pichincha con \$860, claramente por encima del promedio del país. En otros análisis del INEC, Cuenca siempre está entre los lugares más costosos. Además, Cuenca es conocida como un destino popular para _expats_ de EE. UU. y Canadá. Es posible que este tipo de hogares eleve la mediana del gasto.

#grafico(
  [Mediana del gasto corriente total del hogar en las cinco provincias con valores más altos],
  [Fuente: ENIGHUR 2024-2025, INEC. Nota: El gráfico resalta el caso de Galápagos frente al resto del país.],
  grafico-5(),
)

- En Galápagos, la mediana de alimentos y restaurantes llega a \$395, frente a \$173 a nivel nacional. Este resultado es consistente con el alto costo de los alimentos en la región insular.
- La mediana en vivienda y servicios de Galápagos sube a \$87, frente a \$36 a nivel nacional.
- Pichincha también destaca por una mediana relativamente alta en vivienda y servicios con \$66 y transporte con \$51, mientras que Guayas resalta más por alimentos y restaurantes con \$207.

La distancia entre Galápagos y el resto sirve para recordar que el costo de vida no es homogéneo dentro del país. La ENIGHUR nos permite observar esta información por primera vez en muchos años, puesto que el índice de precios espacial de Galápagos no se ha realizado en una década. Si bien el gasto no es igual que el precio, porque gasto es precio por cantidad, es la mejor aproximación disponible al costo de vida en Ecuador.

= Galápagos es la provincia donde más se gasta en bebidas alcohólicas, tabaco y estupefacientes

Dentro de la gran categoría de bebidas alcohólicas, tabaco y estupefacientes, la mediana del gasto es cero en todos los quintiles de ingreso. Es decir, para la mayoría de hogares este rubro no aparece como un gasto mensual típico. Aun así, el promedio sí muestra diferencias: en el quintil más pobre el gasto medio bordea apenas \$0,9 al mes, mientras que en el quintil más rico sube a \$5,7. Sobre este gasto, también encuentro que:

- Solo alrededor de 12% de los hogares registra algún gasto en esta categoría en un mes típico.
- Entre quienes sí gastan, el desembolso medio ronda \$27,5 y la mediana \$15. También hay un perfil social muy claro: la proporción de hogares que gasta en este rubro sube de 5,8% en el quintil más pobre a 16,5% en el quintil más rico.
- Además, cuando los hogares urbanos gastan en esta categoría, el monto medio es mayor que en los rurales: \$29,4 frente a \$21,7.
- A escala provincial, Galápagos aparece como la provincia con la mediana de gasto más alta entre los hogares que sí destinan algo a esta categoría, con \$30 mensuales. Le siguen Guayas, Los Ríos y Santa Elena, con una mediana de \$21 entre sus hogares compradores. En todos los casos, el rubro sigue siendo minoritario dentro del presupuesto total del hogar.

La baja proporción de hogares que registra este gasto debe interpretarse con cautela. Existe la posibilidad de que el consumo de alcohol se encuentre en otros componentes, como restaurantes, y que además exista una connotación negativa sobre este consumo que dificulte una buena recolección de datos. Un análisis detallado de este fenómeno excede el alcance de este informe, pero constituye una línea de investigación pertinente.

= La canasta de alimentos varía entre regiones

Las bases de datos primarias de la ENIGHUR permiten observar productos concretos en las compras del hogar. La medida utilizada es el porcentaje de hogares que reportó al menos una compra del producto en la semana de referencia. La comparación por región deja ver una canasta nacional reconocible, pero también contrastes muy marcados entre Costa, Sierra y Amazonía.

- A escala nacional, la canasta de alimentos más común tiene tomate riñón, presente en 64,9% de hogares, pan común blanco con 64,4% y cebolla paiteña con 62,8%. Luego vienen huevos con 55,5% y leche entera en funda con 52,1%.
- Hay diferencias regionales notables. En la Costa dominan tomate riñón y cebolla paiteña, ambos presentes en poco más de 7 de cada 10 hogares. Después aparecen papa chola, pan común blanco y pimiento verde, todos alrededor de 59%. También resalta el plátano verde: al sumar sus dos variedades principales, aparece en 45,1% de hogares costeños.

#grafico(
  [Productos que aparecen con más frecuencia en la compra del hogar, a nivel nacional y por región],
  [Fuente: ENIGHUR 2024-2025, INEC. Nota: La presencia se mide como el porcentaje de hogares que registró al menos una compra del producto.],
  grafico-6(),
)

- En la Sierra, el producto claramente dominante es el pan común blanco: aparece en 71,7% de hogares, claramente por encima del tomate riñón con 57,8% y de los huevos con 53,5%. También destacan leche entera en funda con 51,0% y cebolla paiteña con 52,0%.
- La Amazonía u Oriente combina rasgos de ambas regiones. Tomate riñón llega a 58,5%, cebolla paiteña a 56,5% y pan común blanco a 50,0%, pero el plátano verde sube hasta 46,4%, muy cerca de los huevos, que alcanzan 47,1%.

Los datos confirman que existen patrones de consumo comunes en todo el país. Sin embargo, la composición regional varía: la Costa come cebolla, tomate y verde; la Sierra come pan; y la Amazonía se parece más a una mezcla de ambos patrones, con un peso especialmente alto del plátano verde.

= Conclusiones

La ENIGHUR 2024-2025 revela varios detalles sobre la realidad ecuatoriana. El hogar típico mantiene una situación económica frágil: el ingreso mediano del hogar es de apenas \$620 y, al mismo tiempo, una parte grande del presupuesto todavía se concentra en bienes básicos. En consecuencia, para una parte importante de la población, el alza de precios de los bienes esenciales puede afectar de forma significativa su bienestar económico.

Adicionalmente, si bien existe un promedio y una mediana nacional, el estilo de vida varía mucho en función de las circunstancias, la región e incluso la provincia. Los hogares pobres destinan mucho más de su gasto a bienes esenciales, mientras que los hogares de mayores ingresos tienen una canasta mucho más diversificada. La Costa consume una canasta de hortalizas y verde; la Sierra, una canasta donde el pan pesa más.

La ENIGHUR es una de las encuestas más exhaustivas que produce el INEC. Nos permite visualizar las realidades de diferentes hogares, realidades que, aunque están muy presentes en la mente colectiva de los ecuatorianos, hoy se confirman mediante evidencia empírica. Sin embargo, esta evidencia llega después de doce años sin una medición comparable. Sin una encuesta de ingresos y gastos actualizada, el país termina midiendo inflación, bienestar y costo de vida con información desactualizada. En suma, la estadística socioeconómica es fundamental para todos los sectores del país, y su producción oportuna y rigurosa es una responsabilidad institucional que no debe descuidarse.

Las visualizaciones de El Quantificador (#link("https://elquantificador.org/visualizaciones/")[elquantificador.org/visualizaciones]) presentan tres resultados relacionados: la distribución del ingreso del hogar, el peso de la gasolina en los hogares de mayores ingresos y la proporción de hogares que alcanza el ingreso de la canasta básica.

= Datos y metodología

- Fuente: Encuesta Nacional de Ingresos y Gastos de los Hogares Urbanos y Rurales (ENIGHUR) 2024-2025 del INEC, levantada entre diciembre de 2024 y noviembre de 2025 en 41.184 viviendas. El análisis usa los tabulados oficiales y los microdatos publicados.
- Todas las estimaciones están ponderadas con el factor de expansión del hogar. Los valores son mensuales y en dólares corrientes.
- Ingreso: ingreso monetario corriente del hogar. Excluye el ingreso no monetario (el valor estimado de lo recibido en especie), por lo que es menor que el ingreso total que reporta el INEC.
- Gasto: el gasto corriente agrupa los 13 componentes de consumo de la encuesta en ocho categorías propias. El otro gasto corresponde al gasto de no consumo (impuestos, pensiones alimenticias, matriculaciones y transferencias).
- Ahorro: diferencia entre el ingreso monetario y el gasto total del hogar. La encuesta no lo pregunta directamente.
- Quintiles: se definen con la distribución ponderada del ingreso monetario del hogar en 2024-2025.
- Productos: porcentaje de hogares que registró al menos una compra en la semana de referencia. Las variedades de un mismo producto se suman, por ejemplo la cebolla paiteña colorada y la perla.
- Las comparaciones con 2011-2012 se hacen sobre la proporción del gasto de consumo, no sobre montos en dólares.
- Datos y código: #link(repositorio)[github.com/laboratoriolide/informe-enighur].

#block(above: 22pt, below: 14pt, width: 100%, breakable: false)[
  #line(length: 100%, stroke: 3pt + rojo)
  #v(8pt)
  #text(size: 10.5pt, weight: 700, fill: gris-titulo)[Sobre este informe]
  #v(4pt)
  #set text(size: 9.4pt)
  Este informe adapta el #link("https://elquantificador.org/post/economia/2026-06-01-enighur-ingresos-gastos-ecuador/")[artículo publicado en El Quantificador] el 5 de junio de 2026 (última modificación: 1 de octubre de 2026). Los datos y el código para reproducir los resultados están en #link(repositorio)[github.com/laboratoriolide/informe-enighur]. El PDF se genera con Typst desde ese mismo repositorio (`report/informe.typ`), con los gráficos dibujados a partir de los datos que producen los scripts de R.

  *Cómo citar:* Sánchez Pazmiño, D. (2026). _Ingresos y gastos de los ecuatorianos, doce años después_. Informe de investigación LIDE. Laboratorio de Investigación para el Desarrollo del Ecuador. #link(repositorio)[#repositorio]

  #v(6pt)
  #image("recursos/logo-lide.png", width: 70pt, alt: "Laboratorio LIDE")
]

#block(width: 100%)[
  #line(length: 100%, stroke: 0.65pt + gris-linea)
  #v(6pt)
  #set text(size: 8.8pt, fill: azul-nota)
  #set par(leading: 0.5em)
  #set enum(numbering: "1.", body-indent: 6pt, spacing: 6pt, indent: 4pt)

  #text(size: 10.5pt, weight: 700, fill: gris-titulo)[Notas]
  #v(2pt)

  + El periodo de recolección de datos de la encuesta fue de diciembre de 2024 a noviembre de 2025.
  + INEC reporta un ingreso más alto con la misma encuesta, puesto que se consideran ingresos no monetarios mediante estimaciones de su valor en especie. El valor de \$889 corresponde únicamente a ingresos monetarios y es la mejor estimación disponible para este periodo.
  + Formalmente, gasto en bienes y servicios dedicado a satisfacer necesidades y deseos cotidianos.
  + Cabe recalcar que la ENIGHUR no pregunta directamente sobre el ahorro; es una variable calculada por el autor, restando los agregados y dividiendo para el número de hogares que la encuesta representa. Esta es una práctica común para el análisis de _proporciones_. Para entender mejor las tendencias de los valores en dólares, es mejor utilizar percentiles: el 50% de hogares solo ahorran hasta \$69 mensuales.

  #colbreak(weak: true)
  #block(sticky: true, below: 2pt, text(size: 10.5pt, weight: 700, fill: gris-titulo)[Referencias])

  + World Bank. (s. f.). _Global Consumption Database: What the Data Tell Us_. World Bank. #link("https://datatopics.worldbank.org/consumption/market")
  + Statistics Canada. (2025, mayo 21). _Survey of Household Spending, 2023_. Government of Canada. #link("https://www150.statcan.gc.ca/n1/daily-quotidien/250521/dq250521a-eng.htm")
  + La Hora. (2026, mayo 13). _Solo 14% de hogares en Ecuador supera los \$1.500 al mes_. #link("https://www.lahora.com.ec/economia/solo-14-de-hogares-en-ecuador-supera-los-1.500-al-mes-20260513-0008.html")
  + Lupa. (2026). _Ingreso familiar en Ecuador_. #link("https://lupa.com.ec/explicativos/ingreso-familiar-ecuador/")
  + Amaglobeli, D., Gu, M., Hanedar, E., Hong, G. H., & Thévenot, C. (2023). _Policy responses to high energy and food prices_ (IMF Working Paper 23/74). International Monetary Fund. #link("https://www.imf.org/-/media/files/publications/wp/2023/english/wpiea2023074-print-pdf.pdf")
  + Primicias. (2024, abril 1). _Ecuador: El IVA al 15% está vigente desde este lunes 1 de abril_. #link("https://primicias.ec/noticias/economia/iva15-ecuador-alza-1abril-productos-suben")
]
