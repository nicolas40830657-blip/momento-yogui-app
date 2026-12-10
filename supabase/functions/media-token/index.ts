// Momento Yogui · media-token
// Entrega el enlace para reproducir un video o audio SOLO si la persona tiene acceso.
//   gratis       → cualquiera con cuenta
//   suscripcion  → suscripción activa
//   compra       → compró el programa o el producto que lo incluye
// Los videos están en Bunny Stream (con marca de agua y MediaCage).
// El enlace vence en 1 hora: aunque se copie, deja de funcionar.
//
// Secretos que hay que cargar en Supabase (nunca en la app):
//   BUNNY_LIBRARY_ID, BUNNY_TOKEN_KEY (clave de "Embed view token authentication")

import { createClient } from "npm:@supabase/supabase-js@2";

const cors = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
};

async function sha256Hex(text: string): Promise<string> {
  const buf = await crypto.subtle.digest("SHA-256", new TextEncoder().encode(text));
  return [...new Uint8Array(buf)].map((b) => b.toString(16).padStart(2, "0")).join("");
}

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: cors });
  const json = (body: unknown, status = 200) =>
    new Response(JSON.stringify(body), { status, headers: { ...cors, "Content-Type": "application/json" } });

  try {
    const { contenido_id } = await req.json();
    if (!contenido_id) return json({ error: "Falta contenido_id" }, 400);

    // Quién pide (con su sesión) y un cliente de servidor para revisar permisos
    const authHeader = req.headers.get("Authorization") ?? "";
    const asUser = createClient(Deno.env.get("SUPABASE_URL")!, Deno.env.get("SUPABASE_ANON_KEY")!, {
      global: { headers: { Authorization: authHeader } },
    });
    const { data: { user } } = await asUser.auth.getUser();
    if (!user) return json({ error: "Tenés que iniciar sesión" }, 401);

    const admin = createClient(Deno.env.get("SUPABASE_URL")!, Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!);
    const { data: c } = await admin
      .from("contenidos")
      .select("id, acceso, estado, bunny_video_id, audio_path")
      .eq("id", contenido_id)
      .single();
    if (!c || c.estado !== "publicado") return json({ error: "Contenido no disponible" }, 404);

    let permitido = c.acceso === "gratis";
    if (!permitido && c.acceso === "suscripcion") {
      const { data } = await admin.rpc("tiene_suscripcion", { u: user.id });
      permitido = data === true;
    }
    if (!permitido && c.acceso === "compra") {
      // Tiene acceso si está inscripta a un programa que incluye este contenido
      const { data } = await admin
        .from("lecciones")
        .select("id, modulos!inner(programa_id, programas!inner(inscripciones!inner(user_id)))")
        .eq("contenido_id", c.id)
        .eq("modulos.programas.inscripciones.user_id", user.id)
        .limit(1);
      permitido = !!data?.length;
    }
    if (!permitido) return json({ error: "Este contenido es parte de la suscripción", bloqueado: true }, 403);

    const expires = Math.floor(Date.now() / 1000) + 3600;

    if (c.bunny_video_id) {
      const lib = Deno.env.get("BUNNY_LIBRARY_ID")!;
      const token = await sha256Hex(Deno.env.get("BUNNY_TOKEN_KEY")! + c.bunny_video_id + expires);
      return json({
        tipo: "bunny",
        url: `https://iframe.mediadelivery.net/embed/${lib}/${c.bunny_video_id}?token=${token}&expires=${expires}`,
        expires,
      });
    }
    if (c.audio_path) {
      const { data, error } = await admin.storage.from("audios").createSignedUrl(c.audio_path, 3600);
      if (error) throw error;
      return json({ tipo: "audio", url: data.signedUrl, expires });
    }
    return json({ error: "El contenido no tiene archivo cargado" }, 404);
  } catch (e) {
    return json({ error: String(e) }, 500);
  }
});
