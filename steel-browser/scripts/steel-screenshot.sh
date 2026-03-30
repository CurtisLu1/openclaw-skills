#!/bin/bash
# steel-screenshot.sh - 通过 Steel Browser 截图
# 用法: steel-screenshot.sh <url> [output.png] [--full]

set -e

STEEL_URL="${STEEL_BROWSER_URL:-http://localhost:3000}"
URL="$1"
OUTPUT="${2:-screenshot.png}"
FULL_FLAG="$3"

if [ -z "$URL" ]; then
  echo "用法: steel-screenshot.sh <url> [output.png] [--full]"
  exit 1
fi

# 获取 WebSocket URL
WS_URL=$(curl -s "${STEEL_URL}/v1/sessions" | jq -r '.sessions[0].websocketUrl // empty')

if [ -z "$WS_URL" ]; then
  WS_URL=$(curl -s -X POST "${STEEL_URL}/v1/sessions" \
    -H "Content-Type: application/json" -d '{}' | jq -r '.websocketUrl')
fi

# 打开页面
agent-browser --cdp "$WS_URL" open "$URL" > /dev/null 2>&1

# 截图
if [ "$FULL_FLAG" = "--full" ]; then
  agent-browser --cdp "$WS_URL" screenshot "$OUTPUT" --full
else
  agent-browser --cdp "$WS_URL" screenshot "$OUTPUT"
fi

echo "截图已保存: $OUTPUT"
