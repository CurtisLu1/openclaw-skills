#!/bin/bash
# steel-fetch.sh - 通过 Steel Browser 抓取页面内容
# 用法: steel-fetch.sh <url> [--full]

set -e

STEEL_URL="${STEEL_BROWSER_URL:-http://localhost:3000}"
URL="$1"
FULL_FLAG="$2"

if [ -z "$URL" ]; then
  echo "用法: steel-fetch.sh <url> [--full]"
  exit 1
fi

# 获取 WebSocket URL（复用现有 session 或创建新的）
WS_URL=$(curl -s "${STEEL_URL}/v1/sessions" | jq -r '.sessions[0].websocketUrl // empty')

if [ -z "$WS_URL" ]; then
  WS_URL=$(curl -s -X POST "${STEEL_URL}/v1/sessions" \
    -H "Content-Type: application/json" -d '{}' | jq -r '.websocketUrl')
fi

# 打开页面
agent-browser --cdp "$WS_URL" open "$URL" > /dev/null 2>&1

# 抓取内容
if [ "$FULL_FLAG" = "--full" ]; then
  agent-browser --cdp "$WS_URL" snapshot
else
  agent-browser --cdp "$WS_URL" snapshot -c
fi
