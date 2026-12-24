---
name: tarea
description: Hace una tarea de docs/tareas/ en Chrome, o la prepara si no hay navegador. Uso, /tarea 002 o /tarea y lo que se necesita.
argument-hint: "[número, o qué necesitas]"
---

Pedido: $ARGUMENTS

Haz `git pull --ff-only` y mira qué te dieron:

**Un número, y tienes Claude en Chrome:** lee solo esa tarea y los archivos que indique. Cambia el estado a
"en curso" y hazla siguiendo "En el navegador" de `CLAUDE.md`. Al final revisa punto por punto "Listo
cuando", escribe el resultado con enlaces, cambia el estado, actualiza la bitácora y haz commit y push.
Si algo quedó sin hacer, dilo y deja el estado en "bloqueada" con el motivo.

**Un número, y no tienes Chrome:** si la tarea ya terminó, lee el resultado y resume qué cambia para el
proyecto. Si no, di que falta hacerla en la laptop y da el comando `/tarea NNN`.

**Un texto:** crea la tarea con el siguiente número y la plantilla de `docs/tareas/README.md`. Si tienes
Chrome, hazla. Si no, súbela a `main` y da el comando `/tarea NNN` para la laptop.

**Nada:** lista las tareas sin terminar.
