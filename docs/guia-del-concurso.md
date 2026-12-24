# Guía del concurso, en simple

Resumen en español para entender el concurso y empezar. Las fuentes son la
[convocatoria](convocatoria-devpost.md) y los [documentos oficiales](oficial/LEEME.md).

## 1. De qué trata

Hoy los asistentes de IA viven dentro de las plataformas de unas pocas empresas. El concurso quiere
una web abierta donde **cada sitio publique sus propios agentes** y donde el agente de un sitio
pueda pedir ayuda al de otro.

Ejemplo: una pizzería tiene un asistente que responde sobre alérgenos, llena el carrito y, si el
visitante acepta, habla con el agente de una empresa de reparto que está en otra página web.

Hay que entregar **un sitio web público con agentes que funcionen en el navegador**. Puede ser:

- un sitio "agentificado": una página útil con un asistente que hace cosas en ella; o
- una herramienta para el ecosistema: descubrimiento, confianza, seguridad, componentes reutilizables.

## 2. Cómo funciona por dentro

| Pieza | Qué es |
| --- | --- |
| `agent-manifest.json` | El índice: qué redes de agentes hay, cuál es el agente de entrada (`front_man`) y dónde está su definición |
| `<red>.network.json` | La red: agentes, instrucciones y herramientas. Son datos, no código, y son **públicos** |
| `runtime/` | JavaScript que ejecuta la red en el navegador. El repo oficial trae uno listo para copiar |
| Acciones del sitio | Funciones de tu página que el agente puede llamar (buscar, agregar, reservar) |
| Interfaz | El chat, y opcionalmente un panel para elegir modelo y clave |
| `links.json` | Opcional: nombres y direcciones de sitios aliados |

Lo que pasa cuando alguien usa el sitio:

1. El visitante escribe en el chat.
2. El runtime, en su navegador, manda las instrucciones del agente y el mensaje al modelo de IA.
3. El modelo pide usar una herramienta; el runtime la ejecuta y le devuelve el resultado.
4. Si la acción es irreversible, la página pide confirmación antes.
5. Si hace falta otro sitio, pide permiso y carga la red de ese sitio en el mismo navegador.

No hace falta servidor. El modelo lo paga el visitante con su propia clave (BYOK), o el dueño del
sitio si pone un proxy.

### Vocabulario

- **LLM:** el modelo de IA que genera las respuestas.
- **BYOK** (*bring your own key*): el visitante pone su propia clave.
- **MCP:** protocolo estándar para que un agente use herramientas y datos externos.
- **CORS:** cabecera que permite a otros sitios leer tus archivos. Aquí es obligatoria.
- **HOCON:** formato parecido a JSON, más cómodo de escribir; se compila a `.network.json`.
- **Otari:** servicio de Mozilla para acceder a modelos. Es opcional.
- **sly_data:** datos privados que no se comparten con otros sitios salvo permiso explícito.
- **Capacidad *grounded*:** herramienta que da datos o acciones reales, para que el agente no invente.

## 3. Fechas

| Qué | Cuándo |
| --- | --- |
| Inicio | 12 nov 2026 |
| **Cierre de entregas** | **11 ene 2027, 11:00 am hora de Perú (16:00 UTC)** |
| Ganadores | "Davos 2027", según worldwideagenticweb.org, sin fecha exacta |

## 4. Premios

| Puesto | Efectivo | Crédito Otari |
| --- | --- | --- |
| 1.º | $5,000 | $1,500 |
| 2.º | $3,000 | $750 |
| 3.º | $2,000 | $500 |
| Premio *Employee* | - | $250 |

Todos incluyen SWAG y promoción social.

## 5. Cómo se evalúa

### Etapa 1: verificación automática

Los jueces corren `conformance/check_site.mjs` sobre cada entrega. Es el **mismo script que
podemos correr nosotros**, así que hay que llegar con `Result: PASS`. Lo esencial:

- Sitio por HTTPS, con `agent-manifest.json` accesible.
- Cabecera `Access-Control-Allow-Origin: *` en los archivos de agentes.
- Cada red con `name`, `front_man` y `hocon`, y todas las herramientas referidas existen.
- La página ejecuta la red **en el navegador**. Un chat que corre en tu servidor falla.
- El agente usa al menos una capacidad *grounded* (acción del sitio, MCP, etc.).
- Las acciones marcadas como irreversibles piden confirmación.
- La clave del visitante solo va al proveedor del modelo.
- Ninguna clave escrita en el código ni en los archivos publicados.

