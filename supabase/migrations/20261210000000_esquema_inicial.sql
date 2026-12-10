-- =====================================================================
-- Momento Yogui · esquema inicial
-- Supabase guarda los datos, los permisos y las imágenes.
-- Los videos y audios protegidos viven en Bunny Stream: acá solo se
-- guarda su ID, y la función media-token decide quién puede verlos.
-- =====================================================================

create extension if not exists pgcrypto;

-- ---------- Personas y permisos ----------
create table perfiles (
  id uuid primary key references auth.users on delete cascade,
  nombre text not null default '',
  avatar_url text,
  rol text not null default 'practicante' check (rol in ('practicante','profe','admin')),
  nivel text,
  intereses text[] default '{}',
  recordatorio_hora time,
  recordatorio_dias smallint[] default '{1,2,3,4,5}',
  tema text default 'claro' check (tema in ('claro','noche')),
  acepta_mails boolean default false,
  creado_en timestamptz default now()
);

-- Va separada y privada: solo la persona (y quien tenga permiso explícito).
create table condiciones_salud (
  user_id uuid primary key references perfiles on delete cascade,
  detalle text,
  actualizado_en timestamptz default now()
);

create table permisos_equipo (
  user_id uuid references perfiles on delete cascade,
  modulo text check (modulo in ('contenido','agenda','ventas','personas','profes','circulo','tienda','comunicacion','ajustes','salud')),
  puede_editar boolean default true,
  primary key (user_id, modulo)
);

create table profes (
  id uuid primary key references perfiles on delete cascade,
  especialidad text,
  presentacion text,
  estado text not null default 'solicitud' check (estado in ('solicitud','activo','pausado','rechazado')),
  cuota_mensual integer default 15000,
  porcentaje integer default 70 check (porcentaje between 0 and 100),
  puede_eventos boolean default true,
  puede_ver_ventas boolean default true,
  puede_mensajes boolean default true,
  creado_en timestamptz default now()
);

-- Ayudantes que usan las reglas de seguridad
create or replace function es_admin() returns boolean language sql stable security definer set search_path = public as $$
  select exists (select 1 from perfiles where id = auth.uid() and rol = 'admin');
$$;
create or replace function tiene_modulo(m text) returns boolean language sql stable security definer set search_path = public as $$
  select es_admin() or exists (select 1 from permisos_equipo where user_id = auth.uid() and modulo = m);
$$;

-- Nadie se cambia el rol a sí mismo: solo la admin
create or replace function proteger_rol() returns trigger language plpgsql security definer set search_path = public as $$
begin
  if new.rol is distinct from old.rol and not es_admin() then
    raise exception 'Solo la administración puede cambiar roles';
  end if;
  return new;
end $$;
create trigger rol_protegido before update on perfiles for each row execute function proteger_rol();

-- Crea el perfil automáticamente al registrarse
create or replace function crear_perfil() returns trigger language plpgsql security definer set search_path = public as $$
begin
  insert into perfiles (id, nombre) values (new.id, coalesce(new.raw_user_meta_data->>'nombre', ''));
  return new;
end $$;
create trigger al_registrarse after insert on auth.users for each row execute function crear_perfil();

-- ---------- Contenido ----------
create table contenidos (
  id uuid primary key default gen_random_uuid(),
  tipo text not null check (tipo in ('yoga','meditacion','pranayama','mantra','sonido','lectura')),
  titulo text not null,
  descripcion text,
  duracion_min integer,
  nivel text,
  focos text[] default '{}',          -- energia, espalda, ansiedad, dormir, cansancio…
  portada_url text,
  bunny_video_id text,                -- video o audio alojado en Bunny Stream (con marca de agua)
  audio_path text,                    -- alternativa: audio en el bucket privado "audios"
  acceso text not null default 'suscripcion' check (acceso in ('gratis','suscripcion','compra')),
  estado text not null default 'borrador' check (estado in ('borrador','revision','publicado','archivado')),
  autor_id uuid references perfiles,
  detalles jsonb default '{}',        -- ritmo de pranayama, texto en sánscrito del mantra, materiales…
  publicado_en timestamptz,
  creado_en timestamptz default now()
);

create table asanas (
  id uuid primary key default gen_random_uuid(),
  nombre_sanscrito text not null,
  nombre_es text not null,
  tipo text,
  pasos text[] default '{}',
  beneficios text,
  contraindicaciones text,
  variantes text,
  ayudas text,
  foto_url text,
  bunny_video_id text,
  publicado boolean default true
);

