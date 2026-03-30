---
name: web-search-plus
version: 3.0.0
description: Parallel multi-source web search. Simultaneously queries Serper (Google), Tavily (Research), Exa (Neural), and Grok (Real-time) for comprehensive results with deduplication and relevance ranking.
tags: [search, web-search, serper, tavily, exa, grok, google, research, semantic-search, parallel-search, multi-provider, real-time]
---

# Web Search Plus

**Parallel multi-source search**: Serper (Google) + Tavily (Research) + Exa (Neural) + Grok (Real-time)

**NEW in v3.0.0**: Parallel search across 4 providers with intelligent deduplication and ranking!

---

## 🚀 How It Works

**One query → Four sources → Best results**

```bash
python3 scripts/search.py -q "OpenClaw latest news"
```

The skill:
1. **Queries 4 providers in parallel** (30-60s timeout)
2. **Deduplicates by URL** (same article from multiple sources = one result)
3. **Ranks by relevance + recency** (most relevant + newest first)
4. **Returns top N results** (default: 10)

**Why parallel?**
- ✅ More comprehensive coverage
- ✅ Cross-validation (same result from multiple sources = higher confidence)
- ✅ Fault-tolerant (one source fails, others still work)
- ✅ No need to guess which provider to use

---

## 🔑 API Keys Setup

**Auto-loads** from `.env` or `config.json` in the skill directory.

### Quick Setup

**Option A: .env file** (recommended)
```bash
# /path/to/skills/web-search-plus/.env
export SERPER_API_KEY="your-key"   # https://serper.dev
export TAVILY_API_KEY="your-key"   # https://tavily.com  
export EXA_API_KEY="your-key"      # https://exa.ai
export GROK_API_KEY="your-key"     # Auto-loaded from OpenClaw config
```

**Option B: config.json**
```json
{
  "serper": { "api_key": "your-serper-key" },
  "tavily": { "api_key": "your-tavily-key" },
  "exa": { "api_key": "your-exa-key" },
  "grok": {
    "base_url": "YOUR_GROK_BASE_URL",
    "model": "grok-4.20-beta"
  }
}
```

**Priority:** config.json > .env > environment variable > OpenClaw config (Grok only)

### Get Free API Keys

| Provider | Free Tier | Sign Up |
|----------|-----------|---------|
| Serper | 2,500 queries/mo | https://serper.dev |
| Tavily | 1,000 queries/mo | https://tavily.com |
| Exa | 1,000 queries/mo | https://exa.ai |
| Grok | Via metapi proxy | Auto-configured |

**Note:** You need at least ONE API key. Missing keys = that provider is skipped in parallel search.

---

## ⚠️ Don't Modify Core Clawdbot Config

**Tavily, Serper, and Exa are NOT core Clawdbot providers.**

❌ **DON'T** add to `~/.openclaw/openclaw.json`:
```json
"tools": { "web": { "search": { "provider": "tavily" }}}  // WRONG!
```

✅ **DO** use this skill's scripts — keys auto-load from `.env`

Core Clawdbot only supports `brave` as the built-in web search provider. This skill adds Serper, Tavily, and Exa as **additional** options via its own scripts.

---

## 🔄 Parallel Search Architecture

**One query → Four providers → Merged results**

```bash
python3 scripts/search.py -q "OpenClaw latest news"
```

### What Happens

1. **Parallel execution** (30-60s timeout per provider)
   - Serper: Google results (shopping, local, news)
   - Tavily: Research-optimized (deep content)
   - Exa: Neural semantic search (discovery)
   - Grok: Real-time AI search (latest info)

2. **Deduplication** by URL
   - Same article from multiple sources → one result
   - Tracks which providers found it (confidence boost)

3. **Ranking** by relevance + recency
   - Multi-source results ranked higher
   - Newer content prioritized
   - Returns top N (default: 10)

### Provider Strengths

