#!/bin/bash
# Verify fingerprint stability - run 3 cycles (start, verify, close)

CDP_PORT="9222"
VERIFY_URL="https://pixelscan.net/fingerprint-check"
ITERATIONS=3

for i in $(seq 1 $ITERATIONS); do
  echo "=== Round $i ==="
  
  # Start
  echo "Starting..."
  open -a "Chromium" --args \
    --remote-debugging-port=$CDP_PORT \
    --fingerprint=${FINGERPRINT_SEED:-123456789} \
    --no-first-run \
    --no-default-browser-check \
    --user-data-dir="${CHROME_FINGERPRINT_DIR:-$HOME/.chrome-fingerprint-default}" \
    "$VERIFY_URL"
  
  sleep 5
  
  # Verify
  echo "Verifying..."
  curl -s "http://localhost:9222/json" 2>&1 | grep -o '"title":"[^"]*"' | head -1
  
  # Close
  echo "Closing..."
  pkill -f "Chromium"
  sleep 2
  
  [ $i -lt $ITERATIONS ] && sleep 1
done

echo "=== Done ==="
