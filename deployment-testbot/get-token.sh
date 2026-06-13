#!/usr/bin/env bash
set -euo pipefail
# Paperless-ngx DRF token auth: POST /api/token/ {username,password} -> {"token": "..."}
# Used as the testbot authTokenCommand; the token is sent as: Authorization: Token <token>
U="${PAPERLESS_ADMIN:-paperless-admin}"; P="${PAPERLESS_PASS:-Password123!}"
curl -sf -X POST "http://localhost:8010/api/token/" \
  -H 'Content-Type: application/json' \
  -d "{\"username\":\"$U\",\"password\":\"$P\"}" \
  | python3 -c "import json,sys;print(json.load(sys.stdin)['token'])"
