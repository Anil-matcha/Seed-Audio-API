"""Seed TTS 3.0 on Muapi. Requires MUAPI_API_KEY and `pip install requests`."""
import os, time, requests

API = "https://api.muapi.ai/api/v1"
H = {"x-api-key": os.environ["MUAPI_API_KEY"], "Content-Type": "application/json"}

job = requests.post(f"{API}/seed-tts-3.0", headers=H, json={
    "prompt": "Hello from Seed TTS on Muapi.", "voice_id": "owen_en", "language_code": "en"}).json()
while True:
    r = requests.get(f"{API}/predictions/{job['request_id']}/result", headers=H).json()
    if r["status"] == "completed":
        print(r["outputs"][0]); break
    if r["status"] == "failed":
        raise SystemExit(r)
    time.sleep(3)