create table colecciones (
  id uuid primary key default gen_random_uuid(),
  titulo text not null,
  portada_url text,
  orden integer default 0,
  visible boolean default true
);
create table coleccion_items (
  coleccion_id uuid references colecciones on delete cascade,
  contenido_id uuid references contenidos on delete cascade,
  orden integer default 0,
  primary key (coleccion_id, contenido_id)
);

-- Lo que muestra la pantalla Hoy, editable desde el panel
create table bloques_inicio (
  id uuid primary key default gen_random_uuid(),
  tipo text not null,                 -- momento_hoy, semana, seguir, proximo_evento, coleccion, tienda, circulo, banner
  titulo text,
  ref jsonb default '{}',
  orden integer default 0,
  visible boolean default true,
  desde timestamptz,
  hasta timestamptz
);

-- ---------- Programas ----------
create table programas (
  id uuid primary key default gen_random_uuid(),
  titulo text not null,
  descripcion text,
  portada_url text,
  precio integer default 0,
  inscripcion_abierta boolean default true,
  autor_id uuid references perfiles,
  creado_en timestamptz default now()
);
create table modulos (
  id uuid primary key default gen_random_uuid(),
  programa_id uuid references programas on delete cascade,
  titulo text not null,
  orden integer default 0
);
create table lecciones (
  id uuid primary key default gen_random_uuid(),
  modulo_id uuid references modulos on delete cascade,
  titulo text not null,
  contenido_id uuid references contenidos,
  material_url text,
  orden integer default 0
);
create table inscripciones (
  user_id uuid references perfiles on delete cascade,
  programa_id uuid references programas on delete cascade,
  certificado_url text,
  creado_en timestamptz default now(),
  primary key (user_id, programa_id)
);
create table progreso_lecciones (
  user_id uuid references perfiles on delete cascade,
  leccion_id uuid references lecciones on delete cascade,
  terminado_en timestamptz default now(),
  primary key (user_id, leccion_id)
);

-- ---------- Agenda ----------
create table eventos (
  id uuid primary key default gen_random_uuid(),
  tipo text not null check (tipo in ('presencial','online')),
  titulo text not null,
  descripcion text,
  flyer_url text,
  inicio timestamptz not null,
  fin timestamptz,
  lugar text,
  lat double precision,
  lng double precision,
  enlace text,                        -- solo lo ven quienes reservaron
  cupos integer default 20,
  precio integer default 0,
  incluido_en_suscripcion boolean default false,
  estado text not null default 'publicado' check (estado in ('borrador','publicado','archivado','cancelado')),
  creado_por uuid references perfiles,
  creado_en timestamptz default now()
);
create table reservas (
  id uuid primary key default gen_random_uuid(),
  evento_id uuid references eventos on delete cascade,
  user_id uuid references perfiles on delete cascade,
  estado text not null default 'confirmada' check (estado in ('confirmada','espera','cancelada')),
  codigo_qr uuid not null default gen_random_uuid(),
  asistio boolean default false,
  compra_id uuid,
  creado_en timestamptz default now(),
  unique (evento_id, user_id)
);

-- ---------- Práctica y progreso ----------
create table sesiones (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references perfiles on delete cascade,
  contenido_id uuid references contenidos on delete set null,
  minutos integer,
  completada boolean default false,
  animo_antes text,
  animo_despues text,
  nota text,
  creado_en timestamptz default now()
);
create table hitos (id text primary key, titulo text not null, descripcion text, icono text);
create table hitos_logrados (
  user_id uuid references perfiles on delete cascade,
  hito_id text references hitos,
  logrado_en timestamptz default now(),
  primary key (user_id, hito_id)
);
create table favoritos (
  user_id uuid references perfiles on delete cascade,
  contenido_id uuid references contenidos on delete cascade,
  primary key (user_id, contenido_id)
);

-- ---------- Dinero ----------
create table planes (
  id text primary key,                -- mensual, anual
  nombre text not null,
  precio integer not null,
  mp_plan_id text                     -- ID del plan en Mercado Pago
);
create table suscripciones (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references perfiles on delete cascade,
  plan_id text references planes,
  estado text not null check (estado in ('activa','vencida','cancelada','pago_fallido')),
  vence_en timestamptz not null,
  mp_suscripcion_id text,
  creado_en timestamptz default now()
);
-- (se define acá porque necesita la tabla de suscripciones)
create or replace function tiene_suscripcion(u uuid default auth.uid()) returns boolean language sql stable security definer set search_path = public as $$
  select exists (select 1 from suscripciones where user_id = u and estado = 'activa' and vence_en > now());
