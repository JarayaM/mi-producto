---
source: real
corpus: product/data/2026-12-18-comentarios-publicos-alternativas.md (C01–C58), product/data/2026-12-18-comentarios-publicos-alternativas-equilibrio.md (C59–C109)
metrics-analysis: none
period: 2014 to 2025 (51 entradas sin fecha o sin año)
---

# Análisis de feedback: alternativas para llevar la cava

Mi Cava todavía no existe. Estos comentarios hablan de las alternativas que se usan hoy (Vivino, VinoCell, InVintory, CellarTracker, planillas). Sirven como evidencia sobre el problema de llevar una cava y sobre lo que falla en las soluciones actuales, no sobre una función nuestra. No hay análisis de métricas.

Etiquetas por entrada: `2026-12-18-1300-feedback-alternativas-cava.tsv`. Conteo: `2026-12-18-1300-feedback-alternativas-cava.sh` (`bash 2026-12-18-1300-feedback-alternativas-cava.sh 2026-12-18-1300-feedback-alternativas-cava.tsv`).

## Corpus

| Fuente | n | % | Sesgo conocido |
| --- | --- | --- | --- |
| Foros (WineBerserkers 58, Winemakingtalk 1, Australian Frequent Flyer 1) | 60 | 55% | Coleccionistas grandes de EE. UU. (250 o más botellas) y quienes más escriben. Mezcla hilos de reclamo (2019–2020) e hilos descriptivos (2015–2024) |
| App Store (US, AU, GB, MX) | 25 | 23% | Los muy contentos y los muy enojados. Sin estrellas por reseña en C98–C109 |
| ComplaintsBoard | 14 | 13% | Sitio de reclamos: sobrerrepresenta a los enojados |
| justuseapp | 10 | 9% | Recopila reseñas de tiendas, con el mismo sesgo |
| **Total** | **109** | | |

- **Fuera de alcance:** 0 entradas.
- **Los foros pasan de la mitad (55%).** Los temas de usuarios que llevan años con su registro van a pesar más que los de quienes recién empiezan. Por eso cada tema se muestra por fuente.
- **No es nuestro segmento:** hay 1 sola entrada en español (C27, México), ninguna sobre vinos chilenos y casi ninguna de aficionados de 10 a 50 botellas.
- **Tendencia:** `n/a`. 51 entradas no tienen fecha o año, y los hilos son de años distintos.
- **Citas no verificadas palabra por palabra:** C37, C46 y C56 vienen del research de octubre, y C56 es una paráfrasis. Las citas de C75–C92 llegaron desde una versión resumida de la página.
- **Quienes abandonaron en silencio no aparecen en ninguna fuente.**
- **Cómo se cuenta:** cada entrada puede tener hasta dos partes, así que los porcentajes suman más de 100%. "A favor" = `praise`; "en contra" = `complaint`, `bug`, `usability` o `request`. Una entrada con las dos cosas cuenta en ambas.

**El patrón más claro es por fuente.** Los problemas para **empezar** (la carga y la base de datos) vienen casi todos de las reseñas: 23 de 27 menciones. Los problemas para **sostener** el registro (el desfase y el mantenimiento) vienen casi todos de los foros: 23 de 26 menciones. Son dos momentos distintos: quien recién empieza choca con la carga, y quien lleva años choca con que el registro deja de calzar.

## Temas

### F1. Cargar las botellas cuesta, sobre todo al principio
- **Entradas:** 17 (15,6%) · **Fuentes:** ComplaintsBoard 6, foros 6, justuseapp 3, App Store 2 · **Segmento:** usuarios nuevos de apps (reseñas) y coleccionistas que evalúan cambiarse (foros)
- **Parte:** carga / alta
- **Tipo:** `complaint` (11), `praise` (6), `bug` (2), `request` (2)
- **Severidad:** alta. Es frecuente, y en varios casos termina en abandono el mismo día. Al mismo tiempo, 6 entradas cuentan cargas rápidas con escáner (130 a 300 botellas en una hora)
- **Tendencia:** `n/a`
- > "After spending 2 hours trying to set up and add the 1st bottle, I am dumping this app to find a better one." (C23)
- > "I was able to input over 300 in about an hour" (C28)

### F2. El registro deja de calzar con la cava real
- **Entradas:** 14 (12,8%) · **Fuentes:** foros 12, ComplaintsBoard 1, App Store 1 · **Segmento:** coleccionistas con registro de años
- **Parte:** registro desfasado
- **Tipo:** `complaint` (12), `bug` (3), `praise` (2)
- **Severidad:** alta. Arreglarlo toma horas, hay decenas de botellas perdidas, y la causa más citada es olvidar dar de baja lo que se tomó. Solo 2 dicen que su registro calza (C39, C49)
- **Tendencia:** `n/a`
- > "…I had about 60 bottles MIA and about 10 that I had "relieved" but were there." (C48)
- > "I spend hours every quarter reconciling something that I have an app that's supposed to do that." (C99)

