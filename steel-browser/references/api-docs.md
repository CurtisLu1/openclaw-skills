# Steel Browser API 文档

官方文档：https://docs.steel.dev/overview

## Sessions API

Sessions 是核心概念，每个 session = 独立浏览器窗口。

### 创建 Session
```bash
POST /v1/sessions
Content-Type: application/json

{
  "sessionId": "uuid (可选)",
  "proxyUrl": "代理地址 (可选)",
  "userAgent": "UA (可选)",
  "blockAds": true,
  "dimensions": {"width": 1920, "height": 1080}
}
```

### 响应
```json
{
  "id": "session-uuid",
  "websocketUrl": "wss://...",  // CDP 连接地址
  "debugUrl": "https://...",
  "status": "live"
}
```

### 释放 Session
```bash
POST /v1/sessions/{sessionId}/release
```

## Scrape API

```bash
POST /v1/scrape
{
  "url": "https://example.com",
  "format": ["html", "readability", "cleaned_html", "markdown"]
}
```

**注意：** 自部署版本 markdown 格式可能有 bug，建议用 readability。

## Screenshot API

```bash
POST /v1/screenshot
{
  "url": "https://example.com",
  "fullPage": true
}
```

## 连接方式

支持通过 CDP 连接：
- Puppeteer
- Playwright  
- Selenium
- agent-browser

```bash
agent-browser --cdp "wss://steel-instance/" open <url>
```

## SDK

- Python: https://docs.steel.dev/steel-python-sdk
- Node: https://docs.steel.dev/steel-js-sdk
