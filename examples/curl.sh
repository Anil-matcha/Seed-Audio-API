#!/usr/bin/env bash
# Seed Audio 1.5 on Muapi. Requires MUAPI_API_KEY and jq.
# Usage: ./curl.sh [text-to-audio|stem-separation|video-dubbing|video-translation]
set -euo pipefail
: "${MUAPI_API_KEY:?set MUAPI_API_KEY}"
API=https://api.muapi.ai/api/v1
VIDEO=https://storage.googleapis.com/falserverless/example_outputs/omnihuman_output.mp4
AUDIO=https://storage.googleapis.com/falserverless/example_inputs/qwen3-tts/clone_in.mp3
variant=${1:-text-to-audio}
case "$variant" in
  text-to-audio) body='{"prompt":"A calm female narrator says in English: \"The rain has stopped.\" Soft rain ambience, no music.","duration":10}' ;;
  stem-separation) body="{\"audio_url\":\"$AUDIO\"}" ;;
  video-dubbing) body="{\"video_url\":\"$VIDEO\",\"prompt\":\"Re-perform the video's lines in a warm, calm female voice, aligned with the timing of the visuals: 'OmniHuman generates video using an image paired with an audio file.'\"}" ;;
  video-translation) body="{\"video_url\":\"$VIDEO\",\"target_language\":\"es-ES\"}" ;;
  *) echo "unknown variant: $variant" >&2; exit 2 ;;
esac
id=$(curl -s -X POST "$API/seed-audio-1.5-$variant" -H "x-api-key: $MUAPI_API_KEY" -H "Content-Type: application/json" -d "$body" | jq -r .request_id)
while :; do
  r=$(curl -s "$API/predictions/$id/result" -H "x-api-key: $MUAPI_API_KEY")
  s=$(echo "$r" | jq -r .status)
  case "$s" in completed) echo "$r" | jq -r '.outputs[]'; break;; failed) echo "$r" >&2; exit 1;; esac
  sleep 3
done
