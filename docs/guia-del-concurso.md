# Guía del concurso, en simple

Resumen en español para entender el concurso y empezar. Si algo no coincide, mandan las
[reglas oficiales](reglas-oficiales.md). Otras fuentes: la [convocatoria](convocatoria-devpost.md) y el
[repo oficial](../vendor/agentic-web/README.md).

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

## 3. Fechas y reglas clave

| Qué | Hora de Perú |
| --- | --- |
| Inicio | 11 nov 2026, 11:00 pm |
| **Cierre de entregas** | **11 ene 2027, 11:00 am** |
| Evaluación | 11 ene, 1:00 pm, al 18 ene 2027, 8:00 pm |
| Ganadores | Alrededor del 19 ene 2027, 11:00 am |

**Quién puede participar**

- Mayores de edad, solos, en equipo o como organización. No se fija un tamaño máximo de equipo.
- Perú no aparece entre los lugares excluidos (Brasil, Quebec, Rusia, Crimea, Cuba, Irán, Corea del
  Norte y países sancionados por EE. UU.). La lista es "incluyendo, pero no limitada a".
- Un equipo nombra a un representante, que entrega y recibe el premio.

**El proyecto**

- **Todo el material va en inglés**, o con traducción al inglés: video, descripción e instrucciones de prueba.
- Trabajo original y propio. Se puede usar código abierto si se respeta su licencia **y se construye
  algo encima**: copiar el ejemplo de la pizzería no basta.
- Puede ser nuevo, o anterior si se actualizó de forma importante desde el inicio. En ese caso hay que explicarlo.
- Debe funcionar gratis y sin restricciones **hasta que termine la evaluación** (18 ene).
- Varias entregas por persona están bien si son sustancialmente distintas. Cada una gana un premio como máximo.
- Tras el cierre ya no se puede modificar la entrega.
- El proyecto sigue siendo tuyo. Los organizadores pueden usarlo para evaluar y promocionar, incluidos
  nombre, voz e imagen, durante tres años.

**Si ganas**

- Verifican identidad y piden formularios (para no residentes en EE. UU., normalmente W-8BEN), con 10 días hábiles para devolverlos.
- Pagan dentro de los 60 días posteriores a recibirlos. Impuestos y comisiones corren por cuenta del
  ganador, y pueden retener una parte.

## 4. Premios

| Puesto | Efectivo | Crédito Otari |
| --- | --- | --- |
| 1.º | $5,000 | $1,500 |
| 2.º | $3,000 | $750 |
| 3.º | $2,000 | $500 |
| Premio *Employee* (solo empleados de los organizadores) | - | $250 |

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

