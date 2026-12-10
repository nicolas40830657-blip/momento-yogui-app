# Sistema de diseño: app Momento Yogui

> Va junto con `prompt_app_momento_yogui.md` y `MARCA_momento_yogui.md`. Este documento es para la **app**. La página web va a ser un proyecto aparte, con su propia versión de este sistema.

## Estilo

**Muy clara, luminosa, serena y delicada.** Fondos crema casi blancos, celeste cielo como color de marca y un azul más profundo para las acciones. La referencia de calidad es una web premium tipo Apple: mucho aire, pocas cosas por pantalla, fotos reales y nada de plantillas genéricas. Es una app con **mucha imagen** (fotos de práctica, de la profesora, del espacio) y con mucho contenido de **audio y video**.

Nada oscuro por defecto: los tonos oscuros se usan solo en el reproductor de pantalla completa, sobre fotos y en el modo noche.

Logo original sin redibujar: "my." en la pantalla de bienvenida, como ícono de la app y en la carga; "momento yogui" en encabezados y firmas. Archivos en `logos/` del kit de marca.

---

## Colores (variables CSS en `:root`; todo el diseño las usa)

```css
:root{
  /* Texto y botones principales */
  --ink: #3E2618;            /* marrón cálido muy profundo (derivado del logo) */

  /* Tonos profundos: reproductor, fotos con overlay, modo noche, hero sobre imagen */
  --brand-dark-1: #1F3E5C;   /* azul noche */
  --brand-dark-2: #2F6FA3;   /* azul profundo */

  /* Acciones y links */
  --brand-mid: #2F6FA3;      /* azul: pasa AA con texto blanco */
  --sky: #77B9EC;            /* celeste cielo de la marca: rellenos, ilustraciones, progreso */

  /* Detalles y palabras destacadas en itálica */
  --brand-light: #A9D3F2;    /* celeste suave, SOLO sobre fondos oscuros o fotos */
  --brand-tint: #E6F2FC;     /* celeste muy clarito para fondos de chips y tarjetas */

  /* Fondos */
  --bg: #FBF6EE;             /* crema casi blanco: fondo general */
  --cream: #F8EDDD;          /* crema de marca: secciones y tarjetas alternativas */
  --white: #FFFFFF;

  /* Secundarios */
  --muted: #6F7E8C;          /* gris azulado */
  --line: #ECE2D3;           /* borde suave crema */
  --brown: #5C321E;          /* marrón del logo */
  --sand: #EBD9BC;           /* arena: tomado de las fotos de playa; fondos de foto, placeholders, detalles */
  --sea: #4F86A8;            /* mar: para ilustraciones y el reproductor de sonido */

  /* Estados */
  --ok: #4F8A6B;   --ok-bg: #E7F1EA;
  --warn: #B7791F; --warn-bg: #FBF0DA;
  --bad: #C0563B;  --bad-bg: #F8E4DD;
}

/* Modo noche cálido (para meditar antes de dormir): marrón, no negro */
[data-theme="night"]{
  --bg: #1C1511; --white: #271E18; --cream: #2F241D;
  --ink: #F4EADB; --muted: #A99C8D; --line: #3A2E25;
  --brand-mid: #8EC6F0; --brand-tint: #22303B;
}
```

**Reglas de contraste:** sobre fondos claros, las palabras destacadas en itálica van en `--brand-mid`, no en `--brand-light`. El celeste `--sky` es decorativo y nunca lleva texto blanco encima.

---

## Tipografía

