#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

if docker compose version >/dev/null 2>&1; then
  compose=(docker compose)
elif docker-compose version >/dev/null 2>&1; then
  compose=(docker-compose)
else
  echo "需要 Docker Desktop 和 Docker Compose 才能启动一键验收环境。" >&2
  exit 1
fi
if ! docker info >/dev/null 2>&1; then
  echo "Docker 服务尚未启动，请先启动 Docker Desktop 或 Colima 后重试。" >&2
  exit 1
fi

export POSTGRES_PASSWORD="${POSTGRES_PASSWORD:-acceptance-database-password}"
export JWT_SECRET="${JWT_SECRET:-acceptance-jwt-secret-at-least-32-characters}"
export ADMIN_EMAIL="${ADMIN_EMAIL:-acceptance-admin@fungi.local}"
export ADMIN_PASSWORD="${ADMIN_PASSWORD:-acceptance-admin-password}"
export CORS_ALLOWED_ORIGINS="${CORS_ALLOWED_ORIGINS:-http://localhost:5173,http://localhost:5174}"

cleanup() {
  if [[ "${ACCEPTANCE_CLEANUP:-0}" == "1" ]]; then
    "${compose[@]}" down --remove-orphans
  fi
}
trap cleanup EXIT

echo "[1/3] 构建并启动 PostgreSQL、API、用户端和运营端"
"${compose[@]}" up -d --build postgres api web admin

echo "[2/3] 等待服务就绪"
for attempt in $(seq 1 60); do
  if curl --fail --silent --max-time 2 http://localhost:8080/readyz >/dev/null 2>&1 \
    && curl --fail --silent --max-time 2 http://localhost:5173/ >/dev/null 2>&1 \
    && curl --fail --silent --max-time 2 http://localhost:5174/ >/dev/null 2>&1; then
    break
  fi
  if [[ "$attempt" == "60" ]]; then
    "${compose[@]}" ps
    echo "验收环境启动超时，请执行 docker compose logs api（旧版使用 docker-compose logs api）查看原因。" >&2
    exit 1
  fi
  sleep 2
done

echo "[3/3] 执行端到端业务验收"
API_BASE_URL=http://localhost:8080 ./scripts/acceptance-e2e.sh

echo
echo "一键验收完成。"
echo "用户端：http://localhost:5173"
echo "运营端：http://localhost:5174"
echo "管理员：${ADMIN_EMAIL} / ${ADMIN_PASSWORD}"
echo "设置 ACCEPTANCE_CLEANUP=1 可在验收后自动停止服务。"