| Provider | Best For | Speed | Coverage |
|----------|----------|-------|----------|
| **Serper** | Shopping, local, specs | ⚡⚡⚡ | Google index |
| **Tavily** | Research, explanations | ⚡⚡ | AI-optimized |
| **Exa** | Discovery, similar sites | ⚡⚡ | Neural semantic |
| **Grok** | Real-time, latest news | ⚡⚡ | X.AI knowledge |

### Example Output

```json
{
  "query": "OpenClaw latest news",
  "results": [
    {
      "title": "NVIDIA Announces NemoClaw",
      "url": "https://...",
      "snippet": "...",
      "date": "2026-03-16",
      "sources": ["grok", "serper"],
      "confidence": "high"
    }
  ],
  "total": 10,
  "providers_used": ["serper", "tavily", "exa", "grok"],
  "execution_time": "8.2s"
}
```

---

## 🔍 When to Use This Skill vs Built-in Brave Search

### Use **Built-in Brave Search** when:
- ✅ General web searches (news, info, questions)
- ✅ Privacy is important
- ✅ Quick lookups without specific requirements

### Use **web-search-plus** when:

#### → **Serper** (Google results):
- 🛍️ **Product specs, prices, shopping** - "Compare iPhone 16 vs Samsung S24"
- 📍 **Local businesses, places** - "Best pizza in Vienna"
- 🎯 **"Google it"** - Explicitly wants Google results
- 📰 **Shopping/images/news** - `--type shopping/images/news`
- 🏆 **Knowledge Graph** - Structured info (prices, ratings, etc.)

#### → **Tavily** (AI-optimized research):
- 📚 **Research questions** - "How does quantum computing work?"
- 🔬 **Deep dives** - Complex multi-part questions
- 📄 **Full page content** - Not just snippets (`--raw-content`)
- 🎓 **Academic research** - Synthesized answers
- 🔒 **Domain filtering** - `--include-domains` for trusted sources

#### → **Exa** (Neural semantic search):
- 🔗 **Similar pages** - "Sites like OpenAI.com" (`--similar-url`)
- 🏢 **Company discovery** - "AI companies like Anthropic"
- 📝 **Research papers** - `--category "research paper"`
- 💻 **GitHub projects** - `--category github`
- 📅 **Date-specific** - `--start-date` / `--end-date`

---

## Provider Comparison

| Feature | Serper | Tavily | Exa |
|---------|:------:|:------:|:---:|
| Speed | ⚡⚡⚡ | ⚡⚡ | ⚡⚡ |
| Factual Accuracy | ⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐ |
| Semantic Understanding | ⭐ | ⭐⭐ | ⭐⭐⭐ |
| Research Quality | ⭐⭐ | ⭐⭐⭐ | ⭐⭐ |
| Full Page Content | ✗ | ✓ | ✓ |
| Shopping/Local | ✓ | ✗ | ✗ |
| Similar Pages | ✗ | ✗ | ✓ |
| Knowledge Graph | ✓ | ✗ | ✗ |

---

## Usage Examples

### Intelligent Auto-Routing (Recommended)

Just search — the skill automatically chooses the best approach:

```bash
# Clear intent → Single provider (fast)
python3 scripts/search.py -q "iPhone 16 Pro price"              # → Serper (0.64 confidence)
python3 scripts/search.py -q "how does HTTPS work"              # → Tavily (high confidence)
python3 scripts/search.py -q "companies like Stripe"            # → Exa (high confidence)

# Ambiguous intent → Parallel search (comprehensive)
python3 scripts/search.py -q "OpenClaw"                         # → Parallel (low confidence)
python3 scripts/search.py -q "AI trends"                        # → Parallel (low confidence)
```

**How it works:**
- **High/Medium confidence (≥0.4)** → Single best provider
- **Low confidence (<0.4)** → Parallel search across all 4 providers

### Manual Provider Selection

