#!/bin/bash
# steel-session.sh - 管理 Steel Browser sessions
# 用法: steel-session.sh [list|create|release|cleanup]

STEEL_URL="${STEEL_BROWSER_URL:-http://localhost:3000}"
ACTION="${1:-list}"

case "$ACTION" in
  list)
    curl -s "${STEEL_URL}/v1/sessions" | jq '.sessions[] | {id, status, createdAt}'
    ;;
  create)
    curl -s -X POST "${STEEL_URL}/v1/sessions" \
      -H "Content-Type: application/json" -d '{}' | jq '{id, websocketUrl, status}'
    ;;
  release)
    ID="$2"
    if [ -z "$ID" ]; then
      echo "用法: steel-session.sh release <session-id>"
      exit 1
    fi
    curl -s -X POST "${STEEL_URL}/v1/sessions/${ID}/release" | jq '{id, status, success}'
    ;;
  cleanup)
    curl -s -X POST "${STEEL_URL}/v1/sessions/release" | jq
    echo "所有 sessions 已释放"
    ;;
  *)
    echo "用法: steel-session.sh [list|create|release|cleanup]"
    ;;
esac
