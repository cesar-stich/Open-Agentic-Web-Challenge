# Investigación antes de elegir la idea

Hecha el 24 dic 2026. Fuentes: la [lista oficial](https://github.com/cognizant-ai-labs/agentic-web/blob/main/docs/agentic_websites.md)
de ese día (299 filas, leídas todas), los archivos públicos de cada sitio, búsquedas en GitHub y prensa.

**En corto**

- Hay mucha gente y buen nivel: 299 sitios en la lista, 36 pedidos de cambio abiertos en el repo oficial y más
  proyectos en GitHub que aún no están en la lista.
- Lo básico ya lo hacen casi todos: consentimiento, código que decide, sitios que se llaman entre sí. Eso ya no distingue.
- Lo poco usado: una **pantalla compartida** donde persona y agente trabajan sobre lo mismo. Es lo que más se repite
  entre los ganadores de un concurso parecido.
- Sigue sin aparecer ningún proyecto de Perú. Con las palabras buscadas, de Latinoamérica solo salió Prazo Certo (Brasil).
- Se recomendó la pollada y se descartó el mismo día. Las ideas vigentes están en [ideas/](ideas/README.md).

## 1. Qué están haciendo los demás

Los temas se agruparon leyendo la lista, así que las cantidades son aproximadas.

| Tema | Qué tan lleno | Ejemplos |
| --- | --- | --- |
| Revisar si un agente es seguro o de fiar, directorios, verificadores | Llenísimo, unos 50 | Agent Customs, Gatehouse, Rayo, Petri |
| Compras, proveedores, cotizaciones, negociar | Muy lleno | OpenRFQ, Shop Around, Firm Offer, SokoRelay |
| Tienda o mercado de barrio | Lleno, sobre todo fuera de la lista | Lantern Lane, Oja Lagos, Haysel, varios *warung* de Indonesia |
| Salud, medicinas, alimentos, seguros médicos | Lleno | RxGuard, LabelLens, ClaimLens, MedBill Shield |
| Viajes y derechos del pasajero | Lleno; cinco sitios solo de vuelos retrasados | FlightRights, WayWeave, TripMesh |
| Herramientas para programadores | Lleno | Shutdown Clerk, QueryGuard, SpecDrift |
| Estafas y préstamos | Medio, y muy bien hechos | Ask the Sender, Nijama, Pinjam Aman, First Hour |
| Trámites y papeles | Medio | Ankommen (Alemania), Soi (Vietnam a Japón), One Notice |
| Sangre | Dos proyectos | PlateletFlow, Blood Bridge |
| Educación | Medio | Trido, SciLab 12, Hitokoto |
| Recaudar fondos entre vecinos, abrir un negocio | **Nada en la lista** | - |

## 2. Funciones que podemos aprovechar

Cuántos sitios la mencionan en su descripción (de 299; se contó por palabras, así que es una aproximación).

| Función | Cuántos | Quién la hace bien | ¿Nos sirve? |
| --- | --- | --- | --- |
| Otros sitios pueden llamarlo | 200 | casi todos | Obligatorio en la práctica |
| Pide permiso antes de contactar o actuar | 157 | Overlap, Broomwagon | Obligatorio, y con texto claro |
| Funciona sin clave de IA | 108 | Ask the Sender, Nijama | Sí: el jurado lo prueba al instante |
| Firmas o huellas digitales | 90 | Firm Offer, Chit | Solo si la idea lo pide |
| Los datos privados no salen | 85 | One Notice muestra qué ve cada quién | Sí, con un dibujo así de simple |
| El código decide, no el modelo | 72 | Jeonse Guard, Mendby | Sí, para todo lo que sea plata |
| Exporta algo listo (carta, tarjeta, archivo) | 50 | Ankommen, Pide el expediente | Sí: deja un resultado en la mano |
| Negociar con precio secreto | 27 | Guild Street, Mandate Desk | Opcional; a los organizadores les interesa |
| Varios idiomas | 21 | Soi, Jeonse Guard | Sí: español e inglés |
| Voz | 7 | Trido, VoiceLoom | Poco usada, pero da trabajo |
| Foto | 5 | Reading Desk | Poco usada; hay que programarla aparte |
| Avisar cuando algo cambia | 2 | W3GENT | Poco usada, pero necesita servidor |

Otras cinco que vale copiar como idea, no como código:

- **Un control que cambia el resultado al instante.** En Broomwagon mueves una barra y ves si te alcanza el tiempo.
- **Ejemplos listos para tocar**, incluido uno que sale mal. Los tienen Soi, Nijama y Jeonse Guard.
- **Una plantilla y un archivo por sitio aliado.** Broomwagon creó su segunda carrera con un solo JSON. Sirve de aporte a la comunidad.
- **Datos públicos copiados con fecha.** Mendby usa datos reales de Nueva York y dice de qué día son.
- **Mostrar el mensaje exacto** que se envió al otro sitio, como Ask the Sender.

## 3. Los más fuertes

Vistos en pantalla (16 sitios) y leídos sus archivos de agentes. "Sin clave" = lo probamos el 24 dic y respondió.
El orden es criterio nuestro, no hay puntajes públicos.

| Sitio | Por qué es fuerte | Sin clave | Por dónde ganarle |
| --- | --- | --- | --- |
| [Ask the Sender](https://ask-the-sender.github.io/) | "No toques el enlace, pregunta a la empresa". Se entiende en 5 segundos | Sí, 1.5 s | Las empresas son inventadas |
| [Broomwagon](https://broomwagon.pages.dev/) | Dibujo animado y barra que cambia todo | Sí, con permiso previo | Público pequeño (corredores) |
| [Soi](https://soi-light-table.pages.dev/) | Problema humano y serio, muy buen diseño, paga el modelo | No lo terminamos de probar | Texto denso |
| [Mendby](https://mendby.pages.dev/) | Datos reales, tres partes en tres sitios | Sí | Pantalla cargada |
| [Jeonse Guard](https://jeonse-guard.pages.dev/) | Problema local bien explicado para extranjeros | No se vio respuesta en nuestra prueba | Mucho texto |
| [Nijama](https://nijama.tnjobs.site/) | Compara con sueldos reales de avisos abiertos | Sí | Solo da un veredicto |
| [Guild Street](https://guildstreet.site/) | Parece un videojuego; negocia entre freelancers | Paga el modelo; no completamos la prueba | Cuesta entender para qué sirve |
| [One Notice](https://one-notice.sweet-mode-34ca.workers.dev/) | "Te mudaste: avisa una vez". Explica la privacidad con un dibujo | Solo vimos la portada | Organizaciones inventadas |
| [Ankommen](https://ankommen-desk.pages.dev/) | Cada oficina es un sitio y ordena los pasos | El chat pide clave | Es información, no acción |
| [Overlap](https://overlap-ana.vercel.app/), [Lantern Lane](https://jottuyhoa2-beep.github.io/night-market-agents/), [Second Helping](https://second-helping-delta.vercel.app/) | Ver la [tarea 002](tareas/002-ver-otros-proyectos.md) | Ver la tarea | Ver la tarea |

**Cómo están hechos.** De 20 sitios destacados que leímos, casi todos tienen de 1 a 3 agentes con instrucciones cortas
y llaman a 2, 3 o 4 sitios aliados. No hace falta una red grande.

**Repositorios abiertos.** 88 de los sitios enlazan a GitHub en su portada. Con licencia que permite reutilizar citando la
fuente: Overlap, Soi, Ankommen, Lantern Lane, Gatehouse, Rayo e Hitokoto (Apache 2.0); Mendby, Second Helping y
Harborlight (MIT). Shop Around usa GPL, que obliga a publicar lo derivado con la misma licencia. En Agent Customs y Lostline
GitHub no reconoce una licencia estándar: leerla antes de usar algo.

## 4. Lo que ya existe fuera del concurso

- **Navegadores y asistentes que compran por ti.** Google lanzó un protocolo abierto de compras (UCP) en enero de 2026.
  OpenAI [retrocedió con su pago dentro de ChatGPT](https://www.hypotenuse.ai/blog/chatgpts-instant-checkout-the-next-phase-of-agentic-commerce)
  en marzo. Son fuentes secundarias. "Un asistente que compra" ya no sorprende.
- **WebMCP:** propuesta para que una página ofrezca herramientas a los agentes. Se parece a las "acciones del sitio" de aquí,
  pero no trae agentes propios ni conversación entre sitios.
- **En Perú** ya hay asistentes de una sola entidad: [LIA del MTC](https://dplnews.com/?p=317715),
  [MarIA de Juntos](https://elperuano.pe/noticia/295134-maria-el-chatbot-con-inteligencia-artificial-del-programa-juntos-que-orientara-las-24-horas)
  (español y quechua), Sofía de SUNAT. Ninguno que hayamos visto coordina varias entidades.

## 5. Qué valoran los jueces

- **Babak Hodjat (Cognizant)** impulsa que [el código cierre los tratos, no el modelo](https://www.cognizant.com/us/en/ai-lab/blog/ai-agent-negotiation-open-agentic-web),
  y que nadie revele su límite de precio.
- **Cognizant** repite que un [negocio pequeño debe hablar por sí mismo](https://www.cognizant.com/us/en/ai-lab/blog/world-wide-agentic-web),
  sin depender de una gran plataforma. Una idea con negocios chicos encaja de lleno.
- **MIT (Ramesh Raskar)** habla de agentes portables, que se puedan inspeccionar y que usen recursos autorizados por el usuario.
- **AI Commons** (otra jueza) pide registrar las fuentes que usa cada agente.
- Los ganadores se anuncian en [Davos, en enero](https://www.cognizant.com/us/en/ai-lab/blog/open-agentic-web-challenge): ayuda una historia que se cuente bien ante cualquier público.

## 6. Qué ganó en concursos parecidos

**[WebMCP Challenge](https://openai.com/webmcp-challenge/)** (OpenAI, septiembre 2026, 10 ganadores). En nuestra lectura, en 9 de 10 la persona y
el agente trabajan **sobre lo mismo en pantalla**: planos de casas, mesas de una boda, ramos de flores, un mapa, un cuaderno. MASIL
ayuda a adultos mayores coreanos con caligrafía y un juego tradicional: muy local y muy humano.

**[NANDAHack](https://www.media.mit.edu/posts/mit-media-lab-and-hcltech-host-nandahack-to-advance-agentic-ai-innovation/)** (MIT, julio 2026, más de 125 entregas completas).
Primero, AgentPress: una redacción autónoma donde un código reparte el dinero de forma exacta. Segundo, una "constitución" para un pueblo
de agentes. Tercero, una trampa para probar la seguridad.

**Lección:** ganan cosas que se ven y se tocan, con reglas exactas por debajo. Casi nadie gana con un chat y un informe.

No pudimos ver los videos ganadores ni las páginas de Devpost desde la nube (error 403): queda en la [tarea 003](tareas/003-videos-ganadores.md).

## 7. Problemas reales en Perú

| Problema | Dato | Fuente |
| --- | --- | --- |
| Pagar un tratamiento | Vecinos y colegas hacen polladas: S/ 15 el plato en un mercado de Arequipa, para quimioterapia | [Radio Yaraví](https://radioyaravi.org.pe/noticia/regional/mercado-san-camilo-organiza-pollada-solidaria-para-ayudar-a-companera-con-cancer/), [Prensa Regional](https://prensaregional.pe/organizan-pollada-solidaria-para-ayudar-a-nino-de-5-anos-con-tumor-cerebral/) |
| Abrir un negocio | 3,853 horas de trámites frente a 1,638 de promedio; la licencia municipal y Defensa Civil son 1,879 | [Infobae](https://www.infobae.com/peru/2026/10/28/peru-segundo-entre-los-paises-mas-burocraticos-en-ranking-global-abrir-una-empresa-toma-hasta-3853-horas/) |
| Reclamos a empresas | 30,348 en el primer trimestre de 2026; telecomunicaciones, 4,750 | [Gan@Más](https://revistaganamas.com.pe/mas-de-30-mil-peruanos-reclamaron-ante-el-indecopi-en-el-primer-trimestre-de-2026/) |
| Falta de medicinas | Más de 1,400 recetas diarias sin atender en EsSalud Ayacucho | [El Búho](https://elbuho.pe/2026/05/mas-de-1-400-recetas-diarias-no-son-atendidas-en-essalud-ayacucho-alerta-defensoria/) |

No encontramos cuánto recauda una pollada en promedio ni una app dedicada a organizarlas. Que no salga en la búsqueda no prueba que no exista.

## 8. Datos abiertos: qué responde

Probado desde la nube el 24 dic 2026.

| Fuente | ¿Responde? | ¿La página puede leerla directo? |
| --- | --- | --- |
| [datosabiertos.gob.pe](https://www.datosabiertos.gob.pe/) (3,658 conjuntos) | Sí | No: hay que copiar los datos al sitio. Muchos son viejos; revisar fecha |
| Sismos (IGP), precios (BCRP) | Sí | No, igual que arriba |
| Banco Mundial | Sí | Sí |
| Precios de medicinas (DIGEMID) | No (403) | No comprobado. Riesgo alto para una idea de farmacias |
| Precios de mercados mayoristas (SISAP) | No (503) | No comprobado |

## 9. Límites técnicos y costo

- **Texto:** el código oficial solo manda texto al modelo. Para **fotos o voz** hay que programarlo en nuestra página.
- **Costo:** con Claude Haiku 5.5 en OpenRouter ($0.10 y $0.50 por millón de tokens de entrada y salida), un mensaje que consulte a tres sitios
  costaría cerca de $0.003. Es un cálculo con supuestos (16,000 tokens de entrada y 2,000 de salida), no una medición. Mil mensajes serían unos $3: podemos pagarlo y no pedir clave.
- **Modelo gratis:** 20 solicitudes por minuto y 50 al día. No alcanza para el jurado.

**Novedades del repo oficial**

- El recorte de la tarjeta de permiso (issue 384) **ya tiene arreglo propuesto** ([PR 385](https://github.com/cognizant-ai-labs/agentic-web/pull/385)). Ya no es un aporte libre.
- También hay propuestas para WebMCP ([PR 107](https://github.com/cognizant-ai-labs/agentic-web/pull/107)) y para accesibilidad del chat ([PR 137](https://github.com/cognizant-ai-labs/agentic-web/pull/137)).

## Ideas que salen de todo esto

Puntaje de 1 a 5, a criterio nuestro: implementación / diseño / impacto / originalidad.

### A. Pollada: organiza tu actividad solidaria (descartada) · 4 / 5 / 4 / 5

- **Quién:** la familia o los vecinos que juntan plata para una operación o un tratamiento.
- **Hoy:** cotizan por WhatsApp, calculan a ojo y llevan las tarjetas en un cuaderno.
- **Qué hace:** dices "necesito juntar S/ 3,000 para el sábado 23". Tu asistente pregunta, con permiso, al puesto de pollo, al de papas y carbón, y al local,
  cada uno con su propio sitio. El código calcula cuántas tarjetas vender y a cuánto. Todo se ve en un tablero que mueves con la mano.
- **Resultado:** plan de compras, tarjetas para imprimir y control de ventas.
- **Video:** mueves el precio de S/ 15 a S/ 20 y ves cuántas tarjetas faltan; llega la oferta del puesto y la meta se pone verde.
- **A favor:** no hay nada igual en la lista. Junta negocios chicos, cuentas exactas y pantalla compartida.
- **En contra:** los puestos serían inventados al inicio. MeetupWeave organiza reuniones y es lo más cercano. Hay que explicar qué es una pollada a un jurado extranjero
  ([ya hay artículo en inglés](https://en.wikipedia.org/wiki/Peruvian_pollada)).
- **Primero hay que probar:** hablar con dos personas que hayan organizado una y pedirles sus números reales.

### B. Antes de alquilar tu local · 4 / 3 / 5 / 4

- **Quién:** quien va a poner una bodega o cafetería.
- **Qué hace:** antes de firmar el alquiler, pregunta a la municipalidad, Defensa Civil y SUNAT (cada una en su sitio) si ese rubro va en esa zona, qué pasos siguen y en qué orden.
- **En contra:** se parece a Ankommen, los sitios de las entidades serían nuestros y un dato mal puesto perjudica a alguien. No hemos encontrado datos de zonificación listos para usar.

### C. Reclama bien · 4 / 3 / 4 / 2

- **Quién:** a quien el banco o la telefónica le cobró de más.
- **Qué hace:** ordena las pruebas, calcula plazos y redacta el reclamo.
- **En contra:** Owed (India), ReturnRights y cinco sitios de vuelos ya hacen algo parecido.

### D. Acompañante en quechua para la posta · 2 / 4 / 5 / 5

- **Quién:** un adulto mayor que habla quechua y va a una cita.
- **Qué hace:** por voz, prepara qué contar y explica las indicaciones.
- **En contra:** es salud, y no podemos asegurar la calidad del quechua sin alguien que lo hable. Muy riesgosa para 18 días.

**Descartadas:** puestos de mercado (Lantern Lane y muchos más), sangre (ya hay dos), medicinas (sin datos confirmados), seguridad de agentes (llenísimo).

## Qué no se pudo averiguar

- Quién va ganando: no hay puntajes públicos.
- Quienes no están en la lista ni tienen un repo que lo mencione.
- No revisamos el código completo de los repositorios: leímos sus archivos de agentes publicados y probamos páginas.

## Problemas inusuales: quién los ataca y qué nadie toca

Leí las descripciones de los 294 sitios de la lista el 24 de diciembre (hora de Perú). No revisé su código.

| Proyecto | Problema poco común |
| --- | --- |
| [Like Her](https://hk-cognizant-agenticweb.fly.dev/lh/) | ¿La medicina que le dan a mi abuela se probó en gente como ella? |
| [Al límite](https://al-limite-agent.vercel.app/) | Contratos públicos de España que se amontonan justo bajo el límite legal |
| [Svitlo Planner](https://kolesnichenko575-boop.github.io/svitlo-planner/) | Organizar la casa con los cortes de luz de Ucrania |
| [Reading Desk](https://changgi.github.io/reading-desk/) | Letras que faltan en documentos históricos coreanos |
| [Broomwagon](https://broomwagon.pages.dev/) | Cuánto puedes bajar el ritmo antes de que te saquen de una carrera |
| [Second Helping](https://second-helping-delta.vercel.app/) | Llevar la comida que sobró hoy a un comedor |
| [Recalled?](https://chen931222.github.io/recalled/) | Cosas de bebé de segunda mano retiradas por peligrosas |

**Qué tienen en común:** una persona exacta, un momento exacto, una sola pregunta y datos o reglas reales de su país.

**Sin ningún proyecto en la lista** (búsqueda por palabras en las descripciones): fallecimientos, autismo y demencia, personas sordas, embarazo, salir de la cárcel, pensión de alimentos, trabajadoras del hogar, lenguas indígenas, vendedores ambulantes, falta de agua y personas desaparecidas.

**En otros concursos** ([HackWinners](https://hackwinners.pages.dev/en/)): Alyosha ayuda a quienes salen de la cárcel y ganó el primer premio escolar de USAII 2026. Quipu avisa de desastres a municipalidades del Perú y ganó un primer premio en AI Dev Days.
