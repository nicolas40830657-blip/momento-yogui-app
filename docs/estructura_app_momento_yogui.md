# App Momento Yogui: estructura de pantallas y modelo de datos

> Paso 1 de "Cómo trabajamos", todavía sin código. Acompaña a `prompt_app_momento_yogui.md` y `sistema_diseno_app_momento_yogui.md`.

---

## A. PRACTICANTE

### Entrada (primera vez)

1. **Bienvenida:** foto vertical de Pame en la playa, el monograma "my." y la frase "Tu momento empieza acá". Botones: Crear cuenta / Ya tengo cuenta.
2. **Registro y login:** con mail o con Google.
3. **Conocerte** (3 pantallas cortas, con opción de saltear):
   - Tu nivel.
   - Qué buscás: calma, espalda, energía, dormir mejor, aprender.
   - Algo a tener en cuenta: embarazo, lesión, ninguna.
4. **Tu recordatorio:** a qué hora querés tu momento y qué días.
5. **Aviso de cuidado**, que se acepta una sola vez.

### Navegación principal: 4 pestañas + Practicar en el centro

Hoy · Aprender · (Practicar) · Agenda · Círculo

**1. Inicio, "Tu momento"**
- Saludo según la hora y avatar (abre el Perfil).
- La pregunta "¿Cuánto tiempo tenés hoy?" (5 · 10 · 20 · 45+) y "¿Cómo te sentís?". Con eso sugiere una práctica.
- Continuar lo que dejaste.
- Tu semana: puntitos de los días que practicaste.
- Próximo evento destacado (por ejemplo, la próxima luna llena en la playa).
- Colecciones elegidas por Pame ("Para dormir mejor", "Espalda sana").
- Novedades del Círculo.

> Todos los bloques del inicio se arman desde el panel de admin, sin tocar código.

**2. Practicar**
- Mosaicos: **Yoga · Meditar · Respirar (pranayama) · Mantras · Sonido** (baños de sonido con cuencos, tambor y handpan).
- Cada categoría tiene una lista con filtros (duración, nivel, foco) y luego el **detalle** del contenido: portada, descripción, materiales, avisos y el botón "Empezar".
- Reproductores:
  - **Video**, a pantalla completa.
  - **Audio**, con mini reproductor y reproductor completo con el círculo que respira.
  - **Guía de pranayama**, animada.
  - **Contador de mala** para los mantras.
- **Al terminar:** "¿Cómo te sentís ahora?" con 3 caritas lineales y una nota opcional que se guarda en el diario. Si alcanzaste un hito, aparece una animación suave.

**3. Aprender**
- **Biblioteca de asanas:** buscador y filtros por tipo (de pie, sentadas, torsiones, invertidas…). Cada asana tiene su ficha.
- **Programas y seminarios:** por ejemplo el Seminario de columna vertebral. El detalle muestra los módulos con sus lecciones, el progreso, los materiales y el certificado.
- **Lecturas:** textos cortos sobre filosofía, pranayama y los significados de los mantras.

**4. Agenda**
- Eventos **online** y **presenciales**: clases en la playa, lunas llenas, talleres, retiros y encuentros del seminario.
- El detalle de cada evento tiene foto, fecha, lugar con mapa o enlace, cupos y precio, y el botón **Reservar y pagar**.
- **Mis reservas**, con el **QR de entrada** para los eventos presenciales.

**Historias (arriba del Círculo y en Hoy)**
- Fila de círculos chicos (58px), más chicos que los de Instagram. Con anillo celeste si no la viste, gris si ya la viste y anillo arena con la etiqueta "Promo" si es una promoción.
- **Tu historia:** podés subir una foto o escribir un estado, y se borra sola a las 24 horas.
- **Plan gratis:** 1 historia por día.
- **Con suscripción:** historias ilimitadas, y podés guardarlas como **destacadas**, que no vencen.
- **Pame, los profes y la Tienda** suben historias con promociones. Llevan un botón "Ver en la tienda" que abre el producto.
- **Visor a pantalla completa:** barras de progreso, avanza solo cada 5 segundos o tocando a los costados. Podés responder o mandar "gracias".

