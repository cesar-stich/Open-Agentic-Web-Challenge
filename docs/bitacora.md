# Bitácora

La memoria del proyecto: lo que se decidió, lo que se hizo y lo que falta. Se lee al empezar y se
actualiza al terminar cada tarea. Lo más nuevo va arriba.

**El repo es público:** aquí no van claves, correos, teléfonos ni otros datos personales.

## Estado actual

- **Cierre del concurso:** 11 ene 2027, 11:00 am hora de Perú.
- **Idea:** sin elegir. Recomendada: la tienda que te dice "no lo compres" (011). Ver [ideas](ideas/README.md).
- **Sitio:** sin empezar.

## Pendiente

- [ ] Registrarse en Devpost (botón "Join hackathon")
- [x] Cambiar la rama principal a `main` en los ajustes de GitHub
- [ ] Probar `abrir-claude.bat` y los comandos en la laptop
- [x] Hacer la [tarea 002](tareas/002-ver-otros-proyectos.md): ver otros proyectos
- [ ] Elegir la idea
- [ ] Hacer la [tarea 003](tareas/003-videos-ganadores.md): videos ganadores y avisos de Devpost

## Entradas

### 2026-12-26

- **Filtro nuevo del usuario:** atacar el desconocimiento de la gente, nada de apps de venta, y que Claude solo no lo resuelva.
- Vuelve a recomendarse la [002](ideas/002-antes-de-firmar-en-cuotas.md), con un giro: el agente del vendedor contra el tuyo.
- Después se propuso la [006](ideas/006-nadie-quiere-ser-el-primero.md): el valor está en lo que saben otras personas, y eso no se encuentra buscando ni leyendo.
- **El filtro principal del usuario:** la idea vale si sobrevive a Claude en el navegador. Puede ser de venta, si no es genérica. Esto cambia el "nada de apps de venta" de arriba.
- La 006 no le convence. Se propone la [007](ideas/007-mueble-a-medida.md): el agente conoce el taller por dentro y compromete precio y fecha en nombre del dueño.
- La 007 tampoco convence: es básica, como cotizar una PC. Se propone la [008](ideas/008-chaski.md), que solo existe si varias páginas se hablan.
- Dos filtros más del usuario: que no se resuelva con WhatsApp y que no dependa de gente organizada. Por eso cae la 008 y se propone la [009](ideas/009-sin-adelanto.md).
- **Otro filtro del usuario:** la página tiene que ser de uso constante y tener sentido sin agente (tienda, producto, información, libros). Cae la 009 y se propone la [010](ideas/010-que-cocino-hoy.md).
- La 010 cae por genérica, pero **su premisa es la que el usuario ve más fuerte**: página normal con un agente que sabe y puede lo que solo el dueño. Con ella se propone la [011](ideas/011-la-tienda-que-te-dice-que-no.md).
- En la 011 se cambian las zapatillas por laptops y celulares con taller: el taller sí ve qué falla con los meses.
- Falta que el usuario apruebe una y armar un prototipo de una escena.

### 2026-12-24 (problemas inusuales)

**Hecho**

- Leídas las 294 descripciones de la lista para ver [qué problemas raros se atacan y cuáles nadie toca](investigacion.md#problemas-inusuales-quién-los-ataca-y-qué-nadie-toca).
- Nueva idea [005 cuando muere un familiar](ideas/005-cuando-muere-un-familiar.md), ahora la recomendada.

**Corregido**

- La 002 (cuotas) baja en originalidad: hay al menos siete proyectos con el formato "revisa antes de firmar o pagar".

**Falta**

- Que el usuario elija.

### 2026-12-24 (más ideas)

**Hecho**

- La 002 pasó de carros a todo lo que se compra en cuotas, porque el usuario notó que con celulares pasa lo mismo y la mayoría no lo entiende.
- Dos ideas nuevas: [003 me robaron el celular](ideas/003-me-robaron-el-celular.md) y [004 visita tranquila](ideas/004-visita-tranquila.md).

**Falta**

- Que el usuario elija. Si es la 002, conseguir una hoja resumen real de un celular en cuotas.

### 2026-12-24 (investigación)

**Hecho**

- [Investigación](investigacion.md) de nueve puntos: 299 sitios leídos, 16 vistos en pantalla, ganadores de dos concursos parecidos, problemas y datos de Perú.

**A tener en cuenta al elegir la idea**

- Permisos, "el código decide" y sitios que se llaman ya no distinguen. Lo poco usado es una pantalla compartida entre persona y agente.
- Puestos de mercado queda como tema saturado, y el issue 384 ya tiene arreglo propuesto.

**Falta**

- Que el usuario elija la idea.

### 2026-12-24 (ideas)

**Decidido**

- Fuera la pollada (banal) y los reclamos (genérica). Locales queda en pausa por falta de datos.
- Siguen dos: [001 quechua](ideas/001-acompanante-quechua.md) y [002 fondos colectivos, ahora en cuotas](ideas/002-antes-de-firmar-en-cuotas.md).
- El quechua solo va si alguien que lo hable revisa y graba las frases.

### 2026-12-24 (plantilla)

- La forma de trabajo se pasó a [base-proyectos](https://github.com/cesar-stich/base-proyectos), para usarla en
  cualquier proyecto. Añade candados, descarga al abrir y `/construir`. Es pública por decisión propia.
- Falta probarla en Windows. Este repo no la usa todavía: primero toca elegir la idea.

### 2026-12-24 (tarea 002)

**Hecho**

- [Tarea 002](tareas/002-ver-otros-proyectos.md) terminada: vistos Lantern Lane, Second Helping y Overlap.
- Solo Overlap muestra la conversación entre sitios sin clave (demo con guion).

**A tener en cuenta al elegir la idea**

- Demo sin clave que muestre a los sitios hablando, primera pantalla simple y tarjeta de permiso legible.

### 2026-12-24 (forma de trabajo)

**Decidido**

- Ideas y notas se guardan directo en `main`. Para código, borrar o publicar, se pregunta antes.
- Comandos `/empezar`, `/idea`, `/tarea` y `/cerrar`, para no repetir prompts ni perder contexto.
- `abrir-claude.bat` abre Claude en la laptop con doble clic. Falta probarlo en Windows.
- Las reglas viven en `CLAUDE.md`, para que cualquier sesión nueva trabaje igual.

### 2026-12-24 (tarea 001)

**Hecho**

- [Tarea 001](tareas/001-revisar-devpost.md) terminada. Claude en Chrome funciona en la laptop.
- Sin registro todavía. Reglas y fechas de cierre sin cambios. No quedan créditos de Otari.
- Se actualizaron la guía y los recursos con las respuestas de los organizadores.

**A tener en cuenta al elegir la idea**

- Vale una demo sin clave (con un script como modelo), agrupan las entregas por caso de uso y valoran la seguridad.

### 2026-12-24

**Hecho**

- Se reunió en el repo el contexto del concurso: guía, reglas, recursos, ideas y el repo oficial en `vendor/`.
- El ejemplo oficial de la pizzería dio `PASS` en el verificador, sin probar un modelo de IA real.
- Se creó la rama `main`.
- Se instaló Claude Code en la laptop y se descargó el repo.
- Se escribió el [mecanismo de trabajo](como-trabajamos.md) y la primera tarea.

**Decidido**

- El repo es el puente: se piensa en la nube, las tareas del navegador se hacen en la laptop con
  `claude --chrome`, y todo se guarda en `main`. Así no se repite el contexto en cada chat.
