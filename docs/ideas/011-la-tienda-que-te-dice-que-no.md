# 011: la tienda que te dice "no lo compres"

**Estado:** en revisión (recomendada). Usa la premisa que el usuario ve más fuerte: página normal, de uso frecuente, con un agente que sabe y puede lo que solo el dueño sabe y puede.

**Cambio del 26 de diciembre:** ya no son zapatillas. El usuario notó que nadie las devuelve a los meses, así que la tienda no se enteraría de cómo duran. Pasa a ser una **tienda con taller de laptops y celulares reacondicionados**: vende, da garantía y repara, así que sí ve qué falla, cuándo y cuánto cuesta arreglarlo. El agente también responde "¿lo arreglo o lo boto?". Lo que sigue abajo se escribió con zapatillas; vale el mecanismo, no el producto. Falta buscar si ya existe con este producto.

**Nombre:** falta definir.

**Persona exacta que lo usa:** quien va a comprar zapatillas en línea y no sabe si le van a durar o quedar.

**Página:** una tienda en línea de zapatillas (inventada). Funciona sin agente.

**Qué hace el sitio:** la persona cuenta para qué las quiere. El agente compara con lo que la tienda sabe por dentro: devoluciones, motivos y fallas. Si no le conviene, lo dice y tacha el producto en pantalla. Si le conviene, ofrece una promesa por escrito: "si se despega antes de 6 meses, te la cambio".

**Por qué sobrevive a Claude en el navegador:** Claude lee reseñas y la ficha. No ve los motivos de devolución ni puede dar una garantía en nombre de la tienda.

**Qué otros sitios participan:** el zapatero que repara (inventado), que dice qué modelos le llegan rotos y si se pueden arreglar.

**Qué decide el código y qué el modelo:** el modelo entiende el uso y explica. El código calcula los porcentajes, exige un mínimo de ventas para opinar y limita qué promesas se pueden dar.

**Dónde vive lo privado:** las ventas y devoluciones van en un servidor pequeño que solo entrega totales, nunca datos de clientes.

**Escena de 20 segundos:** la persona va a pagar la zapatilla más cara y el agente de la propia tienda la frena: "no te la vendo para eso".

**Qué existe:** una búsqueda el 26 de diciembre no encontró una tienda que ya lo haga. Un proveedor [defiende la idea de asistentes que dicen que no](https://highsky.ai/blog/good-assistant-says-no-ai-recommendations). En EE. UU., una [encuesta](https://www.thescxchange.com/move/blue-yonder-46-of-people-who-shop-with-ai-have-returned-what-they-bought) dice que 46 % de quienes compran con IA devolvió algo. En la lista, ReturnRights Desk trata derechos después de comprar.

**Puntaje:** 4 / 5 / 4 / 4.

**Riesgos:**

- "¿Por qué una tienda haría eso?" Respuesta: menos devoluciones y clientes que vuelven. Falta probarlo.
- El dueño podría mentir. La promesa escrita ayuda, porque mentir le cuesta.
- Los datos del demo son inventados y hay que decirlo.

**Primer riesgo a probar:** que el "no" se sienta honesto y útil, y no un truco para vender otra cosa.