**Tienda (ícono de bolsita arriba, al lado de la campanita)**
- Está siempre a mano, con el contador del carrito. También aparece en Hoy, en el bloque "De la tienda", y en las historias de promo.
- **Categorías:** Programas, Clases (packs de clases presenciales), Objetos (mat, almohadón, cuenco) y Regalos (gift card, suscripción de regalo).
- **Compra:** ficha del producto en una hoja inferior, carrito con cantidades, retiro en clase o envío, y pago con Mercado Pago.

**4. Círculo (comunidad)**
- Publicaciones de Pame: avisos y reflexiones.
- Publicaciones de practicantes ("Mi momento de hoy"), con foto o texto, reacciones amables y comentarios.
- Reportar contenido.

### Perfil (desde el avatar)

- **Mi práctica:** minutos, momentos, racha suave, hitos y **diario**.
- Favoritos y descargas sin conexión.
- Mis programas y mis reservas.
- **Suscripción y pagos:** plan actual, cambiar o cancelar, historial.
- **Ajustes:**
  - Datos personales.
  - Condiciones a tener en cuenta (privado).
  - Recordatorio.
  - Modo claro o noche.
  - Sonidos.
  - Permiso para recibir mails.
- Ayuda y contacto con Pame por WhatsApp.

### Pantallas que aparecen en cualquier lado

- **Notificaciones:** ícono con contador que abre una burbuja chica.
- **Suscribite:** si tocás un contenido pago, muestra qué incluye cada plan, el precio y el pago con Mercado Pago.
- **Botón "Ver como practicante"**, visible solo para el equipo.

---

## B. PROFESOR/A

Al principio es principalmente Pame. Queda preparado para sumar profesores invitados.

- **Mi contenido:** lista con estados (borrador, en revisión, publicado) y formulario para crear o editar audio, video, asana, mantra o pranayama.
- **Mis eventos:** crear, ver inscriptos y escanear el QR de asistencia.
- **Mis alumnos y mensajes.**
- **Mis métricas:** reproducciones, valoraciones, ventas y comisión.

---

## C. PANEL DE ADMINISTRACIÓN (Pame y su equipo)

Funciona en el celular y también en la compu, en pantalla ancha.

1. **Resumen:** practicantes activos, momentos de la semana, ingresos del mes, próximos eventos y alertas (cupos llenos, pagos fallidos, reportes).
2. **Inicio de la app:** ordenar los bloques, elegir el contenido destacado y programar banners por fecha.
3. **Contenido:** toda la biblioteca, colecciones y aprobación de lo que suben los profesores.
4. **Programas:** crear módulos y lecciones, abrir y cerrar inscripciones, emitir certificados.
5. **Agenda:** eventos, cupos, precios, lista de espera y asistencia.
6. **Personas:** practicantes, actividad, suscripción y notas internas.
7. **Facturación:** cobros, suscripciones, compras, reembolsos, cupones y pagos a profesores.
8. **Círculo:** moderación y reportes.
9. **Comunicación:** avisos, notificaciones y newsletters, siempre como borrador para aprobar.
10. **Equipo y permisos:** qué módulos ve cada persona.
11. **Ajustes:** planes y precios, textos de la app y datos de contacto.


### Panel de Pame (implementado en el prototipo v5)

Se entra desde **Ver como → Administración**, y el botón fijo **"Ver app"** vuelve a la vista de practicante. Tiene su propia barra inferior: **Resumen · Contenido · (+ Crear) · Ventas · Gestión**.

