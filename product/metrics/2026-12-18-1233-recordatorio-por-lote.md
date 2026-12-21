---
spec: product/specs/2026-12-16-1200-recordatorio-por-lote.md
exposure-plan: product/exposure-plans/2026-12-16-1513-recordatorio-por-lote.md
level: Nivel 1 — Anoto un lote, me suena mi aviso y me preguntan si no respondí
status: designed
---

# Métricas de: Aviso por lote con fecha límite

## Audiencia objetivo
Personas activas en la aplicación durante las 6 semanas del Nivel 1 que dicen guardar vino de cajas, viajes o club "para ir abriendo". Se identifican con una pregunta en la aplicación: "¿Tienes vino guardado de una caja, un viaje o el club para ir abriendo?".
Fuente: segmento de `product/overview.md` (aficionados con 10 o más botellas que compran por impulso o para guardar), acotado por la conducta de Teresa Ibáñez (`product/personas/teresa-ibanez.md`). Tamaño: desconocido.
La audiencia del plan ("anotan al menos un lote") no sirve como base, porque haría que `acquisition` diera 100% siempre: pasa a ser el numerador de `acquisition`.
Unidad: AARS se cuenta por persona. Los criterios del plan, que se cuentan por aviso, van como lecturas aparte dentro de `activation`.

## Frecuencia esperada
Un lote nuevo cada 1 a 3 meses por persona: cada vez que llega una caja, se vuelve de un viaje o llega el club. `assumption`: ninguna fuente mide cada cuánto llegan los lotes. La pista más cercana es que 5 de 7 casos de Teresa están en un club (`product/insights/2026-11-02-1805-eleccion-y-registro-de-vino.md`).
No hay que confundirla con la frecuencia de la pérdida, que es de una o dos veces al año (`product/insights/2026-11-02-1809-entrevistas-eleccion-y-registro.md`).
Define una ventana de retención de 90 días.

## Acquisition
- **Señal:** anota un lote.
- **Definición ampliada:** personas de la audiencia objetivo que anotan ≥1 lote (vino y cantidad) durante las 6 semanas del nivel.
- **Cálculo:** personas con ≥1 `lote_anotado` / audiencia objetivo, en 6 semanas.
- **Meta:** 40% · **Por qué:** la audiencia dice tener el problema, pero no todos tendrán un lote nuevo en 6 semanas, y la usabilidad no se ha probado. Cifra provisional, sin benchmark.
- **Paso intermedio, agendar el aviso:** personas con ≥1 `aviso_agendado` / personas con ≥1 `lote_anotado`. **Meta:** ≥80%. Si queda bajo eso, hay que revisar el uso antes de leer `activation`, porque el Nivel 1 no debería fallar por usabilidad (creencia 20).
- **CES (esfuerzo), leído junto al paso intermedio:** "¿Qué tan fácil fue anotar el lote y agendar tu aviso?" (1–7), al terminar de agendar el primer aviso, una vez por persona. Corte: 5 o más. Es una alerta de usabilidad, no cuenta como `satisfaction`.
- **Eventos necesarios:**
  - `perfil_guarda_lotes_respondido` {persona, respuesta, fecha}
  - `lote_anotado` {persona, lote_id, vino, n_botellas, fecha}
  - `aviso_agendado` {persona, lote_id, aviso_id, fecha_aviso, calendario (google / outlook / apple), fecha_ya_planeada (sí / no), origen (lote_nuevo / resto_mismo_flujo / resto_después / pospuesto), fecha}
  - `agendamiento_abandonado` {persona, lote_id, paso, fecha}
  - `ces_mostrada` {persona, aviso_id, fecha} · `ces_respondida` {persona, aviso_id, puntaje (1–7), fecha}

## Activation
- **Señal:** un aviso ya sonado termina en "abrí", "decidí" (con fecha u ocasión concreta) o "regalé o cociné" dentro de los 30 días siguientes, respondido desde el aviso o desde el mensaje de los 7 días.
- **Definición ampliada:** personas de la audiencia objetivo con ≥1 aviso sonado. Cada aviso pospuesto vuelve a contar 30 días desde su nueva fecha.
- **Umbral de la señal:** ≥1 aviso resuelto · **Por qué:** según la hipótesis de la spec, el valor es que el lote se tome o tenga un destino decidido antes de pasarse, y eso ocurre desde el primer aviso resuelto. Con un lote cada 1 a 3 meses, casi nadie tendrá dos avisos sonados en 6 semanas. · **No cuentan:**
  - "posponer": su valor se mide en los avisos pospuestos que después se resuelven;
  - "ya no está": su valor se mide en `retention` y en la alerta de "ya no está";
  - no responder;
  - abrir antes de que suene el aviso (como A08 en T2): no lo causó el aviso, se registra aparte.