- **Display (títulos):** *Cormorant Garamond*. Es la que mejor acompaña la delicadeza del logo. Pesos 300 (Light) en tamaños grandes y 500 a 600 en chicos. Las palabras destacadas van en *Italic*, como el "yogui" del logo.
- **Texto:** *DM Sans*, 400 y 500.
- **Títulos:** letter-spacing de -0.01em a -0.03em (en una serif tan fina, más apretado se empasta) e interlineado de 0.95 a 1.05.
- **Texto de cuerpo:** 15px, interlineado 1.45.
- **Kickers:** 11px, DM Sans 500, mayúscula, letter-spacing .18em, color `--brand-mid`.
- **Tamaños de título**, con clamp() adaptado a pantallas de celular:
  - `--t-xl: clamp(44px, 13vw, 72px)` para la bienvenida y "Tu momento".
  - `--t-lg: clamp(32px, 9vw, 48px)` para los títulos de sección.
  - `--t-md: clamp(22px, 6vw, 28px)` para los títulos de tarjetas.
- **Ejemplo de jerarquía:** el kicker "MEDITACIÓN · 10 MIN" y el título "Volver a *respirar*", con "respirar" en itálica.

---

## Estilo de superficies (v3: glassmorfismo)

- **Casi sin marrón en la interfaz.** El color de texto y de los botones principales pasa a ser azul profundo `#1E3A52`, el monograma de la app va en ese azul y el modo noche es azul noche (`#0F1C28`), no marrón. El marrón queda para piezas de marca impresas y redes.

- **Fondo:** degradé con manchas suaves de celeste, arena y celeste claro sobre el crema, sin bloques de color rígidos.
- **Tarjetas, filas, chips y mosaicos:** vidrio translúcido (blanco al 42 %, `backdrop-filter: saturate(180%) blur(24px)`, borde blanco al 80 %), radio de 26 a 32px y sombras largas y difusas, para que parezcan flotar.
- **Tarjeta destacada:** degradé celeste a azul, con brillos radiales.
- **Encabezados:** sin fondo propio; el título flota sobre el degradé.
- **Fotos de detalle:** tarjeta flotante con 10px de margen y radio de 36px.
- **Hojas inferiores:** también flotantes, separadas 8px de los bordes.

## Formas

- Tarjetas con radio de 24px. Los encabezados llevan 32px solo en las esquinas de abajo.
- Botones pill (999px) de 52 a 54px de alto; los chicos, de 40px.
- Sombras muy suaves y largas: `0 1px 0 rgb(62 38 24 / 4%), 0 18px 40px -30px rgb(62 38 24 / 35%)`.
- Las fotos van siempre redondeadas (24px) y nunca con bordes duros.

---

## Componentes

- **Encabezado (claro, por defecto):** degradado a 160° de `--cream` a `--brand-tint`, con un brillo radial de `--sky` al 35 % arriba a la derecha y rayas diagonales finas al 4 %. Saludo según la hora ("Buen día, Lu") y monograma "my." chico.
- **Hero sobre foto:** foto real con overlay cálido (`#2D231C` al 40 %), título blanco y palabra destacada en `--brand-light` itálica.
- **Botones:**
  - Sólido `--ink`.
  - De marca `--brand-mid`.
  - Blanco.
  - Fantasma (borde `--line`).
  - WhatsApp verde, para consultas con Pame.
  - Peligro, con borde `--bad`.
  - Al tocarlos se hunden un poco (scale .97).
