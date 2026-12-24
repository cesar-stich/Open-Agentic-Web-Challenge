# Bitácora

La memoria del proyecto: lo que se decidió, lo que se hizo y lo que falta. Se lee al empezar y se
actualiza al terminar cada tarea. Lo más nuevo va arriba.

**El repo es público:** aquí no van claves, correos, teléfonos ni otros datos personales.

## Estado actual

- **Cierre del concurso:** 11 ene 2027, 11:00 am hora de Perú.
- **Idea:** sin elegir. Candidatas y filtro en [ideas.md](ideas.md).
- **Sitio:** sin empezar.

## Pendiente

- [ ] Activar Chrome en Claude Code (`/chrome`, "Turn on by default") y comprobarlo
- [ ] Hacer la [tarea 001](tareas/001-revisar-devpost.md): revisar Devpost
- [ ] Cambiar la rama principal a `main` en los ajustes de GitHub
- [ ] Elegir la idea

## Entradas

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
