# Momento Yogui · app

App mobile-first para tener **tu momento yogui**: prácticas de yoga, meditaciones guiadas, pranayama, mantras, baños de sonido, biblioteca de asanas, el Seminario de columna vertebral, agenda de encuentros (online y presenciales), comunidad con historias y tienda. Incluye el panel de administración de Pame y, más adelante, el panel de profes partners.

## Qué hay en este repo

| Carpeta | Qué es |
|---|---|
| `prototipo/` | Prototipo navegable en un solo archivo. Abrí `prototipo/index.html` en el navegador. Trae datos de ejemplo: todavía no se conecta a nada. |
| `supabase/migrations/` | La base de datos: tablas, reglas de seguridad, buckets de archivos y datos iniciales. |
| `supabase/functions/media-token/` | Función de servidor que entrega el enlace a un video o audio **solo si la persona tiene acceso**. |
| `docs/` | Guía de marca, sistema de diseño (glassmorfismo, colores, componentes), estructura de pantallas, modelo de datos y prompt del proyecto. |
| `marca/logos/` | Logos originales en PNG sin fondo. |

## Cómo funciona, en simple

- **Supabase** guarda las cuentas, los datos (contenidos, eventos, productos, reservas, historias, ventas) y las **imágenes** (flyers, portadas, productos y fotos de historias). También aplica las reglas: cada persona ve solo lo suyo y el equipo ve solo los módulos que Pame le habilita.
- **Bunny Stream** aloja los **videos y audios** con marca de agua y protección contra descargas. La app nunca guarda el archivo: guarda su ID en Bunny.
- Cuando alguien toca "Empezar", la app le pide el enlace a la función `media-token`, que revisa:
  - Si el contenido es **gratis**, alcanza con tener cuenta.
  - Si es de **suscripción**, la suscripción tiene que estar activa.
  - Si es de **compra**, la persona tiene que haber comprado el programa que lo incluye.

  Si corresponde, devuelve un enlace firmado que **vence en 1 hora**.
- **Mercado Pago** cobra las suscripciones y compras. Las confirmaciones llegan al servidor, nunca se escriben desde el celular.
- Las **historias** se borran a las 24 horas, salvo las destacadas. El límite de 1 por día del plan gratis lo controla la base de datos.

## Cómo se carga el contenido

1. **Video o audio:** Pame (o un profe) lo sube a Bunny Stream. Después, en el panel, crea la práctica, pega el ID del video y elige el acceso: gratis, suscripción o compra.
2. **Flyers, portadas y productos:** se suben directo desde el panel y van al bucket `imagenes` de Supabase.
3. **Eventos:** se crean, editan (fecha, hora, lugar, cupos, precio, flyer), archivan o eliminan desde el panel. Si un evento tiene inscriptos, se les avisa del cambio.
4. **Lo que hacen los profes** entra como "en revisión" y Pame lo aprueba antes de publicarse.

## Poner en marcha la base (cuando esté el proyecto de Supabase)

```bash
supabase link --project-ref TU-PROYECTO
supabase db push                        # crea las tablas y reglas
supabase functions deploy media-token
supabase secrets set BUNNY_LIBRARY_ID=... BUNNY_TOKEN_KEY=...
```

En Bunny Stream, dentro de la biblioteca, hay que activar **Embed view token authentication**, **MediaCage** y la **marca de agua** (en Security).

Copiá `.env.example` como `.env` con los datos públicos del proyecto. Los secretos se cargan solo en Supabase, nunca en el repo.

## Próximos pasos

- [x] Prototipo del practicante
- [x] Historias y tienda
- [x] Panel de administración (Pame)
- [ ] Panel de profes partners
- [ ] Conectar el prototipo a Supabase (login, datos reales, subida de imágenes, tiempo real)
- [ ] Pagos con Mercado Pago (suscripciones y compras)
- [ ] Publicar la app (web app instalable)

> El prototipo usa fotos reales de Pame. Si el repositorio es público, cualquiera puede verlas.
