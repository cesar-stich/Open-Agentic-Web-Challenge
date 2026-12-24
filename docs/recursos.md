# Recursos: qué hay en cada enlace

Revisado el 24 dic 2026. Lo marcado con ⚠️ no se pudo leer o confirmar.

## Lo que está copiado en este repo

| Qué | Dónde |
| --- | --- |
| Especificación MVP 0.3 | [spec](../vendor/agentic-web/docs/worldwide_agentic_web_mvp_spec.md) |
| Skill para agentificar un sitio, con runtime y plantillas | [SKILL.md](../vendor/agentic-web/skills/agentify-website/SKILL.md) |
| Diseño de la red de agentes | [network_design.md](../vendor/agentic-web/skills/agentify-website/references/network_design.md) |
| Acciones del sitio | [site_actions.md](../vendor/agentic-web/skills/agentify-website/references/site_actions.md) |
| Conectar con otros sitios | [linking.md](../vendor/agentic-web/skills/agentify-website/references/linking.md) |
| Publicar, CORS, pagar el modelo | [bundle_and_hosting.md](../vendor/agentic-web/skills/agentify-website/references/bundle_and_hosting.md) |
| Proveedores de modelos | [providers.md](../vendor/agentic-web/docs/providers/providers.md), [otari.md](../vendor/agentic-web/docs/providers/otari.md) |
| Verificador de la etapa 1 | [conformance](../vendor/agentic-web/conformance/README.md) |
| Ejemplos: pizzería, hospedaje, tours | [examples](../vendor/agentic-web/examples/) |
| Sitios participantes | [agentic_websites.md](../vendor/agentic-web/docs/agentic_websites.md) |
| Formato HOCON de Neuro SAN | [referencia](../vendor/referencias/neuro-san-agent_hocon_reference.md) |
| Acciones y formularios en nsDeploy | [actions](../vendor/referencias/nsdeploy-actions.md), [cruse](../vendor/referencias/nsdeploy-cruse.md) |

## Aclaraciones de los organizadores