### F3. La ventana de consumo: algunos la valoran y otros no le creen
- **Entradas:** 15 (13,8%) · **Fuentes:** App Store 6, foros 6, justuseapp 2, ComplaintsBoard 1
- **Parte:** ventana de consumo
- **Tipo:** `complaint` (8), `praise` (6), `bug` (1), `usability` (1), `request` (1)
- **Severidad:** media-alta. Las opiniones están divididas. Unos la usan para saber qué abrir (C98, C104, C105). Otros no confían en ella porque es genérica o demasiado conservadora (C29, C89, C90), y piden que se diga cuándo un vino se va a pasar (C08)
- **Tendencia:** `n/a`
- > "Invaluable in terms of knowing when to open your aged bottles!" (C105)
- > "the drinking window feature isn't something I rely on." / "I've opened several bottles marked as "beyond their drinking life"" (C29)

### F4. Mantener el registro al día: es una carga para unos y un hábito para otros
- **Entradas:** 12 (11,0%) · **Fuentes:** foros 11, App Store 1 · **Segmento:** coleccionistas
- **Parte:** mantener la cava
- **Tipo:** `praise` (7), `complaint` (6)
- **Severidad:** media. Está dividido casi en mitades. A quienes les funciona lo explican por disciplina (C64, C69). A quienes no, lo describen como una tarea diaria que no quieren asumir (C42), o dejaron de hacerla (C57, C86)
- **Tendencia:** `n/a`
- > "…adding in the everyday chore of entering new purchases and bottles consumed isn't something I'm willing to sign up for." (C42)
- > "I enter all my bottles and make sure I mark them as consumed when I drink them." (C64)

### F5. La base de datos no encuentra los vinos locales o de productores chicos
- **Entradas:** 10 (9,2%) · **Fuentes:** ComplaintsBoard 4, App Store 3, justuseapp 3, foros 0 · **Segmento:** usuarios nuevos de apps
- **Parte:** base de datos
- **Tipo:** `complaint` (9), `praise` (2), `usability` (1), `request` (1)
- **Severidad:** alta para quienes compran vino local. Obliga a cargar todo a mano o no deja agregar el vino, y en varios casos termina en abandono. Incluye el único comentario de Latinoamérica (C27) y productores chicos (C35)
- **Tendencia:** `n/a`
- > "no puedes agregar vinos de chihuahua México, nomas no existe para ellos y no puedes agregarlo a mano" (C27)
- > "If you have/buy a lot of local wine, be prepared to do a lot of new wine submissions." (C34)

### F6. Valoración general de la herramienta (casi siempre CellarTracker)
- **Entradas:** 19 (17,4%) · **Fuentes:** foros 12, App Store 5, ComplaintsBoard 1, justuseapp 1
- **Parte:** valoración general
- **Tipo:** `praise` (14), `complaint` (5), `request` (3)
- **Severidad:** baja como problema. Es sobre todo apoyo a CellarTracker entre quienes ya lo usan. En contra: las funciones de cava de Vivino se quedan cortas (C01, C02) y hay quien siente CellarTracker como algo encerrado (C46)
- **Tendencia:** `n/a`
- > "CellarTracker does everything I need it to do." (C76)
- > "Where the app falls short is it's wine tracker/cellar functions." (C02)

### F7. Plataforma: anuncios, pérdida de datos, PC o teléfono, sin conexión
- **Entradas:** 9 (8,3%) · **Fuentes:** ComplaintsBoard 3, App Store 3, justuseapp 2, foros 1
- **Parte:** plataforma
- **Tipo:** `complaint` (6), `bug` (3), `request` (2)
- **Severidad:** media. Problemas puntuales, pero que rompen la confianza (una lista que desaparece, C12)
- **Tendencia:** `n/a`
- > "Go to your cellar to try to look for a wine, and every 3rd or 4th entry is an ad." (C11)

### F8. Compras olvidadas o que todavía no llegan
- **Entradas:** 7 (6,4%) · **Fuentes:** foros 7 · **Segmento:** coleccionistas que compran por adelantado o en volumen
- **Parte:** compras olvidadas o pendientes
- **Tipo:** `praise` (4), `complaint` (3)
- **Severidad:** media. Comprar de nuevo lo que ya se tenía (C50, C51, C83). Quienes lo resuelven usan el registro o una carpeta de correos (C81, C84)
- **Tendencia:** `n/a`
- > "I bought a case of 2011 Boillot Corton Charlie—3 times—because I forgot I'd bought it." (C83)