Con un agente y un sitio basta para pasar (lo confirmó un organizador), aunque conectar con un segundo
sitio es lo que mejor muestra la idea del concurso. Detalle en
[conformance/README.md](../vendor/agentic-web/conformance/README.md#what-it-checks).

### Criterios de los jueces

| Criterio | Pregunta que responde |
| --- | --- |
| Implementación técnica | ¿Está bien construido y aprovecha la especificación? |
| Diseño | ¿Es un producto completo y coherente, o solo una demo técnica? |
| Impacto potencial | ¿Resuelve un problema real y específico de un público real? ¿Comparte herramientas con la comunidad? |
| Calidad de la idea | ¿Es creativa y no obvia? ¿Se nota que entienden el problema? |

Los cuatro **pesan lo mismo**. En un empate decide el primero de la lista (implementación), luego el
siguiente, y así. Los jueces **no están obligados a probar el sitio**: pueden puntuar solo con el
video, el texto y las capturas, así que esos tres tienen que contar bien el proyecto.

### La competencia

La [lista oficial](../vendor/agentic-web/docs/agentic_websites.md) ya tiene 288 filas (varios proyectos ocupan más de
una; copia del 23 dic 2026). Al leerla se ven temas muy repetidos: auditores de confianza y seguridad para agentes, derechos
de pasajeros aéreos, retiros de productos, objetos perdidos, cotizaciones y compras, viajes. Antes de
elegir una idea hay que buscarla ahí. También hay varios casos locales muy concretos (Corea,
Indonesia, India, Kenia), un camino que podría servir con un problema peruano bien conocido.

## 6. Qué hay que entregar

- [ ] Registro en [Devpost](https://cognizant-agenticweb.devpost.com/)
- [ ] URL pública del sitio, con `Result: PASS` en el verificador
- [ ] Código abierto con licencia (la convocatoria dice que todo es open source; las reglas no exigen una licencia concreta)
- [ ] Todo en inglés o con traducción al inglés
- [ ] Descripción de funciones y características
- [ ] Video de menos de 2 minutos, público en YouTube, con el proyecto corriendo en el navegador y
      **una persona del equipo explicando** (mejor con voz propia, ver [dudas](#8-dudas-abiertas)), sin marcas ni música de terceros sin permiso
- [ ] Una o más capturas de pantalla
- [ ] Si se usa Otari: correo de la cuenta, un problema encontrado y cómo mejorarlo
- [ ] Opcional: herramientas compartidas con la comunidad
- [ ] Opcional: PR al repo oficial para aparecer en su lista de sitios

## 7. Cómo empezar

Se necesita Node.js 22 o superior y Chrome. El repo oficial ya está copiado en `vendor/agentic-web`,
así que estos comandos funcionan desde la raíz de este repo.

Probar el ejemplo de la pizzería y abrir <http://localhost:8080/>:

```bash
node vendor/agentic-web/skills/agentify-website/scripts/serve_site.mjs vendor/agentic-web/examples/marrow_point_pizza_agentified --port 8080
```

Para que el chat responda hace falta una clave (Otari, OpenRouter, OpenAI u otra compatible) con un
límite de gasto bajo. El botón **Connect with OpenRouter** usa un modelo gratis, con pocas solicitudes por día.

Verificar ese sitio local, desde otra terminal:

```bash
node vendor/agentic-web/conformance/check_site.mjs http://localhost:8080/ --local-site
```

Verificar un sitio ya publicado:

```bash
node vendor/agentic-web/conformance/check_site.mjs https://tu-sitio.example/
```

El verificador ejecuta las acciones del sitio, así que no se debe conectar a pedidos o reservas reales.

Traer la última versión del repo oficial (cambia seguido, conviene hacerlo antes de entregar):

```bash
bash scripts/actualizar-oficial.sh
```

Camino sugerido:

1. Probar el ejemplo de la pizzería y leer su `.network.json`.
2. Elegir un problema y un público concretos con [ideas.md](ideas.md).
3. Hacer la página normal, sin IA.
4. Agentificarla con el [skill oficial](../vendor/agentic-web/skills/agentify-website/SKILL.md).
5. Publicarla temprano y pasar el verificador.
6. Conectarla con un segundo sitio.
7. Decidir quién paga el modelo. Los jueces traen su propia clave y
   [vale una demo sin clave](https://cognizant-agenticweb.devpost.com/updates/48335-office-hour-dec-17-summary-faq). Con
   [un proxy propio](../vendor/agentic-web/skills/agentify-website/references/bundle_and_hosting.md#paying-for-visitors-model-calls)
   y límite de gasto, prueba al instante.
8. Pulir el diseño, grabar el video en inglés o con traducción, y entregar antes del último día.

## 8. Dudas abiertas

- Las reglas piden cumplir la especificación publicada "al inicio" del periodo; los organizadores
  aclararon que valen los perfiles 0.2 y 0.3, que técnicamente son iguales.
- La portada de Devpost dice que el video **debe** tener a la persona explicando, no generado por IA; las
  reglas dicen "debería", y las [preguntas del 17 dic](https://cognizant-agenticweb.devpost.com/updates/48335-office-hour-dec-17-summary-faq)
  permiten voz y doblaje con IA. Lo seguro es narrar con voz propia.
- Los $13,000 que se anuncian incluyen los créditos de Otari (efectivo: $10,000). El anuncio público
  sería hacia el 20 de enero, por confirmar; las reglas dicen 19.
