---
marp: true
title: "Mi Cava: update para Ingeniería"
date: 2026-12-21
audiencia: Ingeniería
pedido: recurso
compara-con: ninguno
---

# Mi Cava: construimos primero el aviso por lote, sin fecha límite; la evidencia de la solución es simulada
Ingeniería · 21-12-2026 · Lectura: 5 min

**Te pedimos:** estimar el esfuerzo de la primera entrega y darnos una fecha de inicio, antes del 8 de enero. Si para estimar necesitan unos días de exploración técnica, nos dicen cuántos.

---

## Qué creíamos
Quien guarda cajas de vino "para ir abriendo" pierde lotes enteros por olvido o por no saber hasta cuándo aguantan. Un aviso en la fecha que elige, más un límite sugerido, lo evitaría sin llevar inventario.

---

## Qué aprendimos
- **El inventario se cae por las bajas.** De 6 personas que abandonaron un registro, 4 dejaron primero de anotar lo que sacaban, y en 3 otra persona de la casa también sacaba botellas (real: entrevistas con 12 personas). Por eso no pedimos inventario.
- **El aviso funciona, con poco margen.** 12 de 21 avisos hechos a mano terminaron en abrir o decidir (meta: 50%). Pero 5 ya estaban planeados: el aviso explica como mucho el 33% (sintético: simulación, no son personas reales).
- **Varios avisos fallaron por el canal:** se perdió el teléfono, sonó en el calendario del trabajo o en vacaciones (sintético).
- **Estimar la fecha límite no alcanza todavía.** Acertó en el 67% de los casos (meta: 75%) y en el 58% de los vinos chilenos chicos (meta: 60%), a USD 0,12 y 2 minutos por botella (sintético). Necesitará la revisión de un sommelier.

<!-- Fuentes: product/insights/2026-11-02-1809-entrevistas-eleccion-y-registro.md (real); product/tests/2026-11-12-1239-perder-botellas-sin-abrir-a-tiempo.md, Resultados T2 y T3 (synthetic, rehearsal) -->

---

## Qué decidimos: tres entregas, en orden
Cada una se libera solo si la anterior cumple su meta.
1. **Aviso propio y mensaje de seguimiento.** Es lo que pedimos estimar.
2. **Fecha límite estimada según cómo se guarda el vino**, revisada por un sommelier en los casos dudosos. Antes de construirla repetimos la prueba de estimación.
3. **Aviso 30 días antes del límite**, por WhatsApp o correo.

Las entregas 2 y 3 se muestran primero solo para vinos de gama alta o viñas chicas. Cómo (regla en el producto o feature flags) lo deciden ustedes; no urge.

<!-- Fuentes: product/exposure-plans/2026-12-16-1513-recordatorio-por-lote.md -->

---

## La primera entrega
**Se construye como** app móvil nueva. Hoy no hay app, cuentas ni backend.

**Entra:**
- Anotar un lote: productor, nombre, cosecha y cantidad.
- Elegir la fecha del aviso; el producto nunca la elige.
- Evento en el calendario que elija la persona (Google, Outlook o Apple): "Abrir o decidir: {vino} ({n} botellas)". El evento trae un enlace que abre las respuestas en la app.
- Cinco respuestas: abrí, decidí (con fecha u ocasión), regalé o cociné, ya no está, posponer. "Ya no está" no pide explicación. Posponer mueve el evento.
- Si abre solo una parte, ofrecer un aviso para el resto.
- Si no respondió, un único mensaje a los 7 días por WhatsApp o correo.

**Queda fuera:** cómo se guarda el vino, la fecha límite, el sommelier, el aviso de límite y el cobro.

**Lo deciden ustedes:** cómo entra el evento al calendario, con integración directa con cada proveedor o con un archivo .ics o enlace "agregar a calendario". Preferimos la opción más barata que cumpla lo de arriba, incluido que posponer mueva el evento.

<!-- Fuentes: product/specs/2026-12-16-1200-recordatorio-por-lote.md; product/exposure-plans/2026-12-16-1513-recordatorio-por-lote.md (Nivel 1); app móvil nueva y calendario a criterio de Ingeniería: decisión del PM, 2026-12-21, tras product/insights/2026-12-21-1148-stakeholder-review-update-ingenieria.md -->

---

## Qué medimos en la primera entrega
- Eventos ya definidos: lote anotado, aviso agendado, aviso sonado, aviso respondido (con la opción y su origen), mensaje de 7 días enviado y bajas de ese mensaje.
- **Aviso sonado** quiere decir que llegó la fecha agendada. Lo registra la app, no el calendario.
- Tres preguntas cortas en la aplicación: si ya pensaba abrirla ese día, qué tan fácil fue agendar (1–7) y su satisfacción con el aviso (1–5).
- **Sigue si**, con al menos 12 avisos sonados: el 50% o más termina en una acción dentro de 30 días; el 25% o más sin contar las fechas ya planeadas; y menos de 1 de cada 10 pide dejar de recibir el mensaje.
- Dura 6 semanas; se lee 30 días después.

<!-- Fuentes: product/metrics/2026-12-18-1233-recordatorio-por-lote.md -->

---

## Qué pedimos
- **Estimación de esfuerzo y fecha de inicio de la primera entrega** — antes del 8 de enero
- Si necesitan unos días de exploración técnica antes de estimar (por ejemplo, para los calendarios), nos dicen antes del 8 de enero cuántos días y cuándo tendremos la estimación.
- Cada semana de demora atrasa el primer resultado real, que ya toma 6 semanas más 30 días.