$$;

create table productos (
  id uuid primary key default gen_random_uuid(),
  categoria text not null check (categoria in ('programas','clases','objetos','regalos')),
  titulo text not null,
  descripcion text,
  fotos text[] default '{}',
  precio integer not null,
  precio_promo integer,
  stock integer,
  requiere_envio boolean default false,
  programa_id uuid references programas,
  visible boolean default true,
  vendedor_id uuid references perfiles  -- profe partner, si corresponde
);
create table compras (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references perfiles on delete set null,
  total integer not null,
  entrega text check (entrega in ('retiro','envio','digital')),
  direccion text,
  estado text not null default 'pendiente' check (estado in ('pendiente','pagada','fallida','reembolsada')),
  mp_pago_id text,
  cupon text,
  creado_en timestamptz default now()
);
create table compra_items (
  compra_id uuid references compras on delete cascade,
  producto_id uuid references productos,
  evento_id uuid references eventos,
  cantidad integer default 1,
  precio_unitario integer not null
);
create table cupones (
  codigo text primary key,
  descuento_pct integer check (descuento_pct between 1 and 100),
  aplica_a text default 'todo',
  vence_en timestamptz,
  usos integer default 0,
  usos_max integer
);
create table liquidaciones (
  id uuid primary key default gen_random_uuid(),
  profe_id uuid references profes on delete cascade,
  periodo text not null,              -- 2026-12
  ventas integer default 0,
  a_pagar integer default 0,
  pagado_en timestamptz
);

-- ---------- Comunidad ----------
create table historias (
  id uuid primary key default gen_random_uuid(),
  autor_id uuid references perfiles on delete cascade,
  como text default 'persona' check (como in ('persona','tienda')),
  imagen_path text,                   -- bucket "historias"
  texto text,
  es_promo boolean default false,
  producto_id uuid references productos,
  destacada boolean default false,
  creado_en timestamptz default now(),
  vence_en timestamptz default now() + interval '24 hours'
);
create table historias_vistas (
  historia_id uuid references historias on delete cascade,
  user_id uuid references perfiles on delete cascade,
  gracias boolean default false,
  primary key (historia_id, user_id)
);
create table publicaciones (
  id uuid primary key default gen_random_uuid(),
  autor_id uuid references perfiles on delete cascade,
  texto text,
  imagen_path text,
  oculta boolean default false,
  creado_en timestamptz default now()
);
create table comentarios (
  id uuid primary key default gen_random_uuid(),
  publicacion_id uuid references publicaciones on delete cascade,
  autor_id uuid references perfiles on delete cascade,
  texto text not null,
  oculto boolean default false,
  creado_en timestamptz default now()
);
create table reacciones (
  publicacion_id uuid references publicaciones on delete cascade,
  user_id uuid references perfiles on delete cascade,
  primary key (publicacion_id, user_id)
);
create table reportes (
  id uuid primary key default gen_random_uuid(),
  quien uuid references perfiles,
  tipo text check (tipo in ('publicacion','comentario','historia')),
  ref_id uuid not null,
  motivo text,
  resuelto boolean default false,
  creado_en timestamptz default now()
);
create table notificaciones (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references perfiles on delete cascade,
  titulo text not null,
  detalle text,
  enlace text,
  leida boolean default false,
  creado_en timestamptz default now()
);
create table comunicaciones (
  id uuid primary key default gen_random_uuid(),
  titulo text not null,
  canal text check (canal in ('notificacion','mail','historia')),
  audiencia text,
  cuerpo text,
  estado text not null default 'borrador' check (estado in ('borrador','aprobado','enviado')),
  creado_por uuid references perfiles,      -- persona o asistente de IA (más adelante)
  aprobado_por uuid references perfiles,
  creado_en timestamptz default now()
);
create table ajustes_app (clave text primary key, valor jsonb);

-- Límite de historias del plan gratis (lo controla la base, no solo la pantalla)
create or replace function limitar_historias() returns trigger language plpgsql security definer set search_path = public as $$
declare limite int := coalesce((select (valor)::int from ajustes_app where clave = 'historias_gratis_por_dia'), 1);
begin
  if new.destacada and not tiene_suscripcion(new.autor_id) and not es_admin() then
    raise exception 'Las historias destacadas son parte de la suscripción';
  end if;
  if not tiene_suscripcion(new.autor_id) and not es_admin() and
     (select count(*) from historias where autor_id = new.autor_id and creado_en > now() - interval '24 hours') >= limite then
    raise exception 'Con el plan gratis podés subir % historia(s) por día', limite;
  end if;
  return new;
