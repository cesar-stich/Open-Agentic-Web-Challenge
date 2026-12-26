# 002: antes de firmar en cuotas (celular, carro)

> "Puede ser un agente que ayude a comprar carro o te cotice. No sé si has escuchado de Maquimás: hacen cotizaciones de carros a largo plazo.
> También tener acceso a información de ventas, o incluso legal, para ver los contratos."

> "Eso de los carros también hay para sacar celulares y ese tipo de servicios. Ahí sí sirve el agente, porque la mayoría no lo entiende."

**Estado:** en revisión. Empezó solo con carros y se amplió el 24 de diciembre.

## Giro propuesto el 26 de diciembre: el vendedor contra tu defensor

Motivo: el usuario no quiere algo que Claude solo ya resuelva, y esta es la idea que ve más novedosa.

- El vendedor tiene su agente en su propia página, y quiere que firmes. Tu agente está de tu lado.
- Cada promesa del vendedor queda anotada y se compara con la cláusula del contrato: coincide, se contradice o no aparece.
- El código calcula la plata y mueve la línea de tiempo.
- Ejemplo: "en 3 meses tienes tu carro" contra "se entrega por sorteo o remate".
- La empresa, el contrato y el vendedor del demo son inventados.
- Pregunta para el jurado: cuando cada tienda tenga una IA que vende, ¿quién te defiende a ti?
- Riesgo a probar: que la discusión se entienda y no parezca teatro.

### Dónde vive el contexto del vendedor

- En archivos de su propia página: instrucciones del agente, un JSON con precios y reglas, y el contrato. Sin cuentas ni base de datos en el demo.
- El historial de promesas queda en el navegador del visitante, que lo descarga.
- Revisados 10 archivos de red el 26 de diciembre: se repite el patrón de agente con instrucciones y acciones que leen datos de su página. Firm Offer además firma ofertas en el servidor de la tienda.
- **Los más parecidos:** Soi lee un contrato de trabajo y le pregunta también al asistente de la agencia; Demo Lender negocia un préstamo con reglas fijas. Lo que nos separa es anotar lo que promete el vendedor y contrastarlo con el contrato.

## La idea ampliada

Cada venta en cuotas se explica distinto, y por eso no se pueden comparar. El sitio las pasa todas a **las mismas tres preguntas**:

1. ¿Cuánto pago de más?
2. ¿Desde cuándo es mío?
3. ¿Qué pierdo si en el mes N ya no puedo pagar?

La tercera es la que casi nadie te dice. Se ve moviendo una barra con los meses.

