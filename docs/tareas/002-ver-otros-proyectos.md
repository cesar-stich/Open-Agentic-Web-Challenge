# 002: ver cómo son otros proyectos

**Estado:** hecha (24 dic 2026), con límites anotados abajo

**Objetivo:** ver en vivo tres proyectos del concurso donde varios sitios se hablan entre sí, para saber
qué nivel hay y qué se puede hacer distinto. También prueba el acceso directo y `/tarea`.

**Leer antes:** la sección "Filtro" de `docs/ideas.md`.

**Sitios**

1. Lantern Lane, mercado nocturno donde cada puesto tiene su agente: <https://jottuyhoa2-beep.github.io/night-market-agents/>
2. Second Helping, comida sobrante de tiendas para bancos de alimentos: <https://second-helping-delta.vercel.app/>
3. Overlap, citas entre empresas sin compartir calendarios: <https://overlap-ana.vercel.app/>

**Pasos, en cada sitio**

1. Abrirlo en una pestaña nueva y esperar unos segundos, para que se vea la primera pantalla.
2. Decir en una frase qué se entiende sin leer mucho.
3. Probar la demo una sola vez, con el ejemplo que ofrezca la página. Si pide clave de IA, no poner
   ninguna: anotar que la pide y seguir.
4. Si sale una tarjeta para contactar a otro sitio del mismo demo, mostrarla y aceptarla.
5. Anotar qué hace muy bien, qué confunde y qué le falta.

**Preguntar antes de:** poner claves o datos personales, crear cuentas, o confirmar algo que no sea claramente una demo.

**Listo cuando:** hay una tabla con los tres sitios (qué se entiende al entrar, si funciona sin clave, lo
mejor, lo que confunde) y tres lecciones para nuestro proyecto. Lo que no se pudo probar está dicho.

## Resultado

Probados en Chrome el 24 dic 2026, sin poner ninguna clave.

| Sitio | Qué se entiende al entrar | ¿Funciona sin clave? | Lo mejor | Lo que confunde o falta |
| --- | --- | --- | --- | --- |
| [Lantern Lane](https://jottuyhoa2-beep.github.io/night-market-agents/) | Cada puesto de un mercado nocturno tiene su agente y una guía arma tu pedido en chino | Solo el catálogo y la lista de paradas. El chat pide clave | Se entiende al instante, se ve muy bien y avisa que el mercado es inventado | Sin clave no se ve lo principal: que los puestos conversen. La lista queda "sin precios: pregunta a la guía" |
| [Second Helping](https://second-helping-delta.vercel.app/) | La comida que sobra en tiendas va esta noche a bancos de alimentos | A medias. "Plan from all shop feeds" arma el recojo sin IA. El chat pide clave | Formulario con ejemplo ya puesto y resultado claro (43 porciones para 30 personas, 1 parada, hora de regreso) | El plan sin IA solo lee datos: no conversa con las tiendas ni aparta comida. Formulario largo (dietas y alérgenos) |
| [Overlap](https://overlap-ana.vercel.app/) | Preguntar si alguien está libre sin ver su calendario | Sí, completo, con un guion sin IA ("30-second demo") | Un botón muestra todo: tarjeta de permiso por sitio (con el mensaje exacto) y tabla de respuestas sí/no | El mensaje de la tarjeta sale cortado a media fecha. La página de abajo es densa (ajustes y registro de consultas) |

**No se probó**

- La tarjeta de contacto en Lantern Lane y Second Helping: solo sale con el chat con IA.
- El modelo gratis de Overlap, ni el envío de invitaciones ("send the requests").
- Las páginas propias de cada puesto o tienda.
- El celular.

**Tres lecciones para nuestro proyecto**

1. **La demo debe funcionar sin clave y mostrar la conversación entre sitios.** Un botón con guion, como el de Overlap, deja ver todo en menos de un minuto. Un jurado sin clave no ve lo mejor de los otros dos.
2. **La primera pantalla: una frase y un ejemplo ya lleno.** Los tres se entienden al entrar. Hay que igualarlo, y los ajustes y datos técnicos van escondidos.
3. **La tarjeta de permiso es el momento clave del video.** Debe leerse completa y en palabras simples. El recorte del mensaje ya está anotado como [issue 384](https://github.com/cognizant-ai-labs/agentic-web/issues/384): podría ser un aporte nuestro.
