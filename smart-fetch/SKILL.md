---
name: smart-fetch
description: 智能网页内容抓取，四层自动降级策略。使用场景：(1) 用户发送 URL 需要读取内容 (2) 抓取反爬/JS渲染页面 (3) 读取微信公众号、小红书、X/Twitter 等平台内容 (4) 保存网页文章到 Obsidian (5) web_fetch 抓取失败时的备选方案。当内置 web_fetch 返回内容过短或失败时，自动触发降级策略。
---

# Smart Fetch - 智能网页抓取

四层自动降级策略，覆盖 99% 网页抓取场景。

## 降级策略

按顺序尝试，成功则停止：

### Layer 1: web_fetch（内置）
- 直接调用内置 `web_fetch` 工具
- **成功标准：** 返回内容 > 200 字符，且不是验证页面/登录页
- **适用：** 普通网页、博客、新闻站

### Layer 2: Jina Reader
- URL 前加 `https://r.jina.ai/` 前缀，用 `web_fetch` 抓取
- **成功标准：** 同上
- **适用：** JS 渲染页面、反爬页面、X/Twitter

### Layer 3: Firecrawl API
- 需要 API Key（环境变量 `FIRECRAWL_API_KEY`）
- 调用方式见 `references/firecrawl.md`
- **适用：** 微信公众号、强反爬站点
- **限额：** 免费 500 页/月
- 未配置 API Key 则跳过此层

### Layer 4: fingerprint-chromium（兜底）
- 读取 `~/.openclaw/skills/fingerprint-chromium/SKILL.md` 并按其流程操作
- **适用：** 需要登录态、所有其他方案失败时
- **注意：** 微信公众号等可能需要先手动过一次验证码

## 平台识别

根据 URL 域名选择起始层级（跳过无效层）：

| 域名匹配 | 起始层 | 原因 |
|----------|--------|------|
| `mp.weixin.qq.com` | Layer 2 | 反爬严，①基本失败 |
| `xiaohongshu.com` | Layer 2 | JS 渲染 |
| `x.com`, `twitter.com` | Layer 2 | 需要渲染 |
| `taobao.com`, `tmall.com` | Layer 3 | 需要登录态 |
| `weibo.com` | Layer 2 | 反爬 |
| `douyin.com` | Layer 3 | 强反爬 |
| 其他 | Layer 1 | 默认从最快开始 |

## 内容验证

每层抓取后检查：
1. 内容长度 > 200 字符
2. 不包含验证页面关键词（"请完成验证"、"请登录"、"access denied"）
3. 不是纯导航/菜单内容

不通过则降级到下一层。

## 保存到 Obsidian（可选）

当用户要求保存时（"保存这篇"、"存到 Obsidian"、"收藏"），执行保存流程：

### 保存路径
```
hub/daily/素材/YYYY-MM-DD_文章标题/
├── content.md      # Markdown 内容
├── img_01.webp     # 本地图片
└── img_02.webp
```

### content.md 格式
```markdown
---
title: 文章标题
source: 平台名称
author: 作者（如有）
url: 原始链接
saved_at: YYYY-MM-DD HH:MM
---

[正文内容]
```

### 图片下载
- 用 `scripts/download_images.sh` 下载图片到本地
- 替换 content.md 中的图片 URL 为本地相对路径
- 小红书图片需设 Referer: `https://www.xiaohongshu.com`

## 使用示例

用户发 URL → 自动抓取并返回内容
用户说"保存这篇" → 抓取 + 保存到 Obsidian
用户说"读一下这个链接" → 抓取并总结
