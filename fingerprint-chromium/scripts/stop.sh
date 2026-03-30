#!/bin/bash
# Close fingerprint-chromium

pkill -f "Chromium" 2>/dev/null
echo "Closed fingerprint-chromium"
