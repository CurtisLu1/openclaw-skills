---
name: fingerprint-chromium
description: Use fingerprint-chromium for stable fingerprint with fixed seed and data directory. Auto-start browser with CDP support.
---

# fingerprint-chromium

A fingerprint browser based on Ungoogled Chromium with customizable fingerprint.

## Quick Start

**Default identity:**
```bash
/Applications/Chromium.app/Contents/MacOS/Chromium \
  --remote-debugging-port=9222 \
  --fingerprint=YOUR_SEED \
  --no-first-run \
  --no-default-browser-check \
  --user-data-dir=~/.chrome-fingerprint-YOUR_IDENTITY
```

## Parameters

| Parameter | Purpose |
|-----------|---------|
| `--fingerprint=<int>` | Fixed fingerprint seed (32-bit integer) |
| `--user-data-dir=<path>` | Profile directory (cookies, cache, etc.) |
| `--disable-gpu-fingerprint` | Disable GPU fingerprint (use when issues occur) |

## Fingerprint Verification

Test at: https://abrahamjuliot.github.io/creepjs/

## Usage Patterns

### Start Browser (CDP enabled)
```bash
open -a "Chromium" --args \
  --remote-debugging-port=9222 \
  --fingerprint=<seed> \
  --user-data-dir=<path>
```

### CDP Operations
- List tabs: `curl http://localhost:9222/json`
- Navigate: `curl -X PUT "http://localhost:9222/json/new?url=<url>"`
- Close browser: `pkill -f "Chromium"`

### Multiple Identities
Create separate `--user-data-dir` for each identity:
- `~/.chrome-fingerprint-YOUR_IDENTITY`
- `~/.chrome-fingerprint-id2`
- etc.

## ⚠️ 浏览器控制方式

**启动指纹浏览器后，必须使用 agent-browser skill 进行控制操作。**

```bash
# 1. 启动指纹浏览器
/Applications/Chromium.app/Contents/MacOS/Chromium \
  --remote-debugging-port=9222 \
  --fingerprint=YOUR_SEED \
  --user-data-dir=~/.chrome-fingerprint-YOUR_IDENTITY

# 2. 用 agent-browser 连接（不要用其他方式）
agent-browser connect 9222

# 3. 用 agent-browser 操作
agent-browser open https://example.com
agent-browser snapshot -i
agent-browser click @e1
```

**禁止使用：**
- ❌ Clawdbot 内置 browser 工具
- ❌ 直接 curl CDP 进行复杂操作

## Notes

- Fixed `--fingerprint` + fixed `--user-data-dir` = stable identity
- Cookies and login states persist in user-data-dir
- Restart browser to apply seed changes
