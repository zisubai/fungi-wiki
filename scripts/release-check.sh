#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

echo "[1/3] Running tests, static checks, and production builds"
npm run verify

echo "[2/3] Validating Docker Compose delivery configuration"
if docker compose version >/dev/null 2>&1; then
  POSTGRES_PASSWORD=release-check-database-password JWT_SECRET=release-check-jwt-secret-at-least-32-characters ADMIN_PASSWORD=release-check-admin-password docker compose config --quiet
elif command -v docker-compose >/dev/null 2>&1; then
  POSTGRES_PASSWORD=release-check-database-password JWT_SECRET=release-check-jwt-secret-at-least-32-characters ADMIN_PASSWORD=release-check-admin-password docker-compose config --quiet
else
  echo "Docker Compose is not installed; configuration validation skipped."
fi
if command -v promtool >/dev/null 2>&1; then
  promtool check config deploy/prometheus/prometheus.yml
  promtool check rules deploy/prometheus/rules.yml
else
  echo "promtool is not installed; Prometheus semantic validation skipped."
fi
if command -v amtool >/dev/null 2>&1; then
  amtool check-config deploy/alertmanager/alertmanager.yml
else
  echo "amtool is not installed; Alertmanager semantic validation skipped."
fi
node -e "JSON.parse(require('fs').readFileSync('deploy/grafana/dashboards/fungi-api-overview.json', 'utf8'))"

echo "[3/3] Checking running services when available"
if curl --fail --silent --max-time 2 http://localhost:8080/healthz >/dev/null 2>&1; then
  ./scripts/smoke-api.sh
  curl --fail --silent --max-time 2 http://localhost:5173/ >/dev/null
  curl --fail --silent --max-time 2 http://localhost:5174/ >/dev/null
  echo "Runtime acceptance checks passed."
else
  echo "API is not running; runtime checks skipped. Start with ./scripts/dev.sh or docker compose up -d --build."
fi

echo "Release checks passed."
