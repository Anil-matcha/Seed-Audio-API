// Seed TTS 3.0 on Muapi. Requires MUAPI_API_KEY, Node 18+.
const API = "https://api.muapi.ai/api/v1";
const headers = { "x-api-key": process.env.MUAPI_API_KEY, "Content-Type": "application/json" };

const job = await (await fetch(`${API}/seed-tts-3.0`, {
  method: "POST", headers,
  body: JSON.stringify({ prompt: "Hello from Seed TTS on Muapi.", voice_id: "owen_en", language_code: "en" }),
})).json();

for (;;) {
  const r = await (await fetch(`${API}/predictions/${job.request_id}/result`, { headers })).json();
  if (r.status === "completed") { console.log(r.outputs[0]); break; }
  if (r.status === "failed") throw new Error(JSON.stringify(r));
  await new Promise((res) => setTimeout(res, 3000));
}