- **Cálculo:** personas con ≥1 aviso resuelto / audiencia objetivo. Se lee 30 días después del último de los 12 avisos sonados que se cuentan.
- **Meta:** 15% de la audiencia; conversión ≥50% de quienes tienen un aviso sonado · **Por qué:** sale de encadenar 40% × 80% × 50%, y el 50% es el umbral del plan y de la creencia 14.
- **Lecturas por aviso (criterios del plan):**
  - Avisos resueltos / avisos sonados ≥50% → creencia 14 y primer criterio de avance.
  - La misma tasa sin los avisos con `fecha_ya_planeada = sí` ≥25% → segundo criterio y creencia 15.
  - Lo que resolvió el mensaje de los 7 días / avisos sin respuesta a los 7 días ≥1 de cada 3 → creencia 17.
- **Lecturas de apoyo (sin meta de avance):**
  - Tasa de respuesta al aviso: avisos sonados con cualquiera de las cinco opciones / avisos sonados, separada por opción.
  - Avisos pospuestos que después se resuelven / avisos pospuestos.
  - Alerta de "ya no está": si más de 1 de cada 5 respuestas es "ya no está", la cantidad registrada no calza con la real, y hay que mirar eso antes que el valor. Umbral provisional.
- **Eventos necesarios:**
  - `aviso_sonado` {persona, aviso_id, lote_id, fecha}: lo registra la app cuando llega la fecha agendada, no el calendario externo, que no avisa cuándo dispara el evento. Un aviso pospuesto vuelve a sonar en su nueva fecha. *(Decisión del PM, 2026-12-21, tras `product/insights/2026-12-21-1148-stakeholder-review-update-ingenieria.md`.)*
  - `aviso_respondido` {persona, aviso_id, opción (abrí / decidí / regalé_cociné / ya_no_está / posponer), origen (aviso / mensaje_7d), n_abiertas, estado (bien / cansada), fecha_u_ocasión_decidida, nueva_fecha, fecha}
  - `mensaje_7d_enviado` {persona, aviso_id, canal (whatsapp / correo), fecha}
  - `mensaje_7d_baja` {persona, canal, fecha}
  - La apertura antes del aviso se obtiene de `aviso_respondido` con opción "abrí" y fecha anterior a la del aviso.

## Retention
- **Señal:** una persona activada anota otro lote y agenda su aviso, en una ventana de 90 días.
- **Definición ampliada:** personas activadas de la audiencia objetivo. Cuenta `aviso_agendado` con `origen = lote_nuevo`. No cuentan "posponer", el aviso para el resto agendado en la misma respuesta de "abrí" (se registra aparte, también si lo agenda después) ni abrir la aplicación sin anotar nada.
- **Curva de retención:** cohortes por mes de la primera activación. Se sigue el % acumulado que ya volvió a los 30, 60 y 90 días, y después por periodos de 90 días (91–180, 181–270, …). Se usa el % acumulado y no el mensual porque, con un lote cada 1 a 3 meses, una persona fiel puede no anotar nada en un mes.
- **Cálculo:** personas activadas con un lote nuevo agendado en ≤90 días / audiencia objetivo.
- **Meta:** ≈5% de la audiencia; conversión ≥30% de los activados · **Por qué:** el único benchmark del proyecto es de 20 a 30% sobre activados, para un uso ≥2 veces al mes (creencia 3). Aquí la ventana es más larga, así que se toma el extremo alto. Si queda muy bajo, lo primero que hay que revisar es la frecuencia supuesta.
- **En el Nivel 1:** `not computable`. Las 6 semanas más los 30 días de lectura no alcanzan a cubrir los 90 días. Se informa el % acumulado a 30 y 60 días como lectura direccional, sin compararla con la meta.
- **Lectura de apoyo:** de quienes respondieron "ya no está", cuántos anotan otro lote en 90 días.
- **Eventos necesarios:** `lote_anotado`, `aviso_agendado` (con `origen`) y `aviso_respondido` (de este último sale la fecha de la primera activación).

