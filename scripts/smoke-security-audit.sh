#!/usr/bin/env bash
set -euo pipefail

API_BASE_URL="${API_BASE_URL:-http://localhost:8080}"
DATABASE_URL="${DATABASE_URL:?DATABASE_URL is required}"
ADMIN_EMAIL="${ADMIN_EMAIL:?ADMIN_EMAIL is required}"
ADMIN_PASSWORD="${ADMIN_PASSWORD:?ADMIN_PASSWORD is required}"

for command in curl psql python3; do
  if ! command -v "$command" >/dev/null 2>&1; then
    echo "Required command is unavailable: $command" >&2
    exit 1
  fi
done

login_payload="$(curl --fail --silent --show-error \
  -H 'Content-Type: application/json' \
  --data "$(ADMIN_EMAIL="$ADMIN_EMAIL" ADMIN_PASSWORD="$ADMIN_PASSWORD" python3 -c 'import json,os; print(json.dumps({"email":os.environ["ADMIN_EMAIL"],"password":os.environ["ADMIN_PASSWORD"]}))')" \
  "${API_BASE_URL}/api/auth/login")"
token="$(LOGIN_PAYLOAD="$login_payload" python3 -c 'import json,os; print(json.loads(os.environ["LOGIN_PAYLOAD"])["token"])')"

integrity_payload="$(curl --fail --silent --show-error \
  -H "Authorization: Bearer ${token}" \
  "${API_BASE_URL}/api/admin/security-events/integrity")"
INTEGRITY_PAYLOAD="$integrity_payload" python3 -c 'import json,os; result=json.loads(os.environ["INTEGRITY_PAYLOAD"]); assert result["valid"] is True; assert result["checkedEvents"] >= 1'

hash_rows="$(psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -Atc \
  "SELECT COUNT(*) FROM security_events WHERE chain_sequence IS NOT NULL AND octet_length(event_hash)=32")"
if [[ "$hash_rows" -lt 1 ]]; then
  echo "No hashed security event was persisted" >&2
  exit 1
fi

if psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -c \
  "UPDATE security_events SET action='tampered' WHERE id=(SELECT id FROM security_events ORDER BY chain_sequence LIMIT 1)" >/dev/null 2>&1; then
  echo "Direct security event update unexpectedly succeeded" >&2
  exit 1
fi

expired_id="$(psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -Atqc \
  "INSERT INTO security_events(event_type,outcome,action,details,created_at) VALUES('integration_test','success','retention smoke','{}',NOW()-INTERVAL '400 days') RETURNING id")"
deleted="$(psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -Atc \
  "SELECT cleanup_expired_security_events(NOW()-INTERVAL '365 days')")"
if [[ "$deleted" -lt 1 ]]; then
  echo "Controlled retention cleanup did not delete the expired event" >&2
  exit 1
fi
remaining="$(psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -Atc "SELECT COUNT(*) FROM security_events WHERE id='${expired_id}'")"
if [[ "$remaining" != "0" ]]; then
  echo "Expired security event still exists after cleanup" >&2
  exit 1
fi

integrity_payload="$(curl --fail --silent --show-error \
  -H "Authorization: Bearer ${token}" \
  "${API_BASE_URL}/api/admin/security-events/integrity")"
INTEGRITY_PAYLOAD="$integrity_payload" python3 -c 'import json,os; assert json.loads(os.environ["INTEGRITY_PAYLOAD"])["valid"] is True'

echo "Security audit database smoke checks passed: ${API_BASE_URL}"
