# Cómo trabajamos

El repo es la memoria. Las conversaciones se olvidan y no se comparten entre sí; los archivos sí.

## Quién hace qué

| Dónde | Para qué |
| --- | --- |
| **Claude en la nube** (app) | Pensar, decidir, investigar, escribir documentos y código, preparar tareas |
| **Claude en la laptop** (`claude --chrome`) | Hacer las tareas que necesitan el navegador, a la vista |
| **El repo, rama `main`** | El puente: contexto, tareas y resultados |

## El ciclo

1. **Pensar** en la nube y decidir.
2. **Dejar la tarea** en `docs/tareas/NNN-nombre.md` y subirla a `main`.
3. **Hacerla en la laptop** con `/tarea NNN`. Claude descarga lo nuevo, hace la tarea en Chrome y pregunta lo que haga falta.
4. **Guardar**: escribe el resultado en la misma tarea, actualiza la bitácora y lo sube a `main`.
5. **Volver** a la nube y decir "ya terminó la tarea NNN". Claude lee el resultado y se sigue.

## Comandos

| Comando | Qué hace |
| --- | --- |
| `/empezar` | Trae lo último y dice en qué quedamos y qué sigue |
| `/idea` y la idea | La ordena, busca parecidas y la guarda |
| `/tarea 002` | Hace esa tarea en Chrome, o lee el resultado desde la nube |
| `/tarea` y lo que necesitas | Crea la tarea |
| `/cerrar` | Guarda todo lo de la conversación. Después se puede usar `/clear` |

## Abrir Claude en la laptop

Doble clic en `abrir-claude.bat`. Para tenerlo en el escritorio: clic derecho, **Mostrar más opciones**,
**Enviar a**, **Escritorio (crear acceso directo)**. No copiar el archivo: tiene que quedarse en el repo.

## Orden

Se trabaja en **un lado a la vez**: antes de cambiar de lado, se guarda. Así no chocan los cambios.

## Dónde va cada cosa

| Qué | Dónde |
| --- | --- |
| En qué quedamos, decisiones, pendientes | `docs/bitacora.md` |
| Trabajo para el navegador y su resultado | `docs/tareas/` |
| Ideas | `docs/ideas.md` |
| Reglas y requisitos | `docs/guia-del-concurso.md` |
| Enlaces y tecnologías | `docs/recursos.md` |

## Cómo gastar menos tokens

1. **Una conversación por tarea.** Al terminar, `/cerrar` y luego `/clear`. Una conversación larga cuesta más en cada mensaje, porque se vuelve a procesar entera.
2. **Leer solo lo necesario.** Cada tarea dice qué archivos leer. Los grandes se buscan con `grep`, no se leen completos.
3. **`CLAUDE.md` corto**, porque se carga siempre. El detalle va en otros archivos.
4. **Bitácora corta.** Con más de unas 100 líneas, lo viejo pasa a `docs/bitacora-archivo.md`.
5. **Navegador solo cuando hace falta**: sitios con sesión, formularios, probar nuestra página. Leer texto de la página gasta menos que tomar capturas.
6. **Guardar lo averiguado** con su enlace, para no investigarlo dos veces.
7. **Modelo según el trabajo**: uno ligero para clics y tareas simples, uno potente para decidir la idea o programar algo difícil. Se cambia con `/model`.
8. **Pedidos concretos y juntos.** Un mensaje con todo gasta menos que cinco a medias.