```bash
python3 scripts/search.py -p serper -q "weather Vienna"
python3 scripts/search.py -p tavily -q "quantum computing" --depth advanced
python3 scripts/search.py -p grok -q "latest AI news"
python3 scripts/search.py -p parallel -q "comprehensive research"
```

---

## Configuration

### config.json

```json
{
  "auto_routing": {
    "enabled": true,
    "fallback_provider": "serper",
    "confidence_threshold": 0.4,
    "disabled_providers": []
  },
  "serper": {"country": "us", "language": "en"},
  "tavily": {"depth": "advanced"},
  "exa": {"type": "neural"}
}
```

---

## Output Format

```json
{
  "provider": "serper",
  "query": "iPhone 16 price",
  "results": [{"title": "...", "url": "...", "snippet": "...", "score": 0.95}],
  "answer": "Synthesized answer...",
  "routing": {
    "auto_routed": true,
    "provider": "serper",
    "confidence": 0.78,
    "confidence_level": "high",
    "reason": "high_confidence_match",
    "top_signals": [{"matched": "price", "weight": 3.0}]
  }
}
```

---

## FAQ

### General

**Q: How does auto-routing decide which provider to use?**
> Multi-signal analysis scores each provider based on: price patterns, explanation phrases, similarity keywords, URLs, product+brand combos, and query complexity. Highest score wins. Use `--explain-routing` to see the decision breakdown.

**Q: What if it picks the wrong provider?**
> Override with `-p serper/tavily/exa`. Check `--explain-routing` to understand why it chose differently.

**Q: What does "low confidence" mean?**
> Query is ambiguous (e.g., "Tesla" could be cars, stock, or company). Falls back to parallel search across all 4 providers. Results may vary.

**Q: Can I disable a provider?**
> Yes! In config.json: `"disabled_providers": ["exa"]`

### API Keys

**Q: Which API keys do I need?**
> At minimum ONE key. You can use just Serper, just Tavily, or all three. Missing keys = that provider is skipped.

**Q: Where do I get API keys?**
> - Serper: https://serper.dev (2,500 free queries, no credit card)
> - Tavily: https://tavily.com (1,000 free searches/month)
> - Exa: https://exa.ai (1,000 free searches/month)

**Q: How do I set API keys?**
> Two options (both auto-load):
> 
> **Option A: .env file**
> ```bash
> export SERPER_API_KEY="your-key"
> ```
> 
> **Option B: config.json** (v2.2.1+)
> ```json
> { "serper": { "api_key": "your-key" } }
> ```

### Routing Details

**Q: How do I know which provider handled my search?**
> Check `routing.provider` in JSON output, or `[🔍 Searched with: Provider]` in chat responses.

**Q: Why does it sometimes choose Serper for research questions?**
> If the query has brand/product signals (e.g., "how does Tesla FSD work"), shopping intent may outweigh research intent. Override with `-p tavily`.

**Q: What's the confidence threshold?**
> Default: 0.4 (40%). Below this = low confidence, triggers parallel search. Adjustable in config.json.

### Troubleshooting

**Q: "No API key found" error?**
> 1. Check `.env` exists in skill folder with `export VAR=value` format
> 2. Keys auto-load from skill's `.env` since v2.2.0
> 3. Or set in system environment: `export SERPER_API_KEY="..."`

**Q: Getting empty results?**
> 1. Check API key is valid
> 2. Try a different provider with `-p`
> 3. Some queries have no results (very niche topics)

**Q: Rate limited?**
> Each provider has limits. Spread queries across providers or wait. Serper: 2,500 free total, Tavily: 1,000/month free.

### For Clawdbot Users

**Q: How do I use this in chat?**
> Just ask! Clawdbot auto-detects search intent. Or explicitly: "search with web-search-plus for..."

**Q: Does it replace built-in Brave Search?**
> No, it's complementary. Use Brave for quick lookups, web-search-plus for research/shopping/discovery.

**Q: Can I see which provider was used?**
> Yes! SOUL.md can include attribution: `[🔍 Searched with: Serper/Tavily/Exa]`
