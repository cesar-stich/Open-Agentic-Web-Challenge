# 007: el taller que diseña contigo

**Estado:** en revisión (recomendada).

**Nombre:** falta definir.

**Persona exacta que lo usa:** alguien que necesita un mueble de melamina a medida y no sabe medir, diseñar ni pedirlo. Del otro lado, el carpintero dueño de la página.

**Qué hace hoy y qué le duele:** manda una foto y espera una cotización "más o menos". Es una suposición: falta hablar con carpinteros.

**Qué hace el sitio:** la persona dice "quiero un ropero, tengo este hueco y 600 soles". El mueble aparece en 3D y cambia mientras conversan. El agente trabaja con los retazos, las máquinas y la agenda del taller, y da un precio que el taller acepta cumplir.

**Por qué sobrevive a Claude en el navegador:** Claude puede dibujar un mueble o hacer clics aquí, pero no conoce los retazos ni el costo del taller, y no puede comprometer precio ni fecha en nombre del dueño.

**Qué otros sitios participan:** un proveedor de tableros inventado, que confirma stock y precio.

**Qué decide el código y qué el modelo:** el modelo entiende el pedido y propone cambios. El código valida medidas, acomoda los cortes, calcula el precio y no baja del mínimo que fijó el dueño.

**Dónde vive lo privado:** los archivos del sitio son públicos, así que el costo y el precio mínimo van en una función pequeña de servidor. El agente corre en el navegador.

**Escena de 20 segundos:** "no me alcanza". El agente cambia una puerta por un retazo que sobró, el mueble cambia en 3D y el precio baja.

**Proyectos parecidos en la lista:** ninguno de muebles a medida, buscando por palabras el 26 de diciembre. Fuera del concurso existen configuradores de muebles; falta revisarlos.

**Puntaje:** 4 / 5 / 3 / 4.

**Riesgos:** impacto social menor que otras ideas; que parezca un configurador común; el taller del demo es inventado, salvo que consigamos uno real.

**Primer riesgo a probar:** que el mueble cambie bien en 3D al pedirlo con palabras.
