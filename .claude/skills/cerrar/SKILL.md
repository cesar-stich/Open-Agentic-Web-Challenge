---
name: cerrar
description: Guarda todo lo importante de la conversación en el repo antes de usar /clear.
---

El objetivo es que se pueda borrar esta conversación sin perder nada.

1. Repasa **toda** la conversación y haz una lista de: pedidos (hechos y no hechos), decisiones con su
   motivo, ideas, datos averiguados con su enlace y preguntas sin responder.
2. Compara cada punto con los archivos del repo. Guarda lo que falte donde corresponde, según
   `docs/como-trabajamos.md`. No repitas lo que ya está ni guardes datos personales.
3. Actualiza `docs/bitacora.md`: estado, pendientes y una entrada corta con la fecha. Si pasa de unas 100
   líneas, mueve lo más viejo a `docs/bitacora-archivo.md`.
4. Haz commit y push según "Qué guardar sin preguntar" de `CLAUDE.md`.
5. Comprueba con `git status` y `git fetch` que no quedó nada sin subir.
6. Responde corto: qué se guardó, qué quedó pendiente, y si ya se puede usar `/clear`. Si algo no se pudo
   subir, di que **todavía no**.
