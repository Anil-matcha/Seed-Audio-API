// Seed Audio 1.5 on Muapi. Requires MUAPI_API_KEY, Node 18+.
// Usage: node seed_audio.mjs [text-to-audio|stem-separation|video-dubbing|video-translation]
const API = "https://api.muapi.ai/api/v1";
const headers = { "x-api-key": process.env.MUAPI_API_KEY, "Content-Type": "application/json" };
const VIDEO = "https://storage.googleapis.com/falserverless/example_outputs/omnihuman_output.mp4";
const AUDIO = "https://storage.googleapis.com/falserverless/example_inputs/qwen3-tts/clone_in.mp3";

const EXAMPLES = {
  "text-to-audio": {
    prompt: 'A calm female narrator says in English: "The rain has stopped." Soft rain ambience, no music.',
    duration: 10,
  },
  "stem-separation": { audio_url: AUDIO },
  "video-dubbing": {
    video_url: VIDEO,
    prompt: "Re-perform the video's lines in a warm, calm female voice, aligned with the timing of the visuals: 'OmniHuman generates video using an image paired with an audio file.'",
  },
  "video-translation": { video_url: VIDEO, target_language: "es-ES" },
};

const variant = process.argv[2] || "text-to-audio";
if (!EXAMPLES[variant]) throw new Error(`unknown variant: ${variant}`);

const job = await (await fetch(`${API}/seed-audio-1.5-${variant}`, {
  method: "POST", headers, body: JSON.stringify(EXAMPLES[variant]),
})).json();

for (;;) {
  const r = await (await fetch(`${API}/predictions/${job.request_id}/result`, { headers })).json();
  if (r.status === "completed") { console.log(r.outputs.join("\n")); break; }
  if (r.status === "failed") throw new Error(JSON.stringify(r));
  await new Promise((res) => setTimeout(res, 3000));
}
