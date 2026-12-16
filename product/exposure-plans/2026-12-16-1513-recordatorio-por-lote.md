---
spec: product/specs/2026-12-16-1200-recordatorio-por-lote.md
mechanism: incremental
---

# Plan de exposición: Aviso por lote con fecha límite

> **Antes de empezar:** ninguna creencia de esta spec tiene una prueba real; todo lo que hay es del ensayo (`synthetic`). Este plan valida en producción lo que el método recomienda probar antes con `/design-solution-tests`. En particular, el Nivel 2 depende de la creencia 18, y conviene probarla antes de construirlo (ver "Validaciones en paralelo").

## Hipótesis (tal como está en la spec)

Creemos que quienes compran y guardan lotes, como Teresa Ibáñez, abrirán la botella o tomarán una decisión explícita sobre ella antes de que se pase. Lo harán si reciben un aviso en la fecha que ellos mismos eligieron, ven un límite sugerido (estimado según su guarda y revisado por un sommelier en los casos dudosos) y reciben, aparte, un aviso cuando queda un mes para ese límite. La razón es que la pérdida viene del olvido y de no saber hasta cuándo aguanta el vino.

## Creencias, en orden

1. **Con su propio aviso, más un único mensaje a los 7 días si no respondió, la persona actúa sobre la botella.** Si esto no se cumple, nada de lo que sigue tiene sentido.
2. **El límite sugerido acierta lo bastante como para guiar a la persona.** Se lee sobre una conducta que ya funciona, para saber si el límite suma o estorba.
3. **El aviso de límite, 30 días antes, rescata lotes que siguen pendientes.** Si el límite no acierta, un aviso 30 días antes de un límite equivocado no prueba nada.

## Niveles

### Nivel 1: Anoto un lote, me suena mi aviso y me preguntan si no respondí
- **Qué se ve:**
  - Anotar un lote con el vino (productor, nombre y cosecha) y la cantidad.
  - Elegir la fecha propia del aviso.
  - Un evento en el calendario: "Abrir o decidir: {vino} ({n} botellas)".
  - Desde el aviso, cinco opciones: abrí, decidí, regalé o cociné, ya no está, y posponer.
  - Un aviso para el resto del lote cuando se abre solo una parte.
  - Si no respondió, un solo mensaje por WhatsApp o correo a los 7 días: "¿Qué pasó con {vino}?".

  **Todavía no se ven:** la guarda, el límite, el sommelier ni el aviso de límite.
- **Creencia:** cuando suena el aviso con la fecha que eligió la persona, y con un único mensaje a los 7 días si no respondió, la persona abre la botella o toma una decisión explícita sobre ella.
- **Audiencia:** todas las personas de la aplicación que anoten al menos un lote.
- **Duración:** 6 semanas, para que alcancen a sonar los avisos puestos a 2–4 semanas y llegue el mensaje de los 7 días.
- **Validación:** se mide con al menos 12 avisos ya sonados.
  - **Avanza si** se cumplen las tres:
    - El 50% o más de los avisos termina en "abrí", "decidí" o "regalé o cociné" dentro de 30 días, contando lo que resuelve el mensaje de los 7 días.
    - Si se descuentan los avisos en fechas en que la persona ya pensaba abrir la botella, la tasa es del 25% o más.
    - Menos de 1 de cada 10 personas pide dejar de recibir el mensaje de los 7 días *(tope provisional)*.
  - **Se detiene si** cualquiera de las tres no se cumple.
  - Lo que resuelve el mensaje de los 7 días se registra aparte, para leer la creencia 17.

### Nivel 2: Veo hasta cuándo aguanta mi vino
- **Qué se ve:** todo el Nivel 1, más:
  - La pregunta por la guarda: cava climatizada, lugar fresco, o clóset o mueble.
  - El límite "abrir antes de", con su motivo y su origen ("Estimado" o "Revisado por sommelier").
  - "Fecha en revisión" mientras revisa el sommelier, con respuesta en máximo 5 días hábiles.
  - El aviso de "queda después del límite".
  - Un mensaje si el límite cambia después de agendar.
  - Si una botella estaba cansada, el límite del resto del lote se adelanta.

  **Todavía no se ve:** el aviso de límite.
- **Creencia:** el límite sugerido acierta lo bastante como para que la persona confíe en él. Las botellas que se abren antes del límite no están pasadas.
- **Audiencia:** personas que anotaron vinos de mayor nivel o de viñas chicas. *Definición provisional:* vinos de gama gran reserva o superior (incluye íconos), o de productores chilenos chicos, según el criterio que usó T3. Por ahora no se le muestra el límite al resto.
- **Duración:** 4 semanas.
- **Validación:** se mide con al menos 12 aperturas en las que la persona contó cómo estaba la botella.
  - **Avanza si** 1 de cada 4 o menos de las botellas abiertas antes del límite estaba cansada, y la tasa del Nivel 1 se mantiene en el 50% o más en esta audiencia.
  - **Se detiene si** más de 1 de cada 4 estaba cansada, o si la tasa del Nivel 1 cae bajo el 50% en esta audiencia desde que se muestra el límite.

