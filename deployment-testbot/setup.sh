#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
echo "Building Paperless-ngx from source + starting (slow — Angular frontend + OCR system deps)..."
docker compose -f docker-compose.yml up -d --build
echo "Waiting for health on :8010 (up to ~12 min for first-run migrate + superuser seed)..."
for i in $(seq 1 240); do
  if curl -sf -m3 -o /dev/null http://localhost:8010/; then echo "healthy after $((i*3))s"; break; fi
  sleep 3
  [ "$i" = 240 ] && { echo "unhealthy — dumping logs"; docker compose logs --tail 150; exit 1; }
done
echo "Setup complete"