| Caso | Qué suele no entenderse | Fuente |
| --- | --- | --- |
| Celular en cuotas | Mientras pagas, el equipo sigue siendo de la empresa, y te lo puede bloquear a distancia si no pagas una cuota | [Claro Perú](https://www.claro.com.pe/funcionalidad-de-bloqueo-de-equipos/) |
| Préstamo rápido | S/ 1,000 se vuelven S/ 1,465 en 5 quincenas (costo anual publicado: 2,351%) | [Ejemplo de la propia empresa, feb. 2025](https://apurata.com/) |
| Carro por fondo colectivo | No es préstamo: sale por sorteo o remate | Ver abajo |

- Solo [el 22% de los peruanos puede calcular una tasa de interés simple](https://www.infobae.com/peru/2026/10/06/ocho-de-cada-diez-peruanos-no-saben-calcular-una-tasa-de-interes-que-se-usa-en-tarjetas-prestamos-y-mas/), según un estudio presentado con la SBS.
- El tope de interés para créditos de consumo es [114.68% anual](https://estadisticas.bcrp.gob.pe/estadisticas/series/diarias/resultados/PD38590DD/html) (BCRP, desde noviembre de 2026). Supuesto por confirmar: el costo total puede pasar ese número porque también suma comisiones.

**Para qué sirve el agente, y no solo una calculadora:** lee el anuncio, el chat o el contrato que pegues; nota qué dato falta; se lo pregunta al sitio del vendedor; y pide otra oferta a otro sitio en los mismos términos. El código hace las cuentas.

**Alcance sugerido:** celular primero (todos tienen uno y se entiende en cualquier país) y carro como segundo caso. El préstamo rápido solo como comparación.

**Ojo con el parecido:** Pinjam Aman ya revisa ofertas de préstamos en Indonesia, y Soi contratos de trabajo. Lo nuestro es comprar cosas en cuotas y ver qué pasa si dejas de pagar. En la lista no hay ninguno de compras en cuotas.

**Corrección del 24 de diciembre:** el tema es nuevo en la lista, pero el formato "revisa antes de firmar o pagar" ya está muy usado: Soi, Jeonse Guard, RERA Saathi, Pinjam Aman, ContractLens, Nijama y Plainly. Por eso la originalidad baja de 4 a 3.

**Puntaje de la versión ampliada:** 4 / 5 / 5 / 3.

**Primer riesgo a probar:** conseguir una hoja resumen real de un celular en cuotas y una cotización de fondo colectivo.

## Detalle del caso carro

**Nombre:** falta definir.

**Persona exacta que lo usa:** alguien que quiere su primer carro, no consigue crédito del banco y le ofrecen un fondo colectivo.

**Qué hace hoy y qué le duele:** firma creyendo que es un préstamo. No lo es: es un grupo que junta plata, y cada mes el carro sale por **sorteo** o por **remate** (gana quien adelanta más cuotas).
Según [La Razón](https://larazon.pe/el-lado-oscuro-de-los-fondos-colectivos/), los reguladores dicen que más del 70% de las quejas no son estafa, sino gente que no entendió lo que firmó.

**Es legal.** Maquimás (EAFC Maquisistema S.A.) está autorizada y supervisada por la SMV. La idea no es acusar a nadie, sino que la gente entienda.

**Qué hace el sitio:** pones tu cuota y mueves una línea de tiempo. Ves cuándo podrías recibir el carro, cuánto pagas en total y **cuánto pierdes si te retiras** en cada mes, al lado de un crédito del banco y de ahorrar solo.
Entrega una hoja con las preguntas que debes hacer antes de firmar.

**Qué otros sitios participan:**

| Sitio | Qué aporta |
| --- | --- |
| Administradora del fondo (inventada) | Reglas de su contrato y cotización |
| Banco (inventado) | Cuota y costo total del crédito |
| Concesionario (inventado) | Precio del carro |
| Registro | Si la empresa está autorizada |

**Datos reales:**

- El [contrato público de Maquimás](https://maquimas.pe/strapi/uploads/Contrato_Maquimas_Auto_Ahorro80_f9a04f49d5.pdf). Según nuestra lectura, sin revisión de un abogado, si te retiras después de la primera asamblea y sin haber recibido el carro (cláusulas 10.3 a 10.5):
  - no te devuelven inscripción, administración ni seguros;
  - pierdes las primeras dos cuotas capital;
  - lo demás vuelve sin intereses, por un sorteo trimestral o recién cuando termina el grupo.
- [78,643 clientes](https://elcomercio.pe/economia/peru/fondos-colectivos-numero-de-asociados-supera-los-78-mil-tras-crecer-19-en-un-ano-l-ultimas-noticia/) a junio de 2026, 19.1% más que un año antes.
- Falta: conseguir tarifas reales de cuota de administración e inscripción, y tasas de crédito vehicular.

**Qué decide el código y qué el modelo:** el código calcula todo (probabilidad, costos, penalidades). El modelo conversa, lee la oferta que pegues y explica.

**Escena de 20 segundos:** "Me dijeron que en 3 meses tengo mi carro". Mueves la barra al mes 3 y sale la probabilidad real; la mueves a "me retiro" y ves la plata que no vuelve.

**Proyectos parecidos en la lista:** YourOwnAuto (historial de autos en EE. UU.), Soi (contratos de trabajo en el extranjero), Pinjam Aman (préstamos en Indonesia). Ninguno sobre fondos colectivos.

**Por qué lo entendería un jurado extranjero:** en Brasil es el *consórcio* y en India los *chit funds*. (De conocimiento general, falta poner fuentes.)

**Puntaje de este caso solo:** 5 / 5 / 4 / 5.

**Primer riesgo a probar:** conseguir una cotización real completa, para que las cuentas salgan de números verdaderos.

**Cuidado:** en el video no se pueden mostrar marcas ajenas sin permiso, así que la empresa del demo debe ser inventada. No es asesoría legal ni financiera, y hay que decirlo.