## Satisfaction
- **Instrumento:** CSAT en la aplicación · **Pregunta:** "¿Qué tan satisfecho o satisfecha quedaste con el aviso de {vino}?" (1–5), con un comentario opcional: "¿Qué le cambiarías?" · **Cuándo se muestra:** justo después de la primera respuesta a un aviso, con cualquiera de las cinco opciones, desde el aviso o desde el mensaje de los 7 días. Una vez por persona en el nivel · **Corte:** 4 o 5.
- **Definición ampliada:** personas de la audiencia objetivo que responden con 4 o más. Quien nunca respondió el aviso no ve la encuesta: la spec pide no insistir después del mensaje de los 7 días, y ese grupo ya aparece en la tasa de respuesta.
- **Cálculo:** personas con 4 o más / audiencia objetivo. Se informa aparte la tasa de respuesta, el % de 4 o más entre quienes respondieron y ese % separado según la opción elegida en el aviso.
- **Meta:** ≥70% con 4 o más entre quienes respondieron; ≈8% sobre la audiencia · **Por qué:** 70% es un piso común para un CSAT de 4 o más. El 8% sale de encadenar 40% × 80% × 70% (respuesta al aviso, `assumption`) × 50% (respuesta a la encuesta, `assumption`) × 70%. Con menos de 12 respuestas, la lectura es direccional.
- **Eventos necesarios:**
  - `csat_mostrada` {persona, aviso_id, opción_del_aviso, origen (aviso / mensaje_7d), fecha}
  - `csat_respondida` {persona, aviso_id, puntaje (1–5), comentario, fecha}
  - `csat_cerrada_sin_responder` {persona, aviso_id, fecha}
- **Para más adelante:** la pregunta de Sean Ellis ("¿Qué tan decepcionado o decepcionada estarías si ya no pudieras usar estos avisos?") se guarda para el nivel en que se pruebe el precio.

## Métricas de negocio
Tal como están declaradas en `product/overview.md`. No hay una sección del sponsor.
- **Creencia 7** [viability]: al menos el 25% de los usuarios activados sigue usando el producto al menos 1 vez al mes después de 3 meses. *(Umbral provisional.)* → `not computable` en el Nivel 1, porque pide 3 meses.
- **Creencia 19** [viability]: la revisión del sommelier, en máximo 5 días hábiles, cuesta lo bastante poco por lote. *(Umbral por definir.)* → no aplica en el Nivel 1, que no tiene sommelier.
- **Creencia 21** [viability]: al menos el 25% de quienes agendaron avisos con el producto paga por seguir usándolo. *(Umbral provisional.)* → `not computable` en el Nivel 1, porque no se cobra nada. Una señal de pago anterior necesita una prueba aparte (`/design-solution-tests`, por ejemplo una *fake door* con pago por lote).

## Conciliación con el plan de exposición
- **Avanza / se detiene, ≥50% de los avisos resueltos en 30 días (contando el mensaje de los 7 días):** `activation`, lectura por aviso, meta ≥50%.
- **Avanza / se detiene, ≥25% sin las fechas ya planeadas:** `activation`, lectura por aviso sin `fecha_ya_planeada = sí`, meta ≥25%.
- **Avanza / se detiene, <1 de cada 10 personas pide dejar de recibir el mensaje de los 7 días:** ninguna métrica AARS. Control aparte: personas con `mensaje_7d_baja` / personas con ≥1 `mensaje_7d_enviado`, tope <10%.
- **Mínimo de 12 avisos sonados:** condición para leer `activation`.
- **Lo que resuelve el mensaje de los 7 días, aparte (creencia 17):** `activation`, lectura por aviso, ≥1 de cada 3.
- **Duración de 6 semanas:** la exposición dura 6 semanas, pero la lectura se hace 30 días después del último de los 12 avisos que se cuentan, para que ningún aviso quede cortado.
- **Sin criterio en el plan (son alertas, no detienen el nivel):** `acquisition` (40%), el paso de agendar (≥80%), el CES (5 o más), la alerta de "ya no está" (>1 de cada 5) y `satisfaction` (≥70% entre quienes respondieron). Si los avisos se resuelven pero el CSAT sale bajo, puede que la gente use la función porque no tiene otra opción, y eso hay que revisarlo aunque el nivel avance.
- `retention`: `not computable` en el Nivel 1. El plan no tiene criterio de retención.
