# Seed Audio API: Seed Audio 1.5 Waitlist and Live Seed TTS 3.0 Examples on Muapi

Developer guide to ByteDance Seed's **Seed Audio** model family through [Muapi](https://muapi.ai). **Seed Audio 1.5** (announced by BytePlus) is **not live on Muapi yet**: join the waitlist on the landing page. The ByteDance Seed speech endpoint that **is** live today, **Seed TTS 3.0**, is documented below with runnable cURL, Python and JavaScript examples. This repo will be extended as each Seed Audio version ships.

## Related Projects

- [MuAPI](https://muapi.ai) — Unified API for image, video, and audio generation across hundreds of AI models.
- [Seed Audio API on MuAPI](https://muapi.ai/seed-audio) — landing page and waitlist for Seed Audio 1.5 and later versions.
- [Seed-TTS-API](https://github.com/Anil-matcha/Seed-TTS-API) — full Seed TTS 3.0 guide: 520 voices, dialects, request schema.
- [Text-to-Speech-API](https://github.com/Anil-matcha/Text-to-Speech-API) — compare every text-to-speech endpoint on Muapi.
- [Voice-Cloning-API](https://github.com/Anil-matcha/Voice-Cloning-API) — create a custom voice from a short sample.
- [Speech-to-Text-API](https://github.com/Anil-matcha/Speech-to-Text-API) — transcription endpoints.

## Overview

- [Seed Audio API landing page and waitlist](https://muapi.ai/seed-audio)
- [Seed TTS 3.0 API](https://muapi.ai/seed-tts-api)
- [Seed TTS 3.0 playground](https://muapi.ai/playground/seed-tts-3.0)
- [Text to speech comparison](https://muapi.ai/text-to-speech)
- [Muapi API documentation](https://muapi.ai/docs/api-reference)
- [Create or manage an API key](https://muapi.ai/access-keys)

## Status

| Model | Muapi status | Notes |
|---|---|---|
| Seed Audio 1.5 | **Waitlist** — not live | Public API contract still rolling out upstream; no Muapi endpoint, pricing or request schema yet. |
| Seed TTS 3.0 (`seed-tts-3.0`) | **Live** | Text to speech, $0.025 per 1,000 characters. |

## What is Seed Audio 1.5?

Seed Audio 1.5 is ByteDance Seed's audio generation model, the successor to Seed Audio 1.0. Third-party listings (not official ByteDance documentation, treat as unconfirmed) report that it:

- generates dialogue, ambience, sound effects and music for a whole scene from one prompt;
- can return separate stems (dialogue, effects, music);
- accepts voice references and video input, for dubbing or scoring to picture;
- covers roughly 30 languages.

Muapi will publish the exact request fields, limits and pricing when the endpoint launches. [Join the waitlist](https://muapi.ai/seed-audio) to be emailed at that point. One Muapi API key will work for it and for every other model.

## Live today: Seed TTS 3.0

Requests go to `https://api.muapi.ai/api/v1/seed-tts-3.0` with an `x-api-key` header. A submission returns a `request_id`; poll `GET /api/v1/predictions/{request_id}/result` until the task is `completed`. The audio URL is in `outputs`.

| Field | Type | Required | Default | Description |
|---|---|---|---|---|
| `prompt` | string | Yes | — | Text to speak, 1 to 10,000 characters. |
| `voice_id` | enum | No | `stokie_en` | One of 520 preset voices; the suffix is the primary language. |
| `language_code` | enum | No | `auto` | `auto`, a language such as `ja`, or a dialect such as `zh-CN-x-sichuan`. |
| `style_instructions` | string | No | — | Direction for tone, emotion and pace, up to 1,000 characters. |
| `speed` / `volume` | number | No | `1` | 0.5 to 2. |
| `pitch` | integer | No | `0` | Semitones, -12 to 12. |
| `output_format` | enum | No | `mp3` | `mp3` or `ogg_opus`. |

Pricing is **$0.025 per 1,000 characters**. See the [Seed-TTS-API repo](https://github.com/Anil-matcha/Seed-TTS-API) for the full voice table.

### cURL

```bash
curl -X POST https://api.muapi.ai/api/v1/seed-tts-3.0 \
  -H "x-api-key: $MUAPI_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"prompt":"The lighthouse keeper climbed the last step, set his lantern on the sill, and listened.","voice_id":"owen_en","language_code":"en","style_instructions":"Slow, hushed storytelling, like reading a ghost story by candlelight."}'

# Response: {"request_id":"REQUEST_ID"}
curl https://api.muapi.ai/api/v1/predictions/REQUEST_ID/result -H "x-api-key: $MUAPI_API_KEY"
```

Runnable versions are in [`examples/`](examples): [`curl.sh`](examples/curl.sh), [`python/seed_tts.py`](examples/python/seed_tts.py) and [`javascript/seed_tts.mjs`](examples/javascript/seed_tts.mjs). Each reads `MUAPI_API_KEY` from the environment, submits a request, polls until completion and prints the audio URL. They follow the documented schema but have not been verified against a live call.

## Choosing between Seed audio and other Muapi speech models

| Endpoint | Best for | Price |
|---|---|---|
| `seed-tts-3.0` | Many languages, dialects and voices; style instructions | $0.025 / 1,000 chars |
| `elevenlabs-v4-turbo` | Fast English narration | $0.04 / 1,000 chars |
| `elevenlabs-v4` | Expressive English speech | $0.08 / 1,000 chars |

## FAQ

**Is the Seed Audio 1.5 API available?** Not on Muapi yet. Join the [waitlist](https://muapi.ai/seed-audio).

**Which ByteDance Seed audio model can I call today?** Seed TTS 3.0.

**Will this repo cover later Seed Audio versions?** Yes; examples are added as each version goes live on Muapi.

## License

MIT
