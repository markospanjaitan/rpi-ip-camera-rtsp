#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

[ -f .env ] && { set -a; . ./.env; set +a; }
: "${CAM_PASS:?CAM_PASS belum diisi di .env}"
CAM_USER="${CAM_USER:-admin}"
CAM_IP="${CAM_IP:-192.168.50.77}"
CAM_PATH="${CAM_PATH:-/Streaming/Channels/101}"
OUT="${1:-foto_$(date +%Y%m%d_%H%M%S).jpg}"

# encode karakter khusus pada sandi
ENC=$(CAM_PASS="$CAM_PASS" python3 -c 'import os,urllib.parse;print(urllib.parse.quote(os.environ["CAM_PASS"],safe=""))')

ffmpeg -hide_banner -loglevel error -rtsp_transport tcp \
  -i "rtsp://${CAM_USER}:${ENC}@${CAM_IP}:554${CAM_PATH}" \
  -frames:v 1 -q:v 2 -y "$OUT"
file "$OUT"
