#!/usr/bin/env bash
# Seed TTS 3.0 on Muapi. Requires MUAPI_API_KEY and jq.
set -euo pipefail
: "${MUAPI_API_KEY:?set MUAPI_API_KEY}"
API=https://api.muapi.ai/api/v1
id=$(curl -s -X POST "$API/seed-tts-3.0" -H "x-api-key: $MUAPI_API_KEY" -H "Content-Type: application/json" \
  -d '{"prompt":"Hello from Seed TTS on Muapi.","voice_id":"owen_en","language_code":"en"}' | jq -r .request_id)
while :; do
  r=$(curl -s "$API/predictions/$id/result" -H "x-api-key: $MUAPI_API_KEY")
  s=$(echo "$r" | jq -r .status)
  case "$s" in completed) echo "$r" | jq -r '.outputs[0]'; break;; failed) echo "$r" >&2; exit 1;; esac
  sleep 3
done
