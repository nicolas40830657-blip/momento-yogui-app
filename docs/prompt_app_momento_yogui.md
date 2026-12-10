# Prompt: app Momento Yogui

Quiero diseñar y prototipar una app mobile-first llamada **Momento Yogui** (ícono y monograma: **"my."**). Es un espacio para que cada persona tenga **su momento yogui**: un rato propio en el día, en la semana o cuando quiera, con todo lo necesario para practicar yoga, meditar, respirar y aprender. Incluye prácticas de yoga, meditaciones guiadas, una biblioteca de asanas, pranayama, mantras y programas de formación, como el **Seminario de columna vertebral**. Más adelante va a haber también una página web con la misma identidad.

La pregunta que guía toda la app es: **"¿Cuánto tiempo tenés hoy y cómo te sentís?"** A partir de eso, la app te arma tu momento.

Arrancá con un prototipo navegable en un solo archivo HTML, con datos de ejemplo. Después lo conectamos a una base real en Supabase (login, base de datos, archivos de video y audio, tiempo real). Explicame las decisiones técnicas en términos simples.

---

## ROLES (una sola app, cada uno ve lo suyo)

- **Practicante:** usa la app para practicar, aprender y comprar programas o clases.
- **Profesor/a:** sube y gestiona su contenido (prácticas, meditaciones, clases en vivo, programas) y ve a sus alumnos y sus ventas.
- **Administradora/directora:** gestiona todo y da permisos por módulos a su equipo.
- Cualquier admin o profesor/a puede **"ver como practicante"** con un botón permanente, para revisar cómo queda lo que publicó.

---

## APP DEL PRACTICANTE

- **Inicio ("Tu momento"):** saludo según la hora del día, la pregunta de cuánto tiempo tenés (5, 10, 20, 45 o más minutos) y cómo te sentís (con energía, cansada, ansiosa, con dolor de espalda, para dormir…), y una práctica sugerida según tu respuesta. Debajo: continuar lo que dejaste, tu semana de práctica y novedades de la escuela.
- **Prácticas de yoga:** clases en video, filtrables por duración, nivel, estilo y foco (espalda, caderas, energía, descanso). Cada práctica tiene una ficha con descripción, materiales necesarios y avisos de cuidado.
- **Meditaciones guiadas:** audios con reproductor simple, temporizador, música de fondo opcional y modo "pantalla apagada".
- **Biblioteca de asanas:** fichas por postura con nombre en sánscrito y en español, cómo entrar y salir paso a paso, beneficios, contraindicaciones, variantes y ayudas (bloque, cinta, pared), más una foto o un video corto. Búsqueda y favoritos.
- **Pranayama:** ejercicios de respiración con una guía animada (un círculo que se expande y se contrae), elección de ritmo y duración, y una explicación de cada técnica.
- **Sonido:** baños de sonido y viajes sonoros con cuencos, tambor chamánico y handpan.
- **Mantras:** audio, texto en sánscrito, transliteración, significado y modo de repetición con contador (japa / mala de 108).
- **Programas y seminarios:** por ejemplo el Seminario de columna vertebral, organizado en módulos y lecciones (video, texto, material descargable), con progreso guardado, certificado al terminar y fechas de los encuentros en vivo si los hay.
- **Clases en vivo y presenciales:** agenda, cupos, reserva y pago, recordatorio y enlace a la clase, más "mis reservas".
- **Mi práctica (progreso amable):** cantidad de momentos, minutos practicados, una racha suave que no castiga si un día no practicaste, hitos ("tu primera semana", "10 meditaciones"…) y un diario breve de cómo te sentiste antes y después de practicar. **Sin rankings competitivos.**
- **Descargas:** guardar prácticas y meditaciones para usarlas sin conexión.
- **Notificaciones:** un solo ícono con contador que abre una burbuja chica (recordatorio de tu momento, contenido nuevo, clase por empezar, hito alcanzado).
- **Perfil:** datos, nivel, intereses, condiciones a tener en cuenta (por ejemplo embarazo o lesiones), horario preferido para tu recordatorio, suscripción y compras, y permiso para recibir mails.