- **Resumen:** practicantes activos, momentos de la semana, ingresos del mes, suscripciones activas, gráfico de ingresos por semana, una lista de "Para atender" (cupos, revisiones, pagos fallidos, solicitudes de profes, reportes), atajos y lo más practicado.
- **Contenido:** publicado (editar título, tipo, duración, acceso y archivo), **en revisión** (lo que suben los profes: aprobar o pedir cambios), borradores y **Pantalla Hoy** (ordenar y mostrar u ocultar los bloques del inicio).
- **+ Crear:** historia o promo (publicar como Pame o como Tienda, vinculada a un producto), práctica o audio, evento, producto, aviso y lección del seminario.
- **Ventas:** total del mes, de dónde viene cada ingreso, pagos a profes, movimientos y cupones.
- **Gestión:**
  - Agenda, con inscriptos, escaneo de QR y suma de cupos.
  - Personas, con ficha, notas internas y salud privada.
  - **Profes partners.**
  - **Equipo y permisos**, por módulo.
  - Círculo y moderación.
  - Tienda: precios, promos, stock y visibilidad.
  - Comunicación: borradores que se aprueban antes de enviar.
  - Ajustes: planes, cuota y porcentaje de partners, límite de historias, textos.

### Transmisiones en vivo (prototipo v7)
- **Quien mira:**
  - El vivo aparece para todos: un anillo "En vivo" en las historias, una tarjeta en Hoy y una notificación.
  - Quien tiene suscripción entra y ve el video, el chat, el botón de "gracias" (corazones que flotan) y las herramientas que pone Pame.
  - Quien no tiene suscripción ve una vista previa desenfocada, cuántas personas hay conectadas y el botón "Suscribite para entrar".
- **Pame (Control del vivo):**
  - Título y clave de transmisión para OBS o para una app de celular.
  - Quién puede entrar: suscriptoras, todos o inscriptas al evento.
  - Empezar y terminar, y una vista previa en vivo de lo que ven las personas.
- **Herramientas:** postura en pantalla, guía de respiración, mantra, temporizador, encuesta "¿cómo te sentís?", promo con botón a la tienda, subtítulos, marcos (luna o sol) y stickers que flotan.
- **Cómo funciona:**
  - El video va por un servicio de vivo (Bunny si lo ofrece, o si no Mux o Cloudflare Stream) con acceso firmado.
  - Las herramientas no van "pegadas" al video: Pame las controla y la app de cada persona las dibuja encima, sincronizadas con Supabase Realtime.
  - Al terminar, la grabación se guarda en la biblioteca.
- **Tablas nuevas:**
  - `vivos`: título, estado, acceso, ID en el servicio de video, inicio, fin y grabación.
  - `vivo_estado`: qué herramientas están en pantalla, en tiempo real.
  - `vivo_chat`: los mensajes del chat.
  - `vivo_votos`: las respuestas de la encuesta.

### Modelo de profes partners (a confirmar)
- Cada profe paga una **cuota mensual** (ejemplo: $ 15.000) y se lleva un **porcentaje de lo que vende** (ejemplo: 70 %). Momento Yogui se queda con el resto a cambio de los alumnos, la app y los cobros.
- **Permisos por profe:** subir su contenido, que siempre pasa por la revisión de Pame; crear sus eventos; ver sus ventas y alumnos; mensajes con sus alumnos.
- **Tablas nuevas:** `profes` (especialidad, estado, cuota, porcentaje), `solicitudes_profes` y `liquidaciones` (lo que se le paga a cada profe por período).

---

## D. MODELO DE DATOS (tablas principales)

> **En simple:** una tabla es como una planilla. Cada fila es una cosa (una persona, una meditación, una reserva) y las tablas se conectan entre sí por un número de identificación. Supabase guarda todo esto y aplica **reglas de seguridad por fila**: cada practicante ve solo sus datos, y el equipo ve solo los módulos que tiene habilitados.

### Personas y permisos
| Tabla | Qué guarda |
|---|---|
| `perfiles` | nombre, foto, rol (practicante / profesor / admin), nivel, intereses, hora del recordatorio, tema, acepta mails |
| `condiciones_salud` | condiciones a tener en cuenta. Va **separada y privada**: solo la ve la persona y quien tenga permiso explícito |
| `permisos_equipo` | persona y módulo (contenido, agenda, facturación…) y si puede ver o editar |

