---
feature: recordatorio-por-lote
opportunity: perder-botellas-sin-abrir-a-tiempo
solutions: product/solutions/2026-11-02-1857-perder-botellas-sin-abrir-a-tiempo.md
tests: product/tests/2026-11-12-1239-perder-botellas-sin-abrir-a-tiempo.md
status: draft
---

# Aviso por lote con fecha límite

## Problema

Quienes compran por cajas o en viajes guardan lotes "para ir abriendo de a poco" y se olvidan de ellos hasta que el vino se pasa. Además, muchos no saben hasta cuándo aguanta. Pierden el lote completo, y les duele más por lo que significaba que por la plata. En la encuesta, a 4 de 5 casos como Teresa se les pasó una botella en 3 meses. Las tres pérdidas por olvido que aparecieron en las entrevistas fueron de lotes completos, de 6, 12 y 6 botellas. Hoy casi nadie hace algo para evitarlo: el registro con fechas se abandona y el orden físico falla.

> Evidencia: "Las iba a ir abriendo de a poco y me olvidé." — Marcela (Teresa Ibáñez), entrevista citada en `product/solutions/2026-11-02-1857-perder-botellas-sin-abrir-a-tiempo.md`
> Evidencia: "abrí la primera y estaba cansado, medio a nuez. Las otras cinco igual." — Marcela, `product/personas/teresa-ibanez.md`
> Evidencia: "Saber qué se venía, la columna de hasta cuándo tomarlo. Eso me hace falta." — Marcela, `product/insights/2026-11-02-1809-entrevistas-eleccion-y-registro.md`
> Evidencia: a 4 de 5 casos de Teresa se les pasó una botella en 3 meses; R21 y R46 no saben hasta cuándo aguantan sus botellas. `product/insights/2026-11-02-1805-eleccion-y-registro-de-vino.md`

## Para quién

**Teresa Ibáñez** (primary): compra por cajas o en viajes, guarda parte para más adelante y ya abandonó un registro. Pierde botellas por olvido y por no saber hasta cuándo aguantan. Este aviso no le pide llevar inventario.

## Recorrido de la persona

1. **Detonante:** Teresa vuelve de una viña o le llega la caja del club, y guarda un lote "para ir abriendo de a poco".
2. **Anota el lote:** escribe el vino (productor, nombre y cosecha), cuántas botellas son y **cómo lo guarda** (cava climatizada, lugar fresco, o clóset o mueble). Lo que dice de la guarda entra en la estimación.
3. **Recibe la fecha límite:** el producto estima un "abrir antes de", con un motivo de una línea y su origen: "Estimado" o "Revisado por sommelier". Si la estimación es de baja confianza, la revisa un sommelier antes de que ella la vea; mientras tanto, Teresa ve "Fecha en revisión: te avisamos". Si ni el sommelier puede estimarla, se le dice.
4. **Pone su propia fecha:** elige libremente cuándo quiere que le suene el aviso, por ejemplo una ocasión suya, con el límite a la vista. Puede ser cualquier fecha, incluso después del límite: en ese caso se le muestra que queda después, pero la fecha la decide ella. El aviso queda en **su propio calendario**: "Abrir o decidir: {vino} ({n} botellas)". No registra nada más de su cava.
5. **Olvida tranquila:** no tiene nada que mantener mientras tanto.
6. **Suena su aviso:** el día que eligió, con un enlace al límite vigente. Si el límite cambió después de agendar, ya se lo avisaron por WhatsApp o correo.
7. **Decide frente a la cava:** abre la botella, decide una fecha o una ocasión concreta, la regala o la cocina, la pospone, o marca que ya no está porque alguien la sacó. Si abre una, cuenta cómo estaba.
8. **7 días después de su aviso, si no respondió:** recibe un solo mensaje: "¿Qué pasó con {vino}?", con las mismas opciones.
9. **Aviso de límite, aparte del suyo:** si el vino sigue en su cava de la aplicación, 30 días antes del límite recibe un aviso del producto: "A {vino} le queda un mes". Este aviso no depende de la fecha que ella eligió.
10. **Resultado:** el lote se toma o tiene un destino decidido antes de pasarse. *Aquí llega el valor.* Si quedan botellas, agenda un aviso para el resto.

