---
tipo: stakeholder-review
fecha: 2026-12-21
documento: product/comms/2026-12-21-update-ingenieria.md
revision-anterior: product/insights/2026-12-21-1148-stakeholder-review-update-ingenieria.md
source: synthetic
---

# Revisión de stakeholder: update para Ingeniería, versión ajustada (21-12-2026)

**Documento revisado:** [product/comms/2026-12-21-update-ingenieria.md](../comms/2026-12-21-update-ingenieria.md), con los ajustes hechos tras la [revisión anterior](2026-12-21-1148-stakeholder-review-update-ingenieria.md): app móvil nueva, calendario a criterio de Ingeniería, enlace a las respuestas en la app, definición de "aviso sonado" y margen para una exploración técnica antes de estimar.

**Stakeholder:** [product/stakeholders/lider-ingenieria.md](../stakeholders/lider-ingenieria.md)
- **Rol:** Líder del equipo de Ingeniería y desarrollo
- **Qué tiene en juego:** el riesgo técnico de las integraciones con calendarios (Google, Outlook, Apple) y mensajería (WhatsApp o correo): permisos, costos, fallas
- **Cuánto sabe del proyecto:** desde lejos; sabe que Mi Cava existe y que se ha investigado, pero no vio las pruebas ni la spec

> Es una reacción simulada que sirve para preparar la reunión. No es evidencia y no se anota en ninguna creencia de `product/overview.md`.

---

### Líder de Ingeniería y desarrollo · el riesgo técnico de integrar calendarios y mensajería

**Primera reacción:** Ahora sí puedo trabajar con esto. Sé que partimos de cero con una app móvil, que el calendario lo decidimos nosotros y que "aviso sonado" lo registra la app. Además me dejan pedir días de exploración antes de estimar. Pero "app móvil nueva, sin cuentas ni backend" es mucho más grande que "un aviso". Ahí está ahora la mayor parte del esfuerzo, no en el calendario.

**Preguntas que haría en la reunión:**
- ¿Es para iOS, Android o ambas? Eso solo puede duplicar el esfuerzo.
- ¿De dónde salen las personas? Una app nueva no tiene usuarios. Para juntar 12 avisos sonados en 6 semanas, alguien tiene que traerlos, y la app tiene que estar publicada en las tiendas antes, con su revisión.
- ¿Hace falta una app nativa para esta prueba? Si el aviso vive en el calendario y la respuesta es un enlace, una web móvil podría bastar, más barata y sin revisión de tiendas.
- Dicen "la opción más barata que cumpla… incluido que posponer mueva el evento". Con un .ics no podemos mover de forma confiable un evento ya importado. Si posponer es obligatorio, quizás estoy obligado a integrarme directo con cada proveedor, y ahí vuelve la verificación de Google. ¿Posponer puede crear un evento nuevo en vez de mover el anterior?
- ¿WhatsApp o correo para el mensaje de los 7 días? Sigue abierto, y WhatsApp tiene su propio costo y proceso de aprobación.

**Lo que me falta para decidir:**
- Las plataformas móviles.
- Cuántas personas se esperan y cómo llegan a la app.
- Si "posponer mueve el evento" es un requisito duro o se puede resolver con un evento nuevo.
- El canal del mensaje de los 7 días.

**Lo que me preocupa o le objetaría:**
- Una app nueva con cuentas, backend, publicación en tiendas, enlaces profundos desde el calendario, calendario y mensajería, todo para validar con 12 avisos una hipótesis que solo tiene evidencia simulada. Es mucho para tirar si sale mal.
- La frase "cada semana de demora atrasa el primer resultado" presiona sobre la fecha, pero las 6 semanas no corren hasta que la app esté en las tiendas y tenga usuarios. Ese tramo no figura en ninguna parte.

**Qué hago con el pedido:** `approve` · Antes del 8 de enero puedo decir cuántos días de exploración necesitamos y cuándo tendremos la estimación. Pero la estimación en sí va a depender de las plataformas, de cómo llegan los usuarios y de si posponer puede crear un evento nuevo.

---

## Fuera de personaje: lo que más cambiaría su reacción

1. **Plataformas y si una app nativa es necesaria para la prueba.** Indicar iOS, Android o ambas, o abrir la puerta a una web móvil. Este punto concentra hoy la mayor parte del esfuerzo.
2. **De dónde salen las personas y el tramo hasta tener usuarios.** Cuántas se esperan y cómo llegan a la app, para que nadie lea el plazo de "6 semanas más 30 días" como si empezara el día en que arranca el desarrollo.
3. **Aflojar o confirmar "posponer mueve el evento" y elegir el canal.** Si posponer puede crear un evento nuevo, el .ics vuelve a ser viable. Elegir el correo como único canal al inicio también recorta el riesgo.

## Qué cambió respecto de la revisión anterior

Pasó de `ask-for-more` a `approve`. Las preguntas sobre la plataforma, el flujo de respuesta y la medición quedaron respondidas. Ahora sus dudas se movieron al tamaño de una app nueva y a cómo se consiguen usuarios.
