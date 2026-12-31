// Supabase Edge Function: submit-score
// Deploy with: supabase functions deploy submit-score
// Set SERVICE_ROLE_KEY as an Edge Function secret. SUPABASE_URL is provided by Supabase.
import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const cors = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: cors });
  if (req.method !== "POST") return new Response("Method not allowed", { status: 405, headers: cors });

  const url = Deno.env.get("SUPABASE_URL");
  const serviceKey = Deno.env.get("SERVICE_ROLE_KEY");
  if (!url || !serviceKey) return Response.json({ error: "Server not configured" }, { status: 500, headers: cors });

  const authHeader = req.headers.get("Authorization");
  if (!authHeader?.startsWith("Bearer ")) return Response.json({ error: "Authentication required" }, { status: 401, headers: cors });

  const admin = createClient(url, serviceKey, { auth: { persistSession: false } });
  const token = authHeader.slice(7);
  const { data: { user }, error: authError } = await admin.auth.getUser(token);
  if (authError || !user) return Response.json({ error: "Invalid session" }, { status: 401, headers: cors });

  let body: { mode?: string; distance?: number; coins?: number; nickname?: string };
  try { body = await req.json(); } catch { return Response.json({ error: "Invalid JSON" }, { status: 400, headers: cors }); }

  const modes = ["classic", "nocoin", "lava", "ghost", "ghostnocoin"];
  if (!modes.includes(body.mode ?? "")) return Response.json({ error: "Invalid mode" }, { status: 400, headers: cors });
  if (!Number.isSafeInteger(body.distance) || (body.distance ?? -1) < 0 || (body.distance ?? 0) > 1000000) {
    return Response.json({ error: "Invalid distance" }, { status: 400, headers: cors });
  }
  if (!Number.isSafeInteger(body.coins ?? 0) || (body.coins ?? 0) < 0 || (body.coins ?? 0) > 100000) {
    return Response.json({ error: "Invalid coin count" }, { status: 400, headers: cors });
  }

  const { data: profile } = await admin.from("profiles").select("nickname").eq("id", user.id).maybeSingle();
  const nickname = (profile?.nickname || body.nickname || "Player").toString().slice(0, 16);
  const { data, error } = await admin.from("best_scores").insert({
    user_id: user.id, nickname, mode: body.mode,
    distance: body.distance, coins: body.coins ?? 0,
  }).select("id,nickname,mode,distance,coins,created_at").single();
  if (error) return Response.json({ error: "Could not save score" }, { status: 500, headers: cors });
  return Response.json({ score: data }, { headers: cors });
});