Con un agente y un sitio basta para pasar, aunque la sección 6 de la especificación pide dos agentes
y cargar una red de un segundo sitio. Detalle en
[conformance/README.md](oficial/conformance/README.md#what-it-checks).

### Criterios de los jueces

| Criterio | Pregunta que responde |
| --- | --- |
| Implementación técnica | ¿Está bien construido y aprovecha la especificación? |
| Diseño | ¿Es un producto completo y coherente, o solo una demo técnica? |
| Impacto potencial | ¿Resuelve un problema real y específico de un público real? ¿Comparte herramientas con la comunidad? |
| Calidad de la idea | ¿Es creativa y no obvia? ¿Se nota que entienden el problema? |

La convocatoria que tenemos no indica cuánto pesa cada uno.

### La competencia

La [lista oficial](oficial/agentic_websites.md) ya tiene 288 filas (varios proyectos ocupan más de
una). Al leerla se ven temas muy repetidos: auditores de confianza y seguridad para agentes, derechos
de pasajeros aéreos, retiros de productos, objetos perdidos, cotizaciones y compras, viajes. Antes de
elegir una idea hay que buscarla ahí. También hay varios casos locales muy concretos (Corea,
Indonesia, India, Kenia), un camino que podría servir con un problema peruano bien conocido.

## 6. Qué hay que entregar

- [ ] Registro en [Devpost](https://cognizant-agenticweb.devpost.com/)
- [ ] URL pública del sitio, con `Result: PASS` en el verificador
- [ ] Código abierto, con licencia
- [ ] Descripción de funciones y características
- [ ] Video de menos de 2 minutos, público en YouTube, con el proyecto corriendo en el navegador y
      **una persona del equipo explicando (no voz de IA)**, sin marcas ni música de terceros sin permiso
- [ ] Una o más capturas de pantalla
- [ ] Si se usa Otari: correo de la cuenta, un problema encontrado y cómo mejorarlo
- [ ] Opcional: herramientas compartidas con la comunidad
- [ ] Opcional: PR al repo oficial para aparecer en su lista de sitios

## 7. Cómo empezar

Se necesita Node.js 22 o superior y Chrome.

Clonar el repo oficial, que trae ejemplos, runtime, skill y verificador:

```bash
git clone https://github.com/cognizant-ai-labs/agentic-web.git
```

Entrar a la carpeta:

```bash
cd agentic-web
```

Probar el ejemplo de la pizzería y abrir `http://[::1]:8083/`:

```bash
node skills/agentify-website/scripts/serve_site.mjs examples/marrow_point_pizza_agentified --host ::1 --port 8083
```

Para que el chat responda hace falta una clave (Otari, OpenRouter, OpenAI u otra compatible) con un
límite de gasto bajo.

Verificar un sitio ya publicado:

```bash
node conformance/check_site.mjs https://tu-sitio.example/
```

El verificador ejecuta las acciones del sitio, así que no se debe conectar a pedidos o reservas reales.

Camino sugerido:

1. Probar el ejemplo de la pizzería y leer su `.network.json`.
2. Elegir un problema concreto y un público concreto.
3. Hacer la página normal, sin IA.
4. Agentificarla con el skill `agentify-website` del repo oficial.
5. Publicarla temprano y pasar el verificador.
6. Conectarla con un segundo sitio.
7. Pulir el diseño, grabar el video y entregar antes del último día.

## 8. Pendiente de confirmar

Devpost bloqueó la lectura automática de sus páginas, así que esto **no está verificado**. Hay que
abrir las [reglas completas](https://cognizant-agenticweb.devpost.com/rules) y el
[cronograma](https://cognizant-agenticweb.devpost.com/details/dates) en el navegador:

- [ ] Países excluidos (la convocatoria solo dice "excluding standard exceptions")
- [ ] Tamaño máximo del equipo y número de entregas por persona
- [ ] Si se aceptan proyectos empezados antes del concurso
- [ ] Qué licencia abierta se exige
- [ ] Peso de los criterios y desempates
- [ ] Fechas de evaluación y de anuncio
- [ ] Impuestos y forma de pago
- [ ] Quién puede ganar el premio *Employee*
