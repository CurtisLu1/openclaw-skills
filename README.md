# OpenClaw Skills Collection

一组实用的 Claude Code / OpenClaw Skills，涵盖浏览器自动化、智能搜索、网页抓取、Agent 管理等场景。

## Skills 列表

| Skill | 描述 | 依赖 |
|-------|------|------|
| [fingerprint-chromium](./fingerprint-chromium/) | 基于 Ungoogled Chromium 的指纹浏览器，固定 seed 生成稳定指纹，CDP 支持 | Ungoogled Chromium, [agent-browser](https://github.com/nicepkg/agent-browser) |
| [smart-fetch](./smart-fetch/) | 智能网页抓取，四层自动降级（web_fetch → Jina → Firecrawl → 指纹浏览器） | 可选: Firecrawl API Key, fingerprint-chromium |
| [steel-browser](./steel-browser/) | 通过 Steel Browser 进行远程浏览器自动化，可绕过 Cloudflare 等防护 | Steel Browser 实例, [agent-browser](https://github.com/nicepkg/agent-browser) |
| [web-search-plus](./web-search-plus/) | 多源并行搜索（Serper + Tavily + Exa + Grok），智能路由自动选最优引擎 | 至少一个搜索 API Key |
| [agent-factory](./agent-factory/) | AI Agent 工厂，像招聘员工一样创建专业 Agent，完整生命周期管理 | OpenClaw 平台 |

---

## 安装方式

### 方式一：手动复制（推荐）

将 skill 目录复制到你的 skills 目录：

```bash
# Claude Code
cp -r <skill-name> ~/.claude/skills/

# OpenClaw
cp -r <skill-name> ~/.openclaw/skills/
```

### 方式二：Git Clone

```bash
git clone <this-repo-url>
# 然后将需要的 skill 目录软链或复制到 skills 目录
ln -s $(pwd)/<skill-name> ~/.openclaw/skills/<skill-name>
```

---

## 各 Skill 安装引导

### fingerprint-chromium

**前置条件：**
1. 安装 [Ungoogled Chromium](https://ungoogled-software.github.io/ungoogled-chromium-binaries/) (macOS: 放到 `/Applications/Chromium.app`)
2. 安装 [agent-browser](https://github.com/nicepkg/agent-browser)（第三方 skill，用于浏览器控制）
   ```bash
   npm install -g agent-browser
   ```

**配置：**
```bash
# 设置你的指纹种子（任意 32 位整数）和身份目录
export FINGERPRINT_SEED="你的种子数字"
export CHROME_FINGERPRINT_DIR="$HOME/.chrome-fingerprint-你的身份名"
```

---

### smart-fetch

**前置条件：** 无（内置 web_fetch 和 Jina Reader 无需配置）

**可选配置（解锁更多抓取能力）：**
```bash
# Layer 3: Firecrawl（注册: https://www.firecrawl.dev/）
export FIRECRAWL_API_KEY="your-firecrawl-api-key"

# Layer 4: 需要安装 fingerprint-chromium skill
```

---

### steel-browser

**前置条件：**
1. 部署 Steel Browser 实例（[官方文档](https://docs.steel.dev/overview)）
2. 安装 [agent-browser](https://github.com/nicepkg/agent-browser)

**配置：**
```bash
# 设置你的 Steel Browser 实例地址
export STEEL_BROWSER_URL="https://your-steel-instance.example.com"
```

---

### web-search-plus

**前置条件：** Python 3, 至少一个搜索引擎 API Key

**配置（二选一）：**

方式 A：环境变量
```bash
export SERPER_API_KEY="your-key"   # https://serper.dev (免费 2500 次/月)
export TAVILY_API_KEY="your-key"   # https://tavily.com (免费 1000 次/月)
export EXA_API_KEY="your-key"      # https://exa.ai (免费 1000 次/月)
```

方式 B：编辑 `config.json`
```bash
cp config.example.json config.json
# 编辑 config.json，填入你的 API Key
```

---

### agent-factory

**前置条件：** OpenClaw 平台环境

**说明：**
这是一个 meta-skill，用于在 OpenClaw 平台上创建和管理 AI Agent 团队。使用前需要：
1. 有运行中的 OpenClaw Gateway
2. 根据你的环境修改 `references/` 中的模板路径
3. 共享规范文件（TOOLS-SPEC、COLLAB 等）需要根据你的项目结构调整

---

## 第三方 Skills（推荐）

以下是配合使用的优秀第三方 skills：

| Skill | 描述 | 安装 |
|-------|------|------|
| [agent-browser](https://github.com/nicepkg/agent-browser) | 浏览器自动化 CLI，表单填写、截图、数据提取 | `npm i -g agent-browser` |
| [obsidian-skills](https://github.com/kepano/obsidian-skills) | Obsidian 集成（JSON Canvas、Bases、Markdown 等） | `npx skills add kepano/obsidian-skills` |
| [baoyu-skills](https://github.com/JimLiu/baoyu-skills) | 内容生成套件（漫画、图片、社交媒体发布、翻译等） | `npx skills add jimliu/baoyu-skills` |
| [planning-with-files](https://github.com/OthmanAdi/planning-with-files) | Manus 风格文件驱动规划系统 | `npx skills add othmanadi/planning-with-files` |
| [news-aggregator](https://github.com/cclank/news-aggregator-skill) | 新闻聚合 skill | `npx skills add cclank/news-aggregator-skill` |
| [peekaboo](https://peekaboo.boo) | macOS UI 自动化（捕获和控制 macOS UI） | `brew install steipete/tap/peekaboo` |
| [mcporter](http://mcporter.dev) | MCP 服务器管理 CLI | `npm i -g mcporter` |
| [skill-creator](https://docs.anthropic.com/en/docs/claude-code/skills) | Skill 创建器（创建、测试、优化 skills） | Claude Code 内置，`/skill-creator` 触发 |

---

## 福利包

一些与 AI Agent / Claude Code 生态相关的优质开源项目和研究资料。

### 实用工具

| 项目 | 描述 |
|------|------|
| [cloud-document-converter](https://github.com/whale4113/cloud-document-converter) | 下载任意飞书文档（文本、图片、视频） |
| [FastCode](https://github.com/HKUDS/FastCode) | 快速了解任意代码仓库，AI 驱动的代码理解工具 |
| [CLI-Anything](https://github.com/HKUDS/CLI-Anything) | 将开源项目转化为 Agent 可调用的 CLI 工具（[文档](https://hkuds.github.io/CLI-Anything/)） |

### 指纹浏览器

| 项目 | 描述 |
|------|------|
| [fingerprint-chromium](https://github.com/adryfish/fingerprint-chromium) | 基于 Ungoogled Chromium 的指纹浏览器（本仓库 skill 的底层依赖） |
| [steel-browser](https://github.com/steel-dev/steel-browser) | 开源远程浏览器自动化，内置反检测和 Cloudflare 绕过 |

### 观测层 & 前端

| 项目 | 描述 |
|------|------|
| [OpenClaw-bot-review](https://github.com/xmanrui/OpenClaw-bot-review) | OpenClaw 前端面板，可视化查看 Agent 运行状态 |
| [mission-control](https://github.com/crshdn/mission-control) | 任务看板，追踪和管理 Agent 任务进度 |

### 多 Agent 协作

| 项目 | 描述 |
|------|------|
| [paperclip](https://github.com/paperclipai/paperclip) | 更接近 Agent Team 理念的产品，多 Agent 协作框架 |
| [AionUi](https://github.com/iOfficeAI/AionUi) | 开源多 Agent 协作平台 |

### AI Agent 基础设施（论文）

| 论文 | 描述 |
|------|------|
| [Graph Memory Index](https://arxiv.org/abs/2602.16891) | 用图结构组织 Agent 记忆的图内存索引方案 |
| [Agent Architecture](https://arxiv.org/abs/2602.20478) | Agent 架构三大组件研究（[代码](https://github.com/arisvas4)） |

---

## License

MIT