### Contenido
| Tabla | Qué guarda |
|---|---|
| `contenidos` | todo lo reproducible: tipo (yoga, meditación, pranayama, mantra, sonido, lectura), título, descripción, duración, nivel, focos, portada, archivo de audio o ID de video, acceso (gratis / suscripción / compra), estado, autor, fecha de publicación, y un campo de detalles propios de cada tipo (ritmo del pranayama, texto en sánscrito del mantra, etc.) |
| `asanas` | nombre en español y en sánscrito, tipo, pasos, beneficios, contraindicaciones, variantes, ayudas, foto y video |
| `colecciones` + `coleccion_items` | agrupaciones armadas por Pame y su orden |
| `bloques_inicio` | qué se muestra en el inicio, en qué orden y entre qué fechas |

### Programas
| Tabla | Qué guarda |
|---|---|
| `programas` | por ejemplo el Seminario de columna: descripción, precio, fechas, si está abierto |
| `modulos` y `lecciones` | la estructura del programa. Cada lección enlaza a un contenido o a un material |
| `inscripciones` | quién hace qué programa, su progreso y su certificado |
| `progreso_lecciones` | qué lección terminó cada persona |

### Agenda
| Tabla | Qué guarda |
|---|---|
| `eventos` | tipo (online / presencial), título, fecha, lugar y coordenadas o enlace, cupos, precio, foto, si se graba |
| `reservas` | persona, evento, estado (confirmada / en espera / cancelada), código QR, asistencia, pago |

### Práctica y progreso
| Tabla | Qué guarda |
|---|---|
| `sesiones` | cada vez que alguien practica: contenido, minutos, si terminó, cómo se sentía antes y después, y una nota del diario. Con esto se calculan la racha, los minutos y los hitos |
| `hitos` + `hitos_logrados` | lista de hitos posibles y cuáles tiene cada persona |
| `favoritos` | qué guardó cada persona |

### Dinero
| Tabla | Qué guarda |
|---|---|
| `planes` | mensual o anual, precio y su ID en Mercado Pago |
| `suscripciones` | persona, plan, estado (activa / vencida / cancelada), fecha de vencimiento |
| `compras` | programas y eventos comprados: monto, estado, ID de pago y reembolso si hubo |
| `cupones` | código, descuento, vigencia y usos |
| `pagos_profesores` | lo que se le debe y se le pagó a cada profesor/a |

### Historias y tienda
| Tabla | Qué guarda |
|---|---|
| `historias` | autor, foto o texto, si es promo, producto vinculado, fecha de creación, vencimiento (24 h) y si es destacada |
| `historias_vistas` | quién vio cada historia, para mostrar el anillo gris |
| `productos` | categoría, nombre, descripción, fotos, precio, precio promo, stock, si requiere envío |
| `pedidos` + `pedido_items` | carrito confirmado: productos, cantidades, total, entrega (retiro o envío), dirección, estado y pago |

> Una tarea automática borra las historias vencidas cada hora, salvo las destacadas. El límite de 1 por día del plan gratis lo controla la base, no solo la pantalla.

### Comunidad y comunicación
| Tabla | Qué guarda |
|---|---|
| `publicaciones`, `comentarios`, `reacciones` | el Círculo |
| `reportes` | contenido reportado y cómo se resolvió |
| `notificaciones` | qué se le avisó a cada persona y si lo leyó |
| `comunicaciones` | avisos y newsletters, con estado (borrador / aprobado / enviado) |
| `ajustes_app` | textos editables, contacto y redes |

### Archivos (fuera de las tablas)
- **Fotos y audios:** van en Supabase Storage, en carpetas públicas (portadas) y privadas (audios pagos, que se sirven con enlaces temporales).
- **Videos:** van en Bunny Stream o Mux. En la tabla se guarda solo el ID del video.
- **Descargas sin conexión:** quedan en el celular de cada persona, no en la base.

---

## E. ORDEN DEL PROTOTIPO

1. **Etapa 1, practicante:** entrada, Inicio, Practicar con reproductores, Aprender, Agenda, Círculo y Perfil, con datos de ejemplo y las fotos de Pame.
2. **Etapa 2, profesor/a:** su panel.
3. **Etapa 3, admin:** el panel completo.

Todo en un solo archivo HTML, con el botón "Ver como" para cambiar de rol.
