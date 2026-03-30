#!/bin/bash
# Start fingerprint-chromium with default identity
# 使用前请修改以下配置

FINGERPRINT_SEED="${FINGERPRINT_SEED:-123456789}"  # 替换为你的种子
USER_DATA_DIR="${CHROME_FINGERPRINT_DIR:-$HOME/.chrome-fingerprint-default}"
CDP_PORT="9222"

# Close existing browser first
pkill -f "Chromium" 2>/dev/null
sleep 1

# Start browser
open -a "Chromium" --args \
  --remote-debugging-port=$CDP_PORT \
  --fingerprint=$FINGERPRINT_SEED \
  --no-first-run \
  --no-default-browser-check \
  --user-data-dir="$USER_DATA_DIR"

echo "Started fingerprint-chromium (seed: $FINGERPRINT_SEED, port: $CDP_PORT)"
sleep 3

# List tabs
curl -s http://localhost:9222/json | head -100