---

## PANEL DEL PROFESOR/A

- **Mi contenido:** crear y editar prácticas, meditaciones, fichas de asanas, ejercicios de pranayama, mantras y programas (con módulos y lecciones). Subir video, audio y fotos. Estados: borrador, en revisión, publicado.
- **Clases en vivo y presenciales:** crear fechas, cupos, precio y enlace; ver inscriptos; marcar asistencia (con QR en las presenciales).
- **Alumnos:** quién hace sus programas, en qué punto va cada uno y sus mensajes.
- **Métricas y ventas:** reproducciones, finalizaciones, valoraciones, inscripciones, ingresos y comisión.
- **Mensajes** con alumnos y avisos de la administración.

---

## PANEL DE ADMINISTRACIÓN

- **Contenido:** aprobar lo que suben los profesores, destacar contenido en el inicio, armar colecciones ("Semana de espalda sana", "Para dormir mejor") y programarlas por temporada.
- **Programas y seminarios:** crear, poner precio, abrir y cerrar inscripciones, emitir certificados.
- **Profesores:** alta, acuerdo y comisión, y estado (activo o pausado).
- **Practicantes:** lista, actividad, suscripciones, moderación y reportes.
- **Finanzas:** suscripciones, ventas de programas y clases, pagos a profesores y reembolsos.
- **Métricas:** practicantes activos, momentos por semana, contenido más usado, conversión de gratis a suscripción y tasa de finalización de programas.
- **Equipo y permisos:** la admin habilita módulos por persona.
- **Comunicación:** avisos, promociones en el inicio y newsletters (siempre como borrador para aprobar).

---

## EVENTOS

- **Online:** clases en vivo, encuentros del seminario y círculos de meditación, con enlace, recordatorio y grabación disponible después si corresponde.
- **Presenciales:** clases, talleres y retiros en el espacio, con dirección, mapa y cupos. El check-in se hace con un QR en el lugar.
- Los eventos presenciales se muestran destacados según la ciudad del practicante.

---

## COMUNIDAD

- Novedades y avisos de la escuela.
- Un espacio para compartir cómo te fue con tu práctica (foto o texto), con reacciones amables.
- Comentarios en las prácticas y en los programas.
- Moderación desde el panel de administración.

[A definir: qué tan abierta es la comunidad en la primera versión.]

---

## GESTIÓN SIN TOCAR CÓDIGO (clave)

Casi todo se maneja a mano desde el panel de administración, sin tocar el código:

- Textos del inicio, banners, colecciones y orden del contenido destacado.
- Alta y edición de audios, videos, fichas de asanas, pranayama, mantras y programas.
- Eventos online y presenciales, con fechas, cupos y precios.
- Precios, planes de suscripción y cupones.
- Personas: practicantes, profesores, equipo y sus permisos.
- Facturación y movimientos: cobros, suscripciones activas, pagos y reembolsos.
- Comunidad y moderación.

La administra principalmente **Pame**, que puede sumar a su equipo con permisos por módulo.

---

## MODELO DE ACCESO

- **Gratis:** algunas prácticas, meditaciones y fichas de asanas.
- **Suscripción mensual o anual:** acceso a toda la biblioteca.
- **Compras sueltas:** programas y seminarios (como el de columna) y clases en vivo o presenciales.

[A definir: precios, qué contenido queda gratis y si la suscripción incluye los programas.]

---

## CUIDADO Y SALUD

- Aviso de cuidado antes de la primera práctica y en los programas sensibles, como el de columna: "Escuchá tu cuerpo. Si tenés una lesión o una condición médica, consultá con tu médico antes de practicar."
- Las contraindicaciones de cada asana y práctica se ven siempre.
- Si en el perfil se marcó una condición (embarazo, lesión de espalda, etc.), la app lo tiene en cuenta en las sugerencias y muestra avisos.