end $$;
create trigger control_historias before insert on historias for each row execute function limitar_historias();

-- =====================================================================
-- Reglas de seguridad por fila (RLS)
-- =====================================================================
alter table perfiles enable row level security;
alter table condiciones_salud enable row level security;
alter table permisos_equipo enable row level security;
alter table profes enable row level security;
alter table contenidos enable row level security;
alter table asanas enable row level security;
alter table colecciones enable row level security;
alter table coleccion_items enable row level security;
alter table bloques_inicio enable row level security;
alter table programas enable row level security;
alter table modulos enable row level security;
alter table lecciones enable row level security;
alter table inscripciones enable row level security;
alter table progreso_lecciones enable row level security;
alter table eventos enable row level security;
alter table reservas enable row level security;
alter table sesiones enable row level security;
alter table hitos enable row level security;
alter table hitos_logrados enable row level security;
alter table favoritos enable row level security;
alter table planes enable row level security;
alter table suscripciones enable row level security;
alter table productos enable row level security;
alter table compras enable row level security;
alter table compra_items enable row level security;
alter table cupones enable row level security;
alter table liquidaciones enable row level security;
alter table historias enable row level security;
alter table historias_vistas enable row level security;
alter table publicaciones enable row level security;
alter table comentarios enable row level security;
alter table reacciones enable row level security;
alter table reportes enable row level security;
alter table notificaciones enable row level security;
alter table comunicaciones enable row level security;
alter table ajustes_app enable row level security;

-- Perfiles: cada uno ve y edita el suyo; el equipo con "personas" ve todos
create policy "ver mi perfil o equipo" on perfiles for select using (id = auth.uid() or tiene_modulo('personas'));
create policy "editar mi perfil" on perfiles for update using (id = auth.uid()) with check (id = auth.uid());
create policy "admin edita perfiles" on perfiles for update using (es_admin());
-- Para la comunidad solo se muestran nombre, foto y rol (sin preferencias ni datos personales)
create view perfiles_publicos as select id, nombre, avatar_url, rol from perfiles;
revoke all on perfiles_publicos from anon;
grant select on perfiles_publicos to authenticated;

-- Salud: solo la persona, o quien tenga el módulo "salud" explícito
create policy "mi salud" on condiciones_salud for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "salud con permiso" on condiciones_salud for select using (tiene_modulo('salud'));

create policy "ver mis permisos" on permisos_equipo for select using (user_id = auth.uid() or es_admin());
create policy "admin gestiona permisos" on permisos_equipo for all using (es_admin()) with check (es_admin());

create policy "profes visibles" on profes for select to authenticated using (estado = 'activo' or id = auth.uid() or tiene_modulo('profes'));
create policy "pedir ser profe" on profes for insert with check (id = auth.uid() and estado = 'solicitud');
create policy "gestionar profes" on profes for update using (tiene_modulo('profes'));

-- Contenido: los datos (título, portada) los ve cualquiera con cuenta si está publicado.
-- El archivo en sí se entrega solo por la función media-token, que revisa el acceso.
create policy "ver contenido publicado" on contenidos for select to authenticated using (estado = 'publicado' or autor_id = auth.uid() or tiene_modulo('contenido'));
create policy "profe sube su contenido" on contenidos for insert with check (autor_id = auth.uid() and (estado in ('borrador','revision') or tiene_modulo('contenido')));
create policy "profe edita su borrador" on contenidos for update using (autor_id = auth.uid() and estado in ('borrador','revision')) with check (autor_id = auth.uid() and estado in ('borrador','revision'));
create policy "equipo gestiona contenido" on contenidos for all using (tiene_modulo('contenido')) with check (tiene_modulo('contenido'));

create policy "leer asanas" on asanas for select to authenticated using (publicado or tiene_modulo('contenido'));
create policy "gestionar asanas" on asanas for all using (tiene_modulo('contenido')) with check (tiene_modulo('contenido'));
create policy "leer colecciones" on colecciones for select to authenticated using (visible or tiene_modulo('contenido'));
create policy "gestionar colecciones" on colecciones for all using (tiene_modulo('contenido')) with check (tiene_modulo('contenido'));
create policy "leer items" on coleccion_items for select to authenticated using (true);
create policy "gestionar items" on coleccion_items for all using (tiene_modulo('contenido')) with check (tiene_modulo('contenido'));
create policy "leer inicio" on bloques_inicio for select to authenticated using (visible and (desde is null or desde <= now()) and (hasta is null or hasta >= now()) or tiene_modulo('contenido'));
create policy "gestionar inicio" on bloques_inicio for all using (tiene_modulo('contenido')) with check (tiene_modulo('contenido'));

