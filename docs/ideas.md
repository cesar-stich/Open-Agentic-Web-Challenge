# Banco de ideas

Para generar, filtrar y guardar ideas. Las reglas de fondo están en la [guía](guia-del-concurso.md).

**Lo más reciente está en la [investigación](investigacion.md)** (24 dic 2026): temas llenos, funciones que podemos aprovechar y cuatro ideas con
puntaje. Donde no coincida con las semillas de abajo, vale la investigación.

## Lo que piden los organizadores

- Un sitio que reserve, compare o negocie por ti hablando con otros sitios.
- Un directorio para que los agentes se encuentren entre plataformas.
- Un componente de confianza o identidad para saber con quién se habla.
- Una librería que convierta cualquier página en un agente.

## Lo que ya está muy hecho

Según la [lista oficial](../vendor/agentic-web/docs/agentic_websites.md) (288 filas): auditores de
seguridad y confianza, verificadores del propio estándar, derechos de pasajeros aéreos, retiros de
productos, objetos perdidos, cotizaciones entre proveedores, viajes, facturas médicas, revisión de contratos.

Los dos últimos puntos de la lista de los organizadores son justo los más saturados. Entrar ahí exige
algo claramente mejor. Al buscar "Peru", "Lima", "Latin" y "Quechua" en la lista no apareció ningún proyecto.

Para revisar una idea antes de enamorarse de ella:

```bash
grep -iE "palabra1|palabra2" vendor/agentic-web/docs/agentic_websites.md
```

## Filtro: una buena idea responde sí a todo

1. **¿Puedo nombrar a la persona exacta que lo usaría** y qué hace hoy sin esto?
2. **¿Necesita agentes de sitios distintos?** Si un solo sitio lo resuelve, no aprovecha el concurso.
3. **¿Los datos son reales y puedo usarlos legalmente?**
4. **¿Se entiende en 20 segundos de video?**
5. **¿Lo crítico (precios, plazos, permisos) lo decide el código** y no el modelo?
6. **¿Se puede terminar para el 11 de enero**, con unos días para video y pruebas?
7. **¿Deja algo reutilizable** para la comunidad?

Puntaje: de 1 a 5 en implementación, diseño, impacto y originalidad. Pesan lo mismo.

## Semillas

Hipótesis para discutir, **sin validar**: falta confirmar el problema con usuarios y que existan los datos.

| Idea | Público | Por qué necesita varios sitios | Primer riesgo a revisar |
| --- | --- | --- | --- |
| (Saturada, ver investigación) Puestos de mercado que publican su propio agente, y un comprador que arma la canasta entre varios | Bodegas y familias | Cada puesto es un sitio con su stock y precio | ¿Quién carga los precios? |
| Agente para un negocio que solo tiene WhatsApp o Facebook, visible para otros agentes sin dominio propio | Microempresas | Otros agentes lo descubren y consultan | Diferenciarse de los "agentificadores" ya listados |
| Trámites: qué documento falta, en qué orden y en qué entidad | Quien hace un trámite por primera vez | Cada entidad responde por su parte | Fuentes oficiales y vigencia |
| Laboratorios de universidades que comparten equipos y horarios | Tesistas | Cada laboratorio controla su agenda | Ya existe LabCommons |
| Turismo comunitario: varias comunidades arman juntas un itinerario | Comunidades y viajeros | Cada una acepta o rechaza según su capacidad | Viajes está saturado |
| Productor que compara ofertas de varios acopiadores sin revelar su precio mínimo | Agricultores | Cada acopiador oferta desde su sitio | Parecido a ShambaLink y a la negociación sellada |

## Huecos técnicos vistos en el repo oficial

Issues abiertos al 24 dic 2026 que podrían volverse un aporte reutilizable:

- Accesibilidad del chat: teclado, foco y lectores de pantalla ([135](https://github.com/cognizant-ai-labs/agentic-web/issues/135)).
- ~~La tarjeta de consentimiento corta el mensaje a 140 caracteres sin avisar ([384](https://github.com/cognizant-ai-labs/agentic-web/issues/384)).~~ Ya tiene arreglo propuesto (PR 385).
- Encontrar el manifest desde el HTML con `rel="agent-manifest"` ([42](https://github.com/cognizant-ai-labs/agentic-web/issues/42)).
- Soporte opcional de WebMCP ([17](https://github.com/cognizant-ai-labs/agentic-web/issues/17)).
- Ganchos para revisar redes y acciones de sitios aliados ([32](https://github.com/cognizant-ai-labs/agentic-web/issues/32)).

## Ideas en trabajo

Cada idea tiene su archivo en [ideas/](ideas/README.md), con la plantilla.
