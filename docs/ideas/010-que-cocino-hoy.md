# 010: ¿qué cocino hoy?

**Estado:** descartada el 26 de diciembre. Motivo: genérica. Los asistentes de [Walmart e Instacart](https://recipyapp.com/blog/grocer-ai-recipe-apps-2026) ya arman menús.

**Nombre:** falta definir.

**Persona exacta que lo usa:** quien cocina en casa y cada mañana decide el almuerzo con poca plata.

**Página:** la tienda en línea de un minimarket de barrio. Tiene sentido sin agente, y se vuelve a ella casi todos los días.

**Qué hace el sitio:** la persona escribe "somos 4, tengo 20 soles, hay arroz en casa". El agente llena la pantalla con un almuerzo completo, las cantidades y el carrito. Si algo no gusta, lo cambia ahí mismo. Al día siguiente recuerda lo que sobró, guardado en su navegador.

**Por qué sobrevive a Claude en el navegador:** Claude puede proponer una receta y llenar el carrito, pero no ve qué debe salir hoy ni puede rebajarlo. El agente de la tienda sí, dentro del límite que puso el dueño.

**Qué otros sitios participan:** la carnicería y la verdulería vecinas (inventadas), que completan lo que falta.

**Qué decide el código y qué el modelo:** el modelo propone el plato y entiende los cambios. El código calcula cantidades, vueltos, stock y la rebaja máxima. Los productos vencidos nunca se ofrecen.

**Dónde vive lo privado:** vencimientos, costos y rebaja máxima van en un servidor pequeño, porque los archivos del sitio son públicos.

**Escena de 20 segundos:** 20 soles arriba, la olla en el centro. Entra cada ingrediente, el saldo baja y termina en "sobran S/ 1.40".

**Proyectos parecidos en la lista:** Second Helping (excedentes para comedores y albergues), Lantern Lane (puestos de comida) y PantryGuard (alérgenos). Por palabras, no salió ninguno que arme el almuerzo diario con presupuesto.

**Puntaje:** 4 / 5 / 4 / 3.

**Riesgos:** las tiendas son un tema lleno en el concurso; existen apps de recetas con carrito, sin revisar; muchos compran en el mercado y no en línea; tienda inventada.

**Primer riesgo a probar:** que "20 soles para 4" dé un almuerzo creíble con precios reales de Lima.