create policy "leer programas" on programas for select to authenticated using (true);
create policy "gestionar programas" on programas for all using (tiene_modulo('contenido')) with check (tiene_modulo('contenido'));
create policy "leer módulos" on modulos for select to authenticated using (true);
create policy "gestionar módulos" on modulos for all using (tiene_modulo('contenido')) with check (tiene_modulo('contenido'));
create policy "leer lecciones" on lecciones for select to authenticated using (true);
create policy "gestionar lecciones" on lecciones for all using (tiene_modulo('contenido')) with check (tiene_modulo('contenido'));
create policy "mis inscripciones" on inscripciones for select using (user_id = auth.uid() or tiene_modulo('personas'));
create policy "mi progreso" on progreso_lecciones for all using (user_id = auth.uid()) with check (user_id = auth.uid() and exists (select 1 from lecciones l join modulos m on m.id = l.modulo_id join inscripciones i on i.programa_id = m.programa_id where l.id = leccion_id and i.user_id = auth.uid()));

-- Agenda: eventos publicados para todos; crear/editar/archivar con el módulo agenda o si sos el profe autor
create policy "ver eventos" on eventos for select to authenticated using (estado = 'publicado' or creado_por = auth.uid() or tiene_modulo('agenda'));
create policy "gestionar eventos" on eventos for all using (tiene_modulo('agenda') or (creado_por = auth.uid() and exists (select 1 from profes where id = auth.uid() and estado = 'activo' and puede_eventos))) with check (tiene_modulo('agenda') or (creado_por = auth.uid() and exists (select 1 from profes where id = auth.uid() and estado = 'activo' and puede_eventos)));
create policy "mis reservas" on reservas for select using (user_id = auth.uid() or tiene_modulo('agenda') or exists (select 1 from eventos e where e.id = evento_id and e.creado_por = auth.uid()));
create policy "cancelar mi reserva" on reservas for update using (user_id = auth.uid()) with check (user_id = auth.uid() and estado = 'cancelada');
create policy "equipo marca asistencia" on reservas for update using (tiene_modulo('agenda'));
-- Las reservas pagas se crean desde el servidor al confirmar el pago (no desde el celular).

-- Práctica: todo lo personal es solo de cada uno
create policy "mis sesiones" on sesiones for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "leer hitos" on hitos for select to authenticated using (true);
create policy "mis hitos" on hitos_logrados for select using (user_id = auth.uid());
create policy "mis favoritos" on favoritos for all using (user_id = auth.uid()) with check (user_id = auth.uid());

-- Dinero: se escribe solo desde el servidor (webhook de Mercado Pago); cada uno lee lo suyo
create policy "leer planes" on planes for select using (true);
create policy "gestionar planes" on planes for all using (tiene_modulo('ajustes')) with check (tiene_modulo('ajustes'));
create policy "mi suscripción" on suscripciones for select using (user_id = auth.uid() or tiene_modulo('ventas'));
create policy "ver productos" on productos for select using (visible or tiene_modulo('tienda'));
create policy "gestionar productos" on productos for all using (tiene_modulo('tienda')) with check (tiene_modulo('tienda'));
create policy "mis compras" on compras for select using (user_id = auth.uid() or tiene_modulo('ventas'));
create policy "items de mis compras" on compra_items for select using (exists (select 1 from compras c where c.id = compra_id and (c.user_id = auth.uid() or tiene_modulo('ventas'))));
create policy "gestionar cupones" on cupones for all using (tiene_modulo('ventas')) with check (tiene_modulo('ventas'));
create policy "ver liquidaciones" on liquidaciones for select using (profe_id = auth.uid() or tiene_modulo('ventas'));
create policy "pagar liquidaciones" on liquidaciones for update using (tiene_modulo('ventas'));