---

## AUTOMATIZACIONES (sin IA)

Recordatorio diario o semanal de tu momento, en el horario que elijas. Racha suave e hitos. Confirmación de compras e inscripciones. Recordatorio de clases en vivo. Aviso de contenido nuevo de tu profesor/a o de tu programa. Aviso de cupo lleno o lista de espera. Certificado automático al terminar un programa.

---

## IA (más adelante)

- **Asistente de gestión:** un parte semanal con métricas y alertas, que deja mensajes en una bandeja dentro de la app.
- **Borradores de mensajes personalizados** para practicantes y profesores.
- **Ideas de contenido** (temas de prácticas, colecciones, posteos).
- **Posible a futuro:** sugerencia personalizada de tu momento según tu historial.

**Regla:** lo que sale hacia afuera arranca como borrador. Cada agente ve solo los datos que necesita, y nunca los datos de salud sin necesidad.

---

## ESTILO (identidad Momento Yogui)

Seguí la guía de marca `MARCA_momento_yogui.md` y el sistema de diseño `sistema_diseno_app_momento_yogui.md` (que tiene las variables, los componentes y el movimiento en detalle). Usá los logos originales sin redibujarlos. La app tiene mucha imagen: fotos reales de la práctica, de Pame y del espacio.

- **Sensación:** muy clara, luminosa, calma, cálida y delicada. Nada deportivo ni de gimnasio. Mucho aire, pocas cosas por pantalla y tarjetas grandes con esquinas suaves.
- **Colores:**
  - Celeste cielo `#77B9EC` (principal)
  - Crema `#F8EDDD` (fondos)
  - Marrón cálido `#5C321E` (textos)
  - Blanco cálido `#FCF8F0`
- **Tipografía:** títulos en serif itálica elegante (Cormorant Garamond Italic) y textos en una sans liviana (DM Sans).
- **Logo:** "my." como ícono de la app y en la pantalla de bienvenida, y "momento yogui" en los encabezados.
- **Movimiento y sonido:** animaciones lentas, como una respiración; transiciones suaves; sonidos sutiles (campana o cuenco) al empezar y al terminar una práctica, con la opción de silenciarlos.
- **Modos:** claro (crema y blanco) y noche cálido (marrón muy oscuro, no negro puro), pensado para meditar antes de dormir.
- **Tono:** cercano, sereno, en español rioplatense (de vos). Se habla de "tu momento", "tu práctica" e "hitos", nunca de "entrenar" ni de "quemar". Frases cortas y amables.
- **Fotos:** personas reales, luz natural, ropa clara, momentos auténticos.

---

## TECNOLOGÍA (a confirmar, explicada simple)

- **Hosting dinámico:** la app se publica como web app instalable en el celular (PWA), por ejemplo en Vercel. Más adelante puede pasar a las tiendas de apps.
- **Supabase:** registro y login, base de datos (contenido, personas, reservas, pagos) y permisos por rol.
- **Audio:** se guarda en Supabase Storage.
- **Video:** va en un servicio de streaming de video (Bunny Stream o Mux), que adapta la calidad a la conexión y protege el contenido pago. Guardarlo como archivo común sale caro y se corta.
- **Pagos:** Mercado Pago, para suscripciones y compras en pesos.

---

## CÓMO TRABAJAMOS

1. Primero proponeme la estructura de pantallas por rol y el modelo de datos (tablas principales), todavía sin código.
2. Después armá el prototipo por etapas: practicante, profesor/a y admin.
3. Mostrame cada versión, la pruebo y te pido cambios. El contenido lo vamos a ir ajustando y sumando sobre la marcha.

[Espacio para sumar: lista de prácticas, meditaciones y módulos reales del Seminario de columna.]
