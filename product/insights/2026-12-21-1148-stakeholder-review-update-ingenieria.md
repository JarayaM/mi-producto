---
tipo: stakeholder-review
fecha: 2026-12-21
documento: product/comms/2026-12-21-update-ingenieria.md
source: synthetic
---

# Revisión de stakeholder: update para Ingeniería (21-12-2026)

**Documento revisado:** [product/comms/2026-12-21-update-ingenieria.md](../comms/2026-12-21-update-ingenieria.md)

**Stakeholder:**
- **Rol:** Líder del equipo de Ingeniería y desarrollo
- **Qué tiene en juego:** el riesgo técnico de las integraciones con calendarios (Google, Outlook, Apple) y mensajería (WhatsApp o correo): permisos, costos, fallas
- **Cuánto sabe del proyecto:** desde lejos; sabe que Mi Cava existe y que se ha investigado, pero no vio las pruebas ni la spec

> Es una reacción simulada que sirve para preparar la reunión. No es evidencia y no se anota en ninguna creencia de `product/overview.md`.

---

### Líder de Ingeniería y desarrollo · el riesgo técnico de integrar calendarios y mensajería

**Primera reacción:** Me gusta que el alcance esté acotado y que digan claramente qué queda fuera. Pero lo que me piden estimar depende de tres sistemas externos que no controlamos: los calendarios de Google, Outlook y Apple, WhatsApp y el correo. El update los nombra como si fuera una sola línea de trabajo. Con esto todavía no puedo dar una cifra honesta.

**Preguntas que haría en la reunión:**
- ¿Sobre qué construimos? ¿App móvil, web, algo que ya existe con usuarios y login? El update habla de "la aplicación", pero no sé si existe.
- ¿Escribimos directo en el calendario de la persona (OAuth y API de cada proveedor) o le mandamos un archivo .ics? Apple no tiene una API de servidor comparable, y "posponer mueve el evento" exige poder editar el evento después.
- ¿Dónde responde la persona las cinco opciones? Un evento de calendario no tiene botones. ¿Hay un link a la app en el evento?
- ¿Cómo sabemos que un aviso "sonó"? Un calendario externo no nos avisa cuándo dispara un evento. Esa métrica, y con ella el umbral de "al menos 12 avisos sonados", quizás no se pueda medir tal como está escrita.
- ¿WhatsApp o correo para el mensaje de los 7 días? WhatsApp Business pide plantillas aprobadas, opt-in y cuesta por mensaje. El correo es mucho más simple. ¿Hace falta WhatsApp en la primera entrega?
- ¿Cuántas personas van a usar esto en esas 6 semanas? Si son decenas, no necesito la misma robustez que con miles.

**Lo que me falta para decidir:**
- La plataforma y lo que ya existe, como cuentas, backend o app.
- Si la integración con calendarios es nativa en los tres proveedores o si alcanza con algo más liviano para esta primera prueba.
- El flujo de respuesta de punta a punta: dónde llega el aviso, dónde se toca, qué pasa después.
- Si hay algún requisito de privacidad sobre los datos de calendario y de contacto.

**Lo que me preocupa o le objetaría:**
- Pedir permisos de escritura en Google Calendar obliga a pasar la verificación de la app de Google, que puede tardar semanas. Eso pega directo en la fecha de inicio y en el plazo de 6 semanas.
- Tres proveedores de calendario más dos canales de mensajería son cinco integraciones para validar una hipótesis con 12 avisos. Me parece mucho riesgo para una primera entrega.
- La evidencia de la solución es simulada. Si construimos integraciones caras y la hipótesis no se sostiene con personas reales, eso es trabajo perdido. Prefiero una primera versión barata de tirar.
- La fecha del 8 de enero cae en pleno feriado de fin de año. Una estimación seria requiere unos días de spike técnico.

**Qué hago con el pedido:** `ask-for-more` · Puedo dar una fecha de inicio, pero no una estimación honesta mientras no sepa la plataforma, el nivel de integración con calendarios y el canal del mensaje de 7 días.

---

## Fuera de personaje: lo que más cambiaría su reacción

1. **Decir sobre qué se construye y cómo entra al calendario.** Plataforma, qué existe hoy, y si en la primera entrega alcanza un .ics o un link "agregar a calendario" en vez de integraciones nativas con los tres proveedores. Cuánto se puede estimar depende de esto.
2. **Explicar el flujo de respuesta y cómo se mide.** Dónde toca la persona las cinco opciones, y cómo se registra "aviso sonado" si el evento vive en un calendario externo. Hoy la regla de "sigue si" depende de un evento que quizás no se puede capturar.
3. **Dar margen para recortar.** Aclarar qué es imprescindible para la prueba, por ejemplo correo sí y WhatsApp quizás después, cuántos usuarios se esperan, y si el 8 de enero admite un spike técnico corto antes de la estimación.
