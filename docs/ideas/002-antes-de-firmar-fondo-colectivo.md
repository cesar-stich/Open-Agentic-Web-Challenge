# 002: antes de firmar por un carro (fondos colectivos)

> "Puede ser un agente que ayude a comprar carro o te cotice. No sé si has escuchado de Maquimás: hacen cotizaciones de carros a largo plazo.
> También tener acceso a información de ventas, o incluso legal, para ver los contratos."

**Estado:** en revisión (recomendada)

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

**Puntaje:** 5 / 5 / 4 / 5.

**Primer riesgo a probar:** conseguir una cotización real completa, para que las cuentas salgan de números verdaderos.

**Cuidado:** en el video no se pueden mostrar marcas ajenas sin permiso, así que la empresa del demo debe ser inventada. No es asesoría legal ni financiera, y hay que decirlo.