*Ninguna prueba cubre esta versión completa. T2 (ensayo) probó los pasos 4, 6 y 7, con la persona eligiendo su fecha, pero sin un límite a la vista y con el seguimiento a los 30 días. T3 (ensayo) probó la estimación del paso 3, sin el dato de guarda y sin revisión del sommelier. Los pasos 2, 8, 9 y 10 no se probaron.*

## Historias críticas

### Anotar un lote y recibir la fecha límite
Como Teresa Ibáñez, quiero que al anotar un lote me digan hasta cuándo abrirlo según cómo lo guardo, para no tener que averiguarlo yo.

Criterios de aceptación:
- [ ] Se piden el vino (productor, nombre y cosecha), la cantidad y la guarda (cava climatizada, lugar fresco, o clóset o mueble). No se pide nada más de la cava.
- [ ] Con la misma etiqueta, cambiar la guarda de "cava climatizada" a "clóset o mueble" da un límite igual o anterior, nunca posterior.
- [ ] Se muestra un solo límite de "abrir antes de", con una línea de motivo que menciona la guarda y con su origen: "Estimado" o "Revisado por sommelier". Si la estimación es un año, el límite es el 31 de diciembre de ese año.
- [ ] Si la estimación es de baja confianza, no se muestra el límite: se muestra "Fecha en revisión" hasta que el sommelier la confirme o la corrija.
- [ ] Si ni el sommelier puede estimarla, se dice "No pudimos estimar esta fecha" y la persona elige la fecha del aviso sin límite.
- [ ] Si el límite ya pasó o faltan menos de 30 días, se dice "Conviene abrirla pronto". La persona igual puede poner su fecha, y no se agenda un aviso de límite aparte.

Se basa en: T3 (ensayo) y en su regla `change`, que pide que un experto valide la fecha. En T3, el sommelier restaba años cuando el vino se guardaba sin climatizar y la IA no. También en la cita de Marcela ("Saber qué se venía [...] Eso me hace falta"), en R21 y R46, y en P2-04 (T2, ensayo), que no sabía hasta cuándo aguantaba su vino.

### Revisión del sommelier en los casos dudosos
Como Teresa Ibáñez, quiero que un experto revise la fecha cuando la estimación automática no es confiable, para no abrir demasiado pronto ni dejar pasar un vino poco conocido.

Criterios de aceptación:
- [ ] Va a revisión toda estimación con confianza baja, de un vino no encontrado o de un productor chileno chico.
- [ ] El sommelier ve la etiqueta, la guarda declarada, la estimación automática y sus fuentes, y deja un límite con una línea de motivo.
- [ ] La persona recibe la fecha revisada en un máximo de 5 días hábiles desde que anotó el lote.
- [ ] Si el límite cambia después de que la persona agendó su aviso (porque llegó la revisión o porque una botella estaba cansada), recibe un mensaje por WhatsApp o correo con el límite nuevo y su origen. Si su fecha quedó después, se le dice "Tu aviso queda después del nuevo límite" y puede cambiarla desde el mismo mensaje.
- [ ] La descripción del evento en el calendario no copia el límite: trae un enlace al límite vigente, para que nunca muestre uno viejo. El aviso de límite se recalcula con el límite nuevo.
- [ ] Queda registrado qué revisó el sommelier, cuánto cambió cada límite, cuántos minutos le tomó y en cuántos días hábiles respondió.

Se basa en: T3 (ensayo). Fue más débil en los vinos chilenos chicos (58,3%) y en las estimaciones de baja confianza. El plazo máximo de 5 días hábiles es el que se usó en T1. El cambio de límite después de agendar viene del panel de crítica (`product/insights/2026-12-16-1408-critique-recordatorio-por-lote.md`, synthetic).

### Poner mi propia fecha
Como Teresa Ibáñez, quiero elegir yo cuándo me suena el aviso, viendo el límite sugerido, para que suene en una ocasión en que de verdad pueda abrir la botella.

Criterios de aceptación:
- [ ] Ningún aviso se agenda sin que la persona elija su fecha. El producto no la elige por ella.
- [ ] El límite sugerido (o "Fecha en revisión") se ve junto al selector de fecha.
- [ ] Se puede elegir cualquier fecha futura. Si queda después del límite, se muestra "Queda después del límite sugerido ({fecha})" y se deja guardar igual.
- [ ] El evento aparece en el calendario que la persona elija (Google, Outlook o Apple), con el título "Abrir o decidir: {vino} ({n} botellas)" y, en la descripción, un enlace al límite vigente.
- [ ] Queda registrado si la fecha quedó antes o después del límite, y por cuánto.

