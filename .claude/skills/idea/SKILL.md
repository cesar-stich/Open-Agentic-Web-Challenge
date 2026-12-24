---
name: idea
description: Ordena una idea para el concurso, busca parecidas y la guarda en docs/ideas/.
argument-hint: "[tu idea, como te salga]"
---

Idea: $ARGUMENTS

Si no hay idea escrita, pídela y espera.

1. Haz `git pull --ff-only`. Lee `docs/ideas/README.md` y la sección del filtro en `docs/ideas.md`.
2. Si ya existe en `docs/ideas/`, actualiza ese archivo en vez de crear otro.
3. Busca parecidas con grep en `vendor/agentic-web/docs/agentic_websites.md`, con palabras clave **en inglés
   y en español**. No leas el archivo entero.
4. Crea `docs/ideas/NNN-nombre.md` con el siguiente número y la plantilla. Conserva arriba lo que dijo la
   persona, casi con sus palabras y sin datos personales. Lo que no dijo va como "falta definir" o
   "supuesto", nunca como un hecho.
5. Agrega la fila a la tabla de `docs/ideas/README.md`.
6. Haz commit y push a `main`.
7. Responde corto: qué entendiste, qué parecidas hay, puntaje honesto con sus motivos, el mayor riesgo y
   **una** pregunta, la que más ayude a mejorarla.
