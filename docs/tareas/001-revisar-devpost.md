# 001: revisar Devpost

**Estado:** hecha (24 dic 2026)

**Objetivo:** saber si algo cambió en el concurso y si el registro está hecho. También sirve para probar
que el mecanismo de trabajo funciona.

**Leer antes:** la sección 3 de `docs/guia-del-concurso.md`.

**Pasos**

1. Abrir <https://cognizant-agenticweb.devpost.com/> y ver si aparece como registrado o sale "Join hackathon".
2. Abrir la pestaña de novedades (Updates) y anotar los avisos con su fecha.
3. Abrir <https://cognizant-agenticweb.devpost.com/details/dates> y comparar las fechas con la guía.
4. Abrir <https://cognizant-agenticweb.devpost.com/rules> y comparar con `docs/reglas-oficiales.md` las
   secciones de fechas, requisitos, criterios y premios.
5. Buscar si todavía hay créditos gratis de Otari y cómo se piden.

**Preguntar antes de:** registrarse, aceptar condiciones, enviar formularios o escribir a alguien.

**Listo cuando:** el resultado responde: ¿registrado?, ¿qué avisos hay?, ¿cambió alguna fecha o regla?, ¿hay créditos?

## Resultado

### ¿Registrado?

**No.** Hay sesión iniciada en Devpost, pero la [portada](https://cognizant-agenticweb.devpost.com/) sigue mostrando "Join hackathon".
No se pulsó.

### Avisos ([Updates](https://cognizant-agenticweb.devpost.com/updates))

Devpost los muestra con fecha relativa; las fechas sin aviso de origen son aproximadas.

| Fecha (2026) | Aviso |
| --- | --- |
| ~17 dic | La etapa 1 corre `conformance/check_site.mjs` ([aviso](https://cognizant-agenticweb.devpost.com/updates/48336-please-check-your-submission-is-spec-compliant)) |
| 17 dic | [Preguntas y respuestas](https://cognizant-agenticweb.devpost.com/updates/48335-office-hour-dec-17-summary-faq) del office hour |
| ~16 dic | [Enlace nuevo de Slack](https://cognizant-agenticweb.devpost.com/updates/48319-new-url-for-slack-channel-office-hours-tomorrow) |
| ~11 dic | Office hour del 17 dic |
| ~11 dic | [Se suma SWAG de Aston Martin F1](https://cognizant-agenticweb.devpost.com/updates/48254-alonso-and-stroll-signed-aston-martin-f1-swag-added-to-prize-fund) a los premios |
| ~10 dic | [Segunda ronda de créditos Otari](https://cognizant-agenticweb.devpost.com/updates/48237-new-otari-credits-available) (ya agotada) |
| ~2 dic | Office hour del 3 dic |
| 24 nov | [Preguntas y respuestas](https://cognizant-agenticweb.devpost.com/updates/47965-office-hour-nov-24-9am-pt-q-a-summary) del office hour |
| nov | Avisos de office hours y dos artículos de inspiración (web agéntica y negociación entre agentes) |

### Lo más útil de las preguntas y respuestas

- **Demo sin clave:** vale si ejecuta las instrucciones de la red. El "modelo" puede ser un script que
  solo responde sobre el sitio, detrás de la URL base del manifest, con chat de entrada y salida.
  El visitante igual debe poder poner su clave.
- **Claves:** los jueces traen las suyas; aceptar cualquier endpoint compatible con OpenAI. La clave del
  visitante nunca pasa por nuestro servidor (descalifica).
- **Falla más común:** no tener `agent-manifest.json` en la URL exacta que se entrega.
- **Etapa 1:** solo revisa la URL entregada. No hace falta MCP ni un segundo origen.
- **Evaluación:** primero leen el formulario, luego el video y luego prueban el sitio. Pesa la utilidad,
  la seguridad (resistencia a inyecciones) y la originalidad: agrupan por caso de uso.
- **Video:** permiten herramientas de voz y doblaje; si se narra en otro idioma, subtítulos en inglés.
- **Editar la entrega:** las veces que se quiera hasta el cierre. Después se pueden corregir errores del sitio.

### ¿Cambió alguna fecha o regla?

- **Reglas:** no. Las secciones de fechas, requisitos, criterios y premios coinciden con
  `docs/reglas-oficiales.md` ([en línea](https://cognizant-agenticweb.devpost.com/rules)).
- **Fechas** ([página](https://cognizant-agenticweb.devpost.com/details/dates)): cierre, evaluación y ganadores igual que la guía. Solo cambia
  el inicio (11:15 pm en esa página, 11:00 pm en las reglas), que ya pasó. Las preguntas del 17 dic
  estiman el anuncio público hacia el 20 ene, por confirmar.
- **Contradicción en el video:** la portada exige que la persona explique sin IA; las reglas dicen
  "should"; las preguntas del 17 dic permiten voz y doblaje con IA. Lo seguro: narrar con voz propia.

### ¿Hay créditos gratis de Otari?

**No.** Hubo dos tandas para los primeros 100 y se agotaron
([17 dic](https://cognizant-agenticweb.devpost.com/updates/48335-office-hour-dec-17-summary-faq)). El equipo dijo que preguntaría por otra ronda y lo avisaría en Updates.