Se basa en: T2 (ensayo). Los aciertos calzaron con ocasiones que la persona ya tenía, como Nochebuena, Año Nuevo, una visita o la playa (A05, A06, A10 y A12). Los fallos cayeron en días sin ocasión (A07 y A13).

### Decidir cuando suena el aviso
Como Teresa Ibáñez, quiero que el aviso me lleve a decidir qué hago con la botella, para no volver a dejarla para "algún día".

Criterios de aceptación:
- [ ] El aviso trae un enlace a cinco opciones: abrí, decidí (con fecha u ocasión), regalé o cociné, ya no está, y posponer.
- [ ] "Ya no está" no pide explicación ni pregunta quién la sacó. Solo pregunta cuántas quedan, con "ninguna" como primera opción, y corrige la cantidad del lote.
- [ ] "Decidí" no se guarda sin una fecha o una ocasión concreta.
- [ ] "Posponer" pide una fecha nueva y cambia el evento en el calendario. Si la nueva fecha queda después del límite, se avisa con el mismo mensaje y se deja guardar.
- [ ] Al elegir "abrí" en un lote de más de una botella, se pregunta cuántas abrió y cómo estaba (bien o cansada). Si quedan botellas, se ofrece un aviso para el resto. Si estaba cansada, el límite del resto se adelanta a hoy y se dice "Conviene abrir las demás pronto".

Se basa en: T2 (ensayo), en su categoría "decidió" (con fecha u ocasión), y en Ernesto: "uno guarda para una ocasión y la ocasión no llega" (`product/insights/2026-11-02-1809-entrevistas-eleccion-y-registro.md`). Lo del resto del lote se basa en el patrón de pérdidas de lote completo ("abrí la primera y estaba cansado [...] Las otras cinco igual", Marcela). "Ya no está" se basa en que otras personas de la casa sacan botellas sin avisar ("Mi marido se los tomó con un amigo, en septiembre. No me dijo", Marcela; también Verónica, Daniel, R11, R35 y R44), y en que un registro que no calza se abandona ("ya no le creía nada", Felipe). El panel de crítica lo marcó como el riesgo principal.

### Que no se pase aunque no responda
Como Teresa Ibáñez, quiero que me pregunten qué pasó después de mi aviso y que, aparte, me avisen cuando quede un mes para el límite, para que un aviso ignorado o puesto tarde no termine en una botella perdida.

Criterios de aceptación:
- [ ] 7 días después del aviso de la persona (y de cada aviso pospuesto), llega un solo mensaje: "¿Qué pasó con {vino}?", con las mismas cinco opciones. No se insiste.
- [ ] Si la persona ya respondió desde el aviso, no se manda el mensaje de los 7 días.
- [ ] Aparte de su aviso, si el vino sigue en la cava de la aplicación (quedan botellas que no se marcaron como abiertas, regaladas, cocinadas ni "ya no está"), 30 días antes del límite llega un aviso: "A {vino} le queda un mes", con las mismas cinco opciones.
- [ ] El aviso de límite se manda aunque la persona ya haya decidido una fecha o la fecha de su aviso quede antes o después. Solo no se manda si no quedan botellas de ese vino en la cava de la aplicación.
- [ ] Los dos mensajes llegan por WhatsApp o por correo, según lo que elija la persona, y no como eventos de calendario.
- [ ] Queda registrado qué resolvió cada mensaje: el de los 7 días y el aviso de límite.

Se basa en: T2 (ensayo). 11 de las 13 acciones con fecha ocurrieron dentro de 14 días después del aviso, y 8 de ellas el mismo día o al día siguiente. A16 abrió la botella recién con el mensaje de seguimiento: "justo con tu mensaje me acordé". El aviso de límite responde a que los avisos que fallaron no se iban a resolver esperando (A04, A13 y A20), y a que la pérdida es justamente que se pase el límite.

## Hipótesis