Respuestas de mantenedores en las [Discussions](https://github.com/cognizant-ai-labs/agentic-web/discussions):

- Valen los perfiles 0.2 y 0.3 de la especificación. Se pueden agregar campos extra al manifest ([54](https://github.com/cognizant-ai-labs/agentic-web/discussions/54)).
- Cada red necesita solo un agente de entrada; no se exige un agente especialista ([127](https://github.com/cognizant-ai-labs/agentic-web/discussions/127)).
- El sitio puede pagar el modelo con su propio router, sin pedir clave al visitante ([191](https://github.com/cognizant-ai-labs/agentic-web/discussions/191)).
- `check_site.mjs` es el script que se usará en la etapa 1 ([270](https://github.com/cognizant-ai-labs/agentic-web/discussions/270)).

De los [avisos de Devpost](https://cognizant-agenticweb.devpost.com/updates): vale una demo **sin modelo de IA** si un script ejecuta las
instrucciones de la red y el visitante puede poner su clave ([17 dic](https://cognizant-agenticweb.devpost.com/updates/48335-office-hour-dec-17-summary-faq)).

Sin respuesta oficial al 24 dic: si buscar en un catálogo local cuenta como interacción entre agentes
([272](https://github.com/cognizant-ai-labs/agentic-web/discussions/272)). No conviene apostar por eso.

## Tecnologías (todas opcionales salvo el repo oficial)

### Neuro SAN y Neuro SAN Studio (Cognizant)

Framework abierto para diseñar redes de agentes con archivos HOCON. Hay una
[versión en línea](https://neuro-san.evolution.ml/) donde se describe la red en lenguaje natural y se
descarga el `.hocon`; pide clave de OpenAI, Anthropic o Gemini, y las redes temporales duran 3 días.
Lo descargado es un diseño, no un sitio: hay que pasarlo por el skill.
Código: [neuro-san-studio](https://github.com/cognizant-ai-lab/neuro-san-studio),
[neuro-san](https://github.com/cognizant-ai-lab/neuro-san).

### nsDeploy (Cognizant)

[nsdeploy](https://github.com/cognizant-ai-lab/nsdeploy) convierte un `.hocon` en un sitio web y es la
implementación de referencia. El skill oficial ya trae una versión modificada de su runtime y pide **no**
instalar nsDeploy aparte. Sus `examples/` sirven como inspiración.

### Otari (Mozilla)

Puerta de entrada única a muchos modelos, compatible con el formato de OpenAI.

- URL: `https://api.otari.ai/api/v1` (cuentas de Europa: `https://eu.api.otari.ai/api/v1`). Claves `otk_...`.
- Modelo recomendado por el repo oficial: `alibaba/qwen3.8-flash`. Otros fallan siempre.
- Los créditos gratis para participantes [se agotaron](https://cognizant-agenticweb.devpost.com/updates/48335-office-hour-dec-17-summary-faq). Puede haber otra ronda; se avisaría en Devpost.
- Se paga por uso, con 4.5% de comisión en recargas. También se puede autoalojar gratis.
- Si se usa, la entrega pide el correo de la cuenta y un comentario sobre un problema encontrado.
- [Docs](https://docs.otari.ai/getting-started/quickstart), [código](https://github.com/mozilla-ai/otari).
  ⚠️ La portada de otari.ai no se pudo leer.

### NANDA Index (MIT)

"Central telefónica" que, dado un identificador, dice dónde encontrar a un agente. Sirve para buscar
agentes o registrar el nuestro.

Lectura sin clave, en `https://api.nandaindex.org`:

- `GET /api/v1/index?limit=&offset=` (probado el 24 dic, responde)
- `GET /api/v1/search?q=`
- `GET /api/v1/agentic-search?q=&limit=`
- `GET /api/v1/resolve?locator=`

Límite: 120 lecturas por minuto por IP y 30 en búsqueda agéntica. Registrar exige cuenta y, salvo las
entradas personales, probar que se controla un dominio. Una entrada personal hace **público el correo**.
Detalle: [guía para desarrolladores](https://nandaindex.org/developers).
Resumen del paper: [paper-nandaindex.md](paper-nandaindex.md).

### WebAgentica (MIT)

[Arquitectura](https://www.media.mit.edu/projects/webagentica/overview/) con tres roles: crear agentes
portables, publicarlos y ejecutarlos con el modelo y los permisos que elige el usuario. ⚠️ No
encontramos API ni guía de uso.

### Demo de negociación entre agentes

[agent-commerce-demo](https://github.com/babakatwork/agent-commerce-demo), enlazada en la sección 7 de la
especificación. Un árbitro en código, no el modelo, calcula los precios negociados, y el presupuesto del
comprador nunca llega al vendedor. Buena referencia de cómo poner las reglas críticas en código.

## Quiénes juzgan y qué hacen

| Juez | Vínculo útil |
| --- | --- |
| Babak Hodjat (Cognizant) | [Cognizant AI Lab](https://www.cognizant.com/us/en/ai-lab), creador de Neuro SAN |
| Ramesh Raskar (MIT) | Primer autor del paper de NandaIndex, dirige NANDA |
| Risto Miikkulainen (UT Austin) | También VP de investigación en Cognizant AI Lab |
| Toto Bille (Mozilla.ai) | La organización de Otari |
| Madisen Taylor (AI Commons) | [AI Commons](https://ai-commons.org/): procedencia y uso justo de datos para IA |

## Dónde pedir ayuda

- [Issues](https://github.com/cognizant-ai-labs/agentic-web/issues) y [Discussions](https://github.com/cognizant-ai-labs/agentic-web/discussions) del repo oficial
- [Slack del concurso](https://join.slack.com/t/openagenticwe-llj6028/shared_invite/zt-4krq9h2rb-WGGziejcEKUpmXC_sMg8bw)
- Otari: canal `#otari-ai` del [Discord de Mozilla](https://discord.gg/AzMfpN3VNS)