### F9. Ubicación física de las botellas
- **Entradas:** 7 (6,4%) · **Fuentes:** App Store 3, foros 2, ComplaintsBoard 1, justuseapp 1
- **Parte:** ubicación física
- **Tipo:** `praise` (5), `request` (2)
- **Severidad:** baja. Es más algo que se valora o se pide que un problema
- **Tendencia:** `n/a`
- > "We now use the app to select a wine and find its location before heading to the cellar" (C26)

### F10. Dar de baja y corregir la cantidad
- **Entradas:** 7 (6,4%) · **Fuentes:** App Store 3, justuseapp 3, ComplaintsBoard 1
- **Parte:** baja y cantidad
- **Tipo:** `usability` (3), `complaint` (2), `praise` (2), `request` (1)
- **Severidad:** media. No se puede deshacer, no se puede subir la cantidad, y no hay una forma de sacar una botella sin marcarla como "consumida"
- **Tendencia:** `n/a`
- > "I do wish there was a way to remove a bottle without the "consume" option." (C34)

### F11. Precio y modelo de cobro
- **Entradas:** 6 (5,5%) · **Fuentes:** App Store 4, ComplaintsBoard 2
- **Parte:** precio
- **Tipo:** `complaint` (5), `praise` (2)
- **Severidad:** media. Molesta pagar cuando la app no sirve (C22, C27) y que casi todo esté detrás de una suscripción mensual (C30). Se valora el pago único (C13)
- **Tendencia:** `n/a`
- > "I just wish majority of the app wasn't restricted behind a monthly paywall." (C30)

### F12. Elegir o encontrar qué abrir
- **Entradas:** 5 (4,6%) · **Fuentes:** ComplaintsBoard 2, App Store 2, foros 1
- **Parte:** elegir qué abrir
- **Tipo:** `complaint` (3), `praise` (1), `request` (1)
- **Severidad:** baja por frecuencia
- **Tendencia:** `n/a`
- > "…at home, when looking through my collection to choose something to open, it's very poor." (C01)

### F13. Qué hacer con un vino que ya se pasó
- **Entradas:** 4 (3,7%) · **Fuentes:** foros 4
- **Parte:** qué hacer con un vino pasado
- **Tipo:** `praise` (2), `complaint` (2)
- **Severidad:** baja. Lo cocinan, lo botan o lo prueban antes de decidir
- **Tendencia:** `n/a`
- > "Cook with the open bottle or dump it, depending on how bad it is…" (C87)

### F14. Sin registro
- **Entradas:** 3 (2,8%) · **Fuentes:** foros 3
- **Parte:** sin registro
- **Tipo:** `praise` (2), `complaint` (1)
- **Severidad:** baja. Hay quien defiende no llevar registro, y quien ya no sabe qué tiene
- **Tendencia:** `n/a`
- > "I don't want to use any more software than I absolutely need" (C38)

### F15. Compartir la cava
- **Entradas:** 2 (1,8%) · **Fuentes:** App Store 1, justuseapp 1 (Vivino)
- **Parte:** compartir
- **Tipo:** `request` (2), `complaint` (1)
- **Severidad:** baja
- **Tendencia:** `n/a`
- > "The application doesn't allow you to share access to your cellar" (C08)

## Contraste con hipótesis de métricas
No aplica: no hay análisis de métricas.

## Contraste con las creencias del overview
No se anotó ninguna creencia: quienes comentan no son el segmento, los comentarios hablan de otros productos y no del aviso por lote, y en los temas que tocan creencias las opiniones están divididas. Relación de referencia:
- **F3 (ventana de consumo)** toca las creencias 11 y 18: una ventana genérica genera desconfianza, pero nadie habla de una fecha ajustada según la guarda o revisada por un experto.
- **F2 y F4 (desfase y mantenimiento)** tocan la creencia 1, ya `weakened` por las entrevistas, y van en la misma línea.
- **F5 (base de datos)** toca la creencia 11, en la parte de vinos chilenos de productores chicos.

## Señales débiles
- **Otra persona se toma las botellas:** C55 ("all four bottles have been consumed") es la única que sugiere que alguien más las sacó, y no lo dice explícitamente. Es la causa que las entrevistas propias sí mostraron (Marcela, Verónica, Daniel).
- **La ventana es demasiado conservadora, no demasiado larga:** C29 abrió botellas marcadas como pasadas y estaban bien. Es una sola mención, pero va en sentido contrario al miedo a que el vino se pase.
- **Ajustar la ventana uno mismo:** C92 recomienda corregirla cuando se conoce el vino.
- **Inventarios por trimestre:** C67 y C99 hacen revisiones periódicas de la cava completa, la idea de A4, pero como una carga y no como un servicio.
- **Ver una heladera para elegir:** C103 pide una vista del refrigerador para escoger botella.
- **Sin conexión:** C107 quiere ver su cava sin internet.