Creemos que quienes compran y guardan lotes, como Teresa Ibáñez, abrirán la botella o tomarán una decisión explícita sobre ella antes de que se pase. Lo harán si reciben un aviso en la fecha que ellos mismos eligieron, ven un límite sugerido (estimado según su guarda y revisado por un sommelier en los casos dudosos) y reciben, aparte, un aviso cuando queda un mes para ese límite. La razón es que la pérdida viene del olvido y de no saber hasta cuándo aguanta el vino.
Nos equivocamos si se cumple cualquiera de estas condiciones:
- Menos del 50% de los avisos de la persona termina en apertura o decisión explícita dentro de 30 días.
- Descontando los avisos puestos en fechas en que la persona ya pensaba abrir la botella, esa tasa queda bajo el 25%.
- Más de 1 de cada 4 botellas abiertas antes del límite estaba cansada, según la propia persona.
- Menos de la mitad de los avisos de límite (30 días antes) termina en apertura o decisión explícita antes del límite.

*Los 30 días de la primera condición son la ventana de medición, no un paso que viva la persona.*

## Alternativas consideradas

Exploradas en: `product/solutions/2026-11-02-1857-perder-botellas-sin-abrir-a-tiempo.md`
- A4 Revisión periódica delegada: `change` en el ensayo. Esta spec toma de A4 la estimación de la fecha en su versión asistida: la persona da el dato de guarda y un sommelier revisa los casos dudosos. Deja fuera la revisión de toda la cava.
- A1 Cava con fecha estimada y aviso: `parked`. Comparte con esta spec la fecha y el aviso, pero exige registrar todo el stock, y la evidencia está en contra de eso.
- A3 Lista visible en la cava: `parked`. Vuelve si se rechazan los avisos pero se mantiene una lista.
- A5 La fecha viene del vendedor: `discarded`. No cubre el stock actual y cambia de cliente.

## Probado antes de la spec

Probado en: `product/tests/2026-11-12-1239-perder-botellas-sin-abrir-a-tiempo.md`
- T2 Aviso agendado: passed (synthetic, rehearsal; 12/21 = 57%) · creencia 14. **result no longer applies:** la persona sigue eligiendo su fecha, como en T2, pero esta spec le muestra un límite sugerido, pregunta a los 7 días (en vez de a los 30) y suma un aviso de límite aparte. Nada de eso estaba en T2.
- T3 Estimar la ventana: failed (synthetic, rehearsal; 66,7% en total frente al 75% pedido, y 58,3% en vinos chilenos chicos frente al 60%) · creencia 11. Se incorpora en la versión `change` de su propia regla, sin mover el umbral. **result no longer applies:** T3 no tenía dato de guarda ni revisión del sommelier.
- T1 Revisión de cava: prueba A4, no esta spec.
- No hay pruebas reales. Las creencias 11 y 14 siguen abiertas.

Métricas: `product/metrics/2026-12-18-1233-recordatorio-por-lote.md`

## Supuestos

- [feature: recordatorio-por-lote] [value] Creencia 14 de `product/overview.md`. **No verificada en esta versión:** T2 probó el aviso sin un límite a la vista y con el seguimiento a los 30 días.
- [opportunity: perder-botellas-sin-abrir-a-tiempo] [feasibility] Creencia 11. Esta versión depende de su variante asistida, la creencia 18.
- [opportunity: perder-botellas-sin-abrir-a-tiempo] [value] Creencia 6.
- [opportunity: perder-botellas-sin-abrir-a-tiempo] [viability] Creencia 7. Con pocos avisos al año, un uso mensual es difícil por diseño.
- [feature: recordatorio-por-lote] [value] Creencia 15: el aviso de la persona con el límite a la vista (≥50%, y ≥25% descontando fechas ya planeadas).
- [feature: recordatorio-por-lote] [value] Creencia 16: el aviso de límite (30 días antes) resuelve al menos la mitad de los casos.
- [feature: recordatorio-por-lote] [value] Creencia 17: el mensaje a los 7 días resuelve al menos 1 de cada 3 avisos sin respuesta.
- [feature: recordatorio-por-lote] [feasibility] Creencia 18: la estimación con el dato de guarda y la revisión del sommelier cumple los umbrales de T3. Es la variante asistida de la creencia 11.
- [feature: recordatorio-por-lote] [viability] Creencia 19: la revisión del sommelier, en máximo 5 días hábiles, cuesta lo bastante poco por lote.
- [feature: recordatorio-por-lote] [usability] Creencia 20: anotar un lote toma menos de un minuto y el aviso queda en el calendario que la persona usa.
- [feature: recordatorio-por-lote] [viability] Creencia 21: al menos el 25% paga por seguir usándolo.
