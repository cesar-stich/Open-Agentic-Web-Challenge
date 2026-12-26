# 009: el trato entre dos que no confían

**Estado:** descartada el 26 de diciembre. Motivo del usuario: es un trato que se hace hablando; no justifica una página.

**Nombre:** falta definir.

**Persona exacta que lo usa:** la dueña de una casa que va a techar un cuarto y teme que el maestro se vaya con el adelanto. Del otro lado, el maestro que teme terminar y no cobrar.

**Qué hace hoy y qué le duele:** acuerdan por WhatsApp, ella adelanta la mitad y después discuten qué se prometió. [Caso en Ventanilla](https://larepublica.pe/videos/sociedad/2022/05/05/ventanilla-maestro-de-obras-pidio-pago-por-adelantado-a-familia-y-se-fugo-con-el-dinero/). No encontramos cifras de cuánto pasa.

**Qué hace el sitio:** una página neutral guarda el trato. El agente entrevista a cada uno por separado, parte la obra en etapas y propone qué foto demuestra cada una. La plata se separa por etapa y se suelta cuando ambos aceptan la prueba. Si no están de acuerdo, el agente ordena lo pactado y la evidencia; no inventa un culpable.

**Por qué no basta WhatsApp:** ahí nadie guarda la plata ni fija qué es "terminado".

**Por qué sobrevive a Claude en el navegador:** Claude ayuda a una de las partes. La otra no tiene por qué confiar en él, ni él puede retener la plata. Hace falta un lugar neutral con reglas iguales para los dos.

**Por qué no necesita unión:** cada uno entra por su propio interés.

**Qué otros sitios participan:** la página del maestro y una ferretería (inventadas), que recibe el pago de materiales directamente.

**Qué decide el código y qué el modelo:** el modelo entrevista, redacta etapas y describe evidencia. El código guarda el estado, los montos y las aprobaciones.

**Escena de 20 segundos:** la casa se construye por etapas en pantalla y en cada una se abre un candado con plata.

**Proyectos parecidos en la lista:** Guild Street (arma equipos y cierra precio con topes privados), Mendby (ofertas de reparación firmadas), ContractLens (revisa contratos), Three Numbers (lee historial de custodias). Por su descripción, ninguno sigue la obra por etapas con evidencia. Fuera, las plataformas de freelancers ya pagan por etapas.

**Puntaje:** 4 / 5 / 5 / 3.

**Riesgos:**

- Guardar plata ajena de verdad exige una entidad autorizada. En el demo el dinero es simulado.
- Una foto puede ser falsa y no prueba la calidad. No se usa como prueba única.
- El maestro puede negarse a entrar. Su motivo: ve la plata separada antes de empezar.
- El runtime oficial solo manda texto: la foto se programa aparte.
- Necesita un servidor pequeño para que los dos vean el mismo trato.

**Primer riesgo a probar:** dos ventanas, dueña y maestro, con el mismo trato y una etapa que se libera.
