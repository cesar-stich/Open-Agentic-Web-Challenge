# Contexto para Claude

Repositorio para participar en el Open Agentic Web Challenge (cierre: 11 ene 2027, 16:00 UTC).

- Lee primero `docs/guia-del-concurso.md`. Para ideas, `docs/ideas.md`. Para enlaces y tecnologías, `docs/recursos.md`.
- Si hay contradicción, manda `docs/reglas-oficiales.md`. Lo técnico lo define
  `vendor/agentic-web/docs/worldwide_agentic_web_mvp_spec.md`.
- Para construir o agentificar un sitio, sigue `vendor/agentic-web/skills/agentify-website/SKILL.md`.
  Verifícalo con `node vendor/agentic-web/conformance/check_site.mjs <url>`.
- No edites `vendor/`: se reemplaza con `scripts/actualizar-oficial.sh`. Nuestro código va fuera.
- Antes de proponer una idea, búscala en `vendor/agentic-web/docs/agentic_websites.md`.
- Responde en español y explica en simple: el objetivo también es aprender. La entrega del concurso va en inglés.
- Nunca subas claves de API: el repo es público y el verificador hace fallar el sitio.

## Bitácora

- Al empezar, lee `docs/bitacora.md` para saber en qué quedamos.
- Al terminar cada tarea o tomar una decisión, actualízala sin que te lo pidan: qué se hizo, qué se
  decidió y por qué, y qué falta. Entradas cortas, la más nueva arriba.
- Guarda las ideas nuevas en `docs/ideas.md` y lo que averigües en `docs/`, con el enlace de la fuente.
- Cuando diga "guarda", haz commit y push.
- El repo es público: nada de claves ni datos personales, tampoco de lo que veas en el navegador.