- **Tarjetas:** blancas sobre `--bg`. La tarjeta destacada (por ejemplo "Tu momento de hoy") lleva un degradado de `--sky` a `--brand-mid` con texto blanco.
- **Mosaicos** cuadrados en grilla de 2 columnas, con ícono lineal grande, título y dato. Ejemplos: Meditar · 24 audios; Asanas · 60 posturas; Pranayama; Mantras.
- **Tarjetas largas (filas):** foto o ícono a la izquierda, título, subtítulo (duración y nivel) y flecha o botón de play.
- **Tarjetas de video:** foto 16:9 o 4:5 con un chip de duración, un ícono de play delicado y un candado chico si es pago.
- **Mini reproductor fijo** abajo, sobre la barra de navegación: portada, título, play/pausa y barra de progreso fina. Al tocarlo se abre el **reproductor completo** en una hoja con fondo `--brand-dark-1` a `--brand-dark-2`, un círculo que respira suavemente al ritmo del audio y los controles de temporizador, música de fondo y "pantalla apagada".
- **Guía de pranayama:** un círculo que se expande y se contrae con el texto "inhalá… retené… exhalá…" y la duración configurable.
- **Contador de mantras:** cuentas de mala (108) en un arco que se va completando con cada toque.
- **Tarjeta de evento:** foto, fecha grande en Cormorant, chip "Online" o "Presencial", cupos restantes y botón de reserva.
- **Contenido pago:** chip "Incluido en tu suscripción" o precio, nunca bloques grises agresivos.
- **Chips y etiquetas** pill chicas, en `--brand-tint` con texto `--brand-mid`. Insignias numéricas en `--bad` sobre los íconos.
- **Hojas inferiores** con fondo oscurecido y desenfoque (`backdrop-filter: saturate(180%) blur(20px)`).
- **Barras de progreso** finas (4px), redondeadas, de color `--sky`.
- **Íconos** lineales de trazo 1.75 y puntas redondeadas, nunca emojis en la interfaz principal.
- **Navegación inferior:** píldora flotante de **vidrio claro** (blanco translúcido con blur y borde blanco) y 4 secciones: Hoy · Aprender · Agenda · Círculo. En el centro va **Practicar**, un círculo chico (52px) en degradé celeste a azul, dentro de la barra.
  - Al bajar la pantalla, la barra **se angosta y oculta las etiquetas**, como en Instagram. Al subir, vuelve a su tamaño.
  - El perfil se abre desde el avatar, arriba a la derecha.
- **Elementos gráficos de marca:** trazos finos y fluidos estilo caligráfico como detalle de fondo (en encabezados vacíos o pantallas de logro), al 8 o 12 % de opacidad.

---

## Dirección de fotografía

Sale de las fotos reales de Pame (ceremonia de luna llena en la playa):

- **Escenarios:** mar, arena, escolleras, cielo de atardecer y luz dorada de la última hora.
- **Pame:** expresiva, riéndose, con los brazos abiertos, guiando con las manos. Ropa blanca y tonos verde salvia, trenzas. Es cálida y cercana, no una modelo posando.
- **Comunidad:** círculos de personas en la arena, vistas desde arriba (ideales para eventos y para Círculo).
- **Objetos rituales:** cuencos, tambor chamánico, handpan, mandala en el centro del círculo. Sirven como fotos de detalle para las categorías de sonido y mantras.
- **Tratamiento:** colores naturales, cálidos y apenas desaturados. Recortes generosos con aire.
  - Si la foto lleva texto encima, se usa el overlay cálido.
  - Si no lleva texto, se deja limpia y luminosa.
- **Recortes sugeridos:** 4:5 para tarjetas, 16:9 para videos, y vertical a pantalla completa para el reproductor y la bienvenida.
- **Evitar:** fotos de stock genéricas, gimnasios y fondos negros.

---

## Movimiento y sonido

- Curva `cubic-bezier(.2,.7,.2,1)` y transiciones de 0.35s.
- Entradas suaves al hacer scroll (fade + 12px hacia arriba). Las animaciones de respiración son lentas, de 4 a 6s por ciclo.
- Sonido sutil de cuenco o campana al empezar y al terminar una práctica, y se puede silenciar.
- Nada que distraiga. Se respeta `prefers-reduced-motion` (sin animaciones de entrada; el círculo de respiración se reemplaza por texto y una barra).

---

## Accesibilidad y detalle

- Contraste AA en todo el texto.
- Áreas táctiles de 44px como mínimo.
- Safe-area del iPhone (notch y barra inferior).
- Foco visible, con anillo `--brand-mid`.
- Textos alternativos en todas las fotos.
- `-webkit-font-smoothing: antialiased`.
- Subtítulos o transcripción en los videos y audios, cuando estén disponibles.
- Español rioplatense (vos) y precios en pesos con punto de miles (por ejemplo $ 12.500).