-- Comunidad
create policy "ver historias vigentes" on historias for select to authenticated using (vence_en > now() or destacada or autor_id = auth.uid() or tiene_modulo('circulo'));
create policy "subir mi historia" on historias for insert with check (autor_id = auth.uid() and (como = 'persona' or tiene_modulo('circulo') or tiene_modulo('tienda')));
create policy "editar mi historia" on historias for update using (autor_id = auth.uid() or tiene_modulo('circulo'));
create policy "borrar mi historia" on historias for delete using (autor_id = auth.uid() or tiene_modulo('circulo'));
create policy "mis vistas" on historias_vistas for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "autor ve sus vistas" on historias_vistas for select using (exists (select 1 from historias h where h.id = historia_id and h.autor_id = auth.uid()));
create policy "ver publicaciones" on publicaciones for select to authenticated using (not oculta or autor_id = auth.uid() or tiene_modulo('circulo'));
create policy "publicar" on publicaciones for insert with check (autor_id = auth.uid());
create policy "editar mi publicación" on publicaciones for update using (autor_id = auth.uid() or tiene_modulo('circulo'));
create policy "borrar mi publicación" on publicaciones for delete using (autor_id = auth.uid() or tiene_modulo('circulo'));
create policy "ver comentarios" on comentarios for select to authenticated using (not oculto or autor_id = auth.uid() or tiene_modulo('circulo'));
create policy "comentar" on comentarios for insert with check (autor_id = auth.uid());
create policy "moderar comentarios" on comentarios for update using (tiene_modulo('circulo'));
create policy "ver reacciones" on reacciones for select to authenticated using (true);
create policy "mis reacciones" on reacciones for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "reportar" on reportes for insert with check (quien = auth.uid());
create policy "moderar reportes" on reportes for all using (tiene_modulo('circulo'));
create policy "mis notificaciones" on notificaciones for select using (user_id = auth.uid());
create policy "marcar leída" on notificaciones for update using (user_id = auth.uid());
create policy "gestionar comunicaciones" on comunicaciones for all using (tiene_modulo('comunicacion')) with check (tiene_modulo('comunicacion'));
create policy "leer ajustes" on ajustes_app for select using (true);
create policy "gestionar ajustes" on ajustes_app for all using (tiene_modulo('ajustes')) with check (tiene_modulo('ajustes'));

-- Limpieza: borra las historias vencidas que no son destacadas (programar cada hora con pg_cron)
create or replace function limpiar_historias() returns void language sql security definer set search_path = public as $$
  delete from historias where vence_en < now() and not destacada;
$$;

-- =====================================================================
-- Archivos (Supabase Storage)
-- imagenes: flyers, portadas, productos (público)
-- historias: fotos de historias y del Círculo (solo con cuenta)
-- audios: audios pagos si no se usan en Bunny (privado, enlaces temporales)
-- =====================================================================
insert into storage.buckets (id, name, public) values
  ('imagenes','imagenes', true),
  ('historias','historias', false),
  ('audios','audios', false)
on conflict (id) do nothing;

create policy "ver imágenes" on storage.objects for select using (bucket_id = 'imagenes');
create policy "equipo sube imágenes" on storage.objects for insert with check (bucket_id = 'imagenes' and (public.tiene_modulo('agenda') or public.tiene_modulo('tienda') or public.tiene_modulo('contenido')));
create policy "equipo cambia imágenes" on storage.objects for update using (bucket_id = 'imagenes' and (public.tiene_modulo('agenda') or public.tiene_modulo('tienda') or public.tiene_modulo('contenido')));
create policy "equipo borra imágenes" on storage.objects for delete using (bucket_id = 'imagenes' and (public.tiene_modulo('agenda') or public.tiene_modulo('tienda') or public.tiene_modulo('contenido')));
create policy "ver historias con cuenta" on storage.objects for select to authenticated using (bucket_id = 'historias');
create policy "subir a mi carpeta de historias" on storage.objects for insert to authenticated with check (bucket_id = 'historias' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "borrar mis fotos de historias" on storage.objects for delete using (bucket_id = 'historias' and ((storage.foldername(name))[1] = auth.uid()::text or public.tiene_modulo('circulo')));
create policy "equipo sube audios" on storage.objects for insert with check (bucket_id = 'audios' and public.tiene_modulo('contenido'));

-- Datos iniciales
insert into planes (id, nombre, precio) values ('mensual','Mensual',12000), ('anual','Anual',115000);
insert into ajustes_app (clave, valor) values
  ('historias_gratis_por_dia', '1'),
  ('partner_cuota_mensual', '15000'),
  ('partner_porcentaje', '70'),
  ('frase_bienvenida', '"Tu momento empieza acá"');
insert into hitos (id, titulo, icono) values
  ('primer_momento','Primer momento','spark'), ('primera_semana','Primera semana','sun'),
  ('diez_meditaciones','10 meditaciones','moon'), ('mala_108','108 repeticiones','mala');
