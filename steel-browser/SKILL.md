---
name: steel-browser
description: Remote browser automation via Steel Browser (cloud/self-hosted). Use when needing to bypass Cloudflare, scrape protected sites, take screenshots, or automate web interactions on a remote browser. Connects via CDP to Steel Browser instance.
---

# Steel Browser

通过 Steel Browser 进行远程浏览器自动化，可绕过 Cloudflare 等防护。

## 配置

默认实例（Railway）：
- **Base URL**: `$STEEL_BROWSER_URL`
- **WebSocket**: 通过 session 获取

## 快速使用

```bash
# 一键抓取页面内容（推荐）
scripts/steel-fetch.sh https://linux.do

# 一键截图
scripts/steel-screenshot.sh https://linux.do output.png
```

## 工作流程

### 1. 创建 Session

```bash
curl -s -X POST $STEEL_BROWSER_URL/v1/sessions \
  -H "Content-Type: application/json" -d '{}'
```

返回 `websocketUrl` 用于 CDP 连接。

### 2. 连接并操作

```bash
# 用 agent-browser 连接
agent-browser --cdp "wss://$STEEL_BROWSER_HOST/" open <url>

# 获取页面结构
agent-browser --cdp "wss://..." snapshot -c

# 截图
agent-browser --cdp "wss://..." screenshot output.png
```

### 3. 释放 Session

```bash
curl -X POST $STEEL_BROWSER_URL/v1/sessions/<id>/release
```

## API 端点

| 端点 | 方法 | 说明 |
|------|------|------|
| `/v1/sessions` | POST | 创建 session |
| `/v1/sessions` | GET | 列出所有 session |
| `/v1/sessions/{id}/release` | POST | 释放 session |
| `/v1/screenshot` | POST | 截图（需传 url） |
| `/v1/health` | GET | 健康检查 |

## 注意事项

- Session 会占用资源，用完记得释放
- Railway 免费版有资源限制
- 复杂交互用 agent-browser，简单截图可直接调 API
- `/v1/scrape` 的 markdown 格式有 bug，用 readability 替代

## 参考文档

- 官方文档：https://docs.steel.dev/overview
- API 详情：见 [references/api-docs.md](references/api-docs.md)