### Nivel 3: Me avisan cuando le queda un mes
- **Qué se ve:** todo lo anterior, más el aviso de límite por WhatsApp o correo 30 días antes: "A {vino} le queda un mes", con las cinco opciones. Se manda mientras queden botellas de ese vino en la cava de la aplicación. Si al anotar el lote faltan menos de 30 días para el límite, se muestra "Conviene abrirla pronto".
- **Creencia:** el aviso de límite lleva a abrir o decidir sobre lotes que siguen pendientes antes de que se pasen.
- **Audiencia:** las personas que ven el límite (la audiencia del Nivel 2) y tienen lotes con un límite que cae dentro de la duración del nivel.
- **Duración:** 8 semanas. Es largo porque solo cuentan los lotes con un límite cercano.
- **Validación:** se mide con al menos 12 avisos de límite.
  - **Avanza si** la mitad o más termina en "abrí", "decidí" o "regalé o cociné" antes del límite.
  - **Se detiene si** termina menos de la mitad.
  - Los "ya no está" se cuentan aparte: indican que la cantidad registrada no calzaba con la real, no que el aviso funcionó.

## Mecanismo de exposición

Elegiste desarrollo incremental: cada nivel se libera apenas está construido. Hay tres puntos donde no calza del todo:
- **Niveles 2 y 3:** se dirigen a un subgrupo (vinos de mayor nivel o de viñas chicas). Con desarrollo incremental, el nivel se libera para toda la población. Para respetar esa audiencia, el límite tendría que mostrarse según el tipo de vino del lote, una regla dentro del propio producto, o habría que usar *feature flags*.
- **Sin grupo de comparación:** el efecto del límite se lee como antes contra después, y se mezcla con la temporada (diciembre y el verano mueven mucho las aperturas, según T2).
- **Niveles 1 y 2 juntos en el Nivel 1:** no se sabe cuánto suma el mensaje de los 7 días frente a lo que habría pasado sin él. Solo se cuenta lo que resolvió.

La decisión final es de ingeniería.

## Validaciones en paralelo

- **Factibilidad del límite (creencia 18), antes del Nivel 2:** repetir T3 con el dato de guarda y con revisión del sommelier, con umbrales del 75% en total y del 60% en vinos chilenos chicos. La audiencia del Nivel 2 es justamente donde T3 falló más: vinos chilenos chicos (58,3%) y vinos de guarda larga, que pocas veces cayeron a ±1 año. Conviene que la prueba se concentre en ese tipo de vinos.
- **Costo y plazo del sommelier (creencia 19):** en esta audiencia, la mayoría de los lotes va a ir a revisión. Conviene medir los minutos por revisión y si se cumple el plazo de 5 días hábiles, y definir un umbral de costo antes del Nivel 2.
- **Precio (creencia 21) y retención (creencia 7):** quedan fuera de los niveles. Con pocos avisos al año, el uso mensual es difícil por diseño. Necesitan una conversación de precio aparte, quizás con pago por lote y no por mes, como sugirió Lucas en el panel.
- **Usabilidad (creencia 20):** una prueba con 5 personas del segmento antes del Nivel 1, para ver si anotar un lote y agendar el aviso toma menos de un minuto. Así se evita que el Nivel 1 falle por razones de uso y no de valor.

## Preguntas abiertas para el equipo

- **¿Qué es exactamente "mayor nivel"?** La definición del Nivel 2 es provisional. Hay que decidir si se mide por gama (gran reserva, ícono), por precio o por la guarda estimada, y quién clasifica cada lote.
- **¿Cuándo se muestra el límite a todos?** Si el Nivel 2 avanza en el subgrupo, falta decidir si se extiende al resto de los vinos o si los vinos de consumo rápido quedan sin límite.
- **¿Cómo se sabe si la fecha "ya estaba planeada"?** La segunda condición del Nivel 1 lo necesita. Una opción es preguntar al agendar: "¿Ya pensabas abrirla ese día?". Esto se define en `/design-metrics`.
- **¿Hay suficientes personas?** Cada nivel pide al menos 12 casos, y la audiencia de los Niveles 2 y 3 es un subgrupo. Puede necesitar más tiempo.
- **¿Cuántos "ya no está" son demasiados?** Si son muchos, la cantidad registrada no calza con la real, y eso mismo hizo abandonar los registros anteriores. Conviene fijar un umbral de alerta.
- **¿Se corren primero las pruebas reales?** T1, T2 y T3 siguen pendientes con personas reales, y este plan se apoya en el ensayo.
