# Firecrawl API 使用指南

## 配置

API Key 配置（每个免费 500 页/月）：

```bash
# 在环境变量中设置
export FIRECRAWL_API_KEY="your-firecrawl-api-key"

# 可选：多 Key 轮换（免费额度翻倍）
export FIRECRAWL_API_KEY_1="your-key-1"
export FIRECRAWL_API_KEY_2="your-key-2"
export FIRECRAWL_API_KEY_3="your-key-3"
```

注册地址：https://www.firecrawl.dev/

默认使用 Key 1，额度用完切换下一个。

## 调用方式

直接用 curl 调用（无需安装 Python 库）：

```bash
curl -s -X POST https://api.firecrawl.dev/v1/scrape \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $FIRECRAWL_API_KEY" \
  -d '{"url": "TARGET_URL", "formats": ["markdown"]}'
```

响应中 `data.markdown` 即为抓取内容。

## 踩坑

- 免费额度：每个 Key 500 页/月，3 个共 1500 页/月
- 超额会返回 402，切换下一个 Key
- 微信公众号短链接比长链接稳定
