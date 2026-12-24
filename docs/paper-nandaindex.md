# Paper: A Global Switchboard for the Agentic Web

Raskar, Chari, Muscariello, Sharaf, Bu, Bharadwaj y Pandey (MIT, Cisco, Google, Nasiko, ProjectNANDA).
Preprint, IEEE CIC 2026. 20 páginas. **[PDF público](https://nandaindex.org/paper.pdf)** (no se copia aquí
porque no indica una licencia que permita redistribuirlo).

Importa porque su primer autor, Ramesh Raskar, es juez del concurso.

## La idea en una frase

Ya existen muchas formas de encontrar agentes y no se conectan entre sí. En vez de imponer una sola,
hace falta una **capa de resolución**: dado un identificador, dice qué mecanismo usar para encontrar al agente.

Es como una central telefónica: no reemplaza a nadie, solo te conecta con el lugar correcto.

## El problema: islas de descubrimiento

Empresas, plataformas, gobiernos y comunidades usan sistemas distintos: catálogos (AI Catalog), DNS,
gateways, tarjetas de agente (A2A), servidores MCP y registros por sector. Cada uno funciona dentro de su
dominio. Resultado: agentes que no se encuentran, trabajo duplicado, integraciones frágiles.

Los más afectados son **pequeños negocios y personas**, que no tienen dominio ni infraestructura.

## Las cuatro capas

| Capa | Pregunta que responde | Ejemplos |
| --- | --- | --- |
| Representación | ¿Qué es y qué puede hacer? | AI Catalog, A2A Agent Card, descriptor MCP |
| Descubrimiento | ¿Cómo busco lo que necesito? | ARD |
| Infraestructura | ¿Dónde se guarda y cómo se verifica? | AGNTCY Agent Directory (ADS) |
| **Resolución** | ¿Por dónde empiezo a buscar? | **NandaIndex** |

El recorrido completo es: **identificador → resolución → descubrimiento → invocación**.

## Cómo funciona NandaIndex

- Cada entrada es un puntero en formato AI Catalog; no inventa un esquema nuevo.
- Identificador: `urn:air:<dominio>:<espacio>:<nombre>`, por ejemplo `urn:air:moonbakery.com:agent:orders`.
- Una entrada puede apuntar a un catálogo, DNS, gateway, registro o tarjeta de agente.
- Si una empresa ya publica `/.well-known/ai-catalog.json`, NandaIndex es opcional.
- **Despliegue sin permiso:** el agente, su tarjeta y el dominio pueden estar en tres proveedores distintos.

Ejemplo abreviado de una panadería (apéndice C):

```json
{
  "identifier": "urn:air:moonbakery.com:agent:orders",
  "displayName": "Moon Bakery Orders Agent",
  "type": "application/a2a-agent-card+json",
  "url": "https://agentcards.list39.org/moonbakery.com/orders.json",
  "publisher": { "identifier": "moonbakery.com", "identityType": "dns" }
}
```

## Los cuatro casos

| Caso | Camino |
| --- | --- |
| Empresa con AI Catalog | Se consulta directo |
| Empresa con DNS | NandaIndex → DNS → tarjeta → agente |
| Pequeño negocio | NandaIndex → tarjeta alojada por un tercero → agente |
| Persona sin dominio | NandaIndex → tarjeta personal → agente, con consentimiento para acciones privadas |

## Lo que los autores dejan abierto

- Cómo resolver identificadores de pequeños negocios y personas que ningún registro empresarial cubre.
- Puentes hacia directorios nacionales, de telecomunicaciones e IoT.
- Mejores mecanismos de confianza, verificación y políticas.
- Consultas que pasen por varios sistemas.

## Qué nos sirve para el concurso

Esto ya es interpretación nuestra:

- Un proyecto que haga **visible para otros agentes a un negocio pequeño sin dominio propio** toca un problema que los autores señalan como abierto.
- El paper describe **descubrimiento**; el concurso exige agentes que corran en el **navegador** según la
  especificación MVP. Registrarse en NandaIndex suma, pero no reemplaza cumplirla.
- El paper no presenta mediciones ni evaluación de rendimiento: es una propuesta de arquitectura.
