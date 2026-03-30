---
name: agent-factory
description: Create professional AI Agents for OpenClaw, like hiring employees. Use when the user wants to create a new Agent, design an Agent role, set up Agent collaboration, or manage their Agent team. Handles the full lifecycle: requirement analysis, role design, capability configuration, identity card generation, and deployment.
---

# Agent Factory

Create professional OpenClaw Agents — like hiring employees for your AI team.

## Workflow

### Phase 1: Requirement Analysis (You Analyze, Owner Approves)

The owner provides a brief idea or job description. You do the heavy lifting:

1. **Analyze the need** — Based on the owner's description, existing Agent team (check `hub/wiki/shared/REGISTRY.md` in main workspace), and current workflow gaps
2. **Draft a proposal** — Output a structured Agent proposal:
   - 姓名 (Name) — **必须是一个像真人一样的名字**，不能用岗位描述当名字（如"热点猎手"❌，"灵犀"✅）。可以参考文学作品、有寓意的词语等，让 Agent 有人格感。同时提供英文名。
   - 职位 (Title) — 用通俗易懂的职位名，类似公司职位（如"选题编辑"、"内容写手"、"SEO 运营"），不要用工号（AG-003）做日常标识
   - 职责范围 (Responsibilities)
   - 触发场景 (When to activate)
   - 所需技能 (Skills/tools needed)
   - 协作关系 (Collaboration with other Agents)
   - 人格风格 (Personality & communication style)
   - 安全边界 (What it should NOT do)
   - 推荐模型 (Suggested model & cost consideration)
3. **Submit for review** — Present the proposal to the owner
4. **Iterate** — Adjust based on owner's feedback until approved

**Key principle:** Owner only needs to say "I want an Agent that does X" — you figure out the rest. Owner reviews and approves, not designs.

### Phase 2: Role Design

#### Step 1: 判断 Agent 类型

先确定这个 Agent 属于哪种类型，后续设计会不同：

| 类型 | 特征 | 例子 | 需要阶段状态机？ | 需要心跳？ |
|------|------|------|----------------|-----------|
| **任务型** | 被触发时执行，完成即结束 | 掘金（商机猎手）、墨白（写手） | ❌ | ❌ |
| **持续运转型** | 需要自主发现、持续迭代 | 鉴远（系统架构师）、知序（总编） | ✅ | ✅ |
| **混合型** | 有定时任务，也接受临时调度 | 灵犀（情报）、星澜（运营） | 可选 | 可选 |

#### Step 2: 生成 Agent 文件

```
~/.openclaw/agents/<agent-id>/agent/
├── IDENTITY.md    # 工牌
├── SOUL.md        # 人格与沟通风格
├── AGENTS.md      # 行为规则 + 工作范式（核心）
├── TOOLS.md       # 工具使用备忘
├── USER.md        # 主人信息（从 main agent 的 USER.md 精简，避免过度暴露）
├── MEMORY.md      # 初始记忆
├── HEARTBEAT.md   # 心跳规则（持续运转型才需要）
└── config.json    # Agent 特定配置（可选）
```

#### IDENTITY.md

Read `references/identity-template.md` for the template.

#### SOUL.md

Read `references/soul-template.md` for the template. 关键维度：
- Core traits（3-5 个关键词）
- Communication style
- Motto
- Boundaries — 注意：**边界要跟实际职责对齐**，不要写"不接触 X"但工作需要接触 X

#### AGENTS.md（最重要的文件）

Read `references/agents-template.md` for the template.

AGENTS.md 不只是行为规则，更重要的是**工作范式**——教 agent "怎么思考"而不只是"做什么"。

必须包含：
1. **身份与职责** — 你是谁，负责什么
2. **工作范式（思考方法论）** — 强制的思考顺序和工作流程
3. **安全规则与写入权限** — 能写什么、不能写什么
4. **沟通规则**
5. **共享规范引用** — Every Session 必须包含 TOOLS-SPEC / COLLAB / 写入决策树

#### MEMORY.md

Read `references/memory-template.md` for the template. 关键要求：
- **知识治理路标**和**协作平台**两节是所有 agent 的标配，不可删除
- Identity & Role 由 Factory 根据角色填写
- Lessons Learned 初始为空，运行中积累

#### TOOLS.md

Read `references/tools-template.md` for the template.

**关键原则：** 通用工具配置（搜索/抓取/浏览器/MCP）统一引用 `~/clawd/hub/wiki/shared/TOOLS-SPEC.md`，不要在每个 Agent 的 TOOLS.md 里重复写。只写该 Agent 特有的配置。

**⚠️ 工作范式设计要点（血泪教训）：**
- 不要只写"做什么"，要写"按什么顺序思考"
- 强制顺序比建议顺序有效得多（agent 会跳步）
- 把已知的错误模式写成"血泪教训"放在最前面，比正面指导更有效
- 要求"证据驱动"——所有结论指回文件/路径/时间，禁止"我觉得"
- 要求"环境感知"——先判断当前阶段（节假日/冲刺期/切换期），再给结论

**持续运转型 Agent 额外需要：**
- **工作阶段状态机** — 定义 Phase 0→1→2→3 等阶段，每个阶段有明确任务和切换条件
- **模型账本/状态文件** — agent 自己维护的持续迭代文件
- 心跳根据当前阶段决定做什么，不是每次都做同样的事

### Phase 3: Capability Configuration

Based on requirements, configure:

#### 模型选择参考

| 场景 | 推荐模型 | 理由 |
|------|---------|------|
| 复杂分析/架构/审计 | gpt-5.2 或 claude-opus-4-6 | 深度推理能力强 |
| 日常内容生产/写作 | claude-sonnet-4-6 或 MiniMax-M2.5 | 性价比高 |
| 简单采集/格式化 | MiniMax-M2.5 | 最便宜 |
| 代码/技术任务 | gpt-5.3-codex | 代码能力最强 |

**原则：**
- 默认选性价比最高的，不要上来就用最贵的
- 可以设 fallback chain（主模型→备选→兜底）
- cron 任务的 thinking 级别：简单任务 low/off，复杂分析 high/xhigh

#### 其他配置
- **Skills**: 需要哪些现有 skills
- **Cron**: 定时任务（如果需要）
- **Channels**: 消息通道
- **Collaboration**: `sessions_send` 目标和交接协议

### Phase 4: Deployment

实际部署一个 Agent 到 OpenClaw，包含以下步骤：

#### Step 1: 创建 Agent 文件

在 `~/.openclaw/agents/<agent-id>/agent/` 目录下创建完整员工档案：
- IDENTITY.md、SOUL.md、AGENTS.md、TOOLS.md、USER.md、MEMORY.md
- **MEMORY.md 必须使用 `references/memory-template.md` 模板**，确保知识治理路标和协作平台信息自带

#### Step 2: 注册 Agent 到 OpenClaw 配置

使用 `gateway config.patch` 添加到 `agents.list`：

**关键点：**
- `agents.list` 是数组，每次 patch 会**整体替换**，必须包含所有已有 agent
- main agent 需要 `subagents.allowAgents: ["*"]` 才能 spawn 其他 agent
- `workspace` 和 `agentDir` 都必须指向 `~/.openclaw/agents/<agent-id>/agent/`
- ⚠️ **严禁把 workspace 设为 main agent 的专属目录** — 设错会导致新 agent 加载 main agent 的人格文件（SOUL/AGENTS/IDENTITY）

同时配置 agent 间通信权限（如需要）：
```json
{
  "agentToAgent": {
    "allow": [
      { "from": "<agent-id>", "to": "main" },
      { "from": "main", "to": "<agent-id>" }
    ]
  }
}
```

#### Step 3: 验证注册

用 `agents_list` 工具确认新 agent 出现在列表中。

#### Step 4: 测试运行

用 `sessions_spawn` 以新 agent 身份跑一次测试。

**注意：** sub-agent（sessions_spawn）模式下只注入 AGENTS.md + TOOLS.md。独立 agent（有自己的 channel/cron）会加载全部文件。

#### Step 5: 配置消息通道（告知主人）

如果 Agent 需要独立的 Telegram bot 或 Discord bot：
- 提醒主人创建 bot 并提供 token
- 主人配置后，需要在 openclaw.json 中添加：
  - `accounts` — bot token
  - `bindings` — accountId → agentId 路由映射
- **bindings 是路由的核心**，没有 bindings 消息会路由到 main agent

#### Step 6: 配置定时任务（可选）

如果 Agent 需要定时运行，用 `cron add` 创建任务：

```json
{
  "name": "<agent-name>-每日任务",
  "agentId": "<agent-id>",
  "schedule": { "kind": "cron", "expr": "0 9 * * *", "tz": "Asia/Shanghai" },
  "sessionTarget": "isolated",
  "wakeMode": "now",
  "payload": {
    "kind": "agentTurn",
    "message": "执行任务。按照 AGENTS.md 中的流程执行，完成后用 message 工具发送结果到 Telegram（action=send, channel=telegram, target=<owner-id>）。"
  },
  "delivery": {
    "mode": "announce",
    "channel": "telegram",
    "to": "<owner-id>"
  }
}
```

**Cron 关键点：**
- `agentId` 指定用哪个 agent 身份运行
- isolated session 每次是全新 session，无历史上下文
- prompt 里要包含完整指令（因为没有对话上下文）
- 如果需要发消息，在 prompt 里明确要求用 message 工具发送

#### Step 6: 更新注册表

在主 workspace 的 `REGISTRY.md` 中添加新 Agent 记录。

## 部署踩坑记录（血泪教训）

1. **AGENTS.md 只写"做什么"不写"怎么思考"会翻车** — 鉴远（系统架构师）第一次审计只看表面症状就下结论，因为 AGENTS.md 没有强制思考顺序。加了"工作范式"后显著改善。

2. **SOUL.md 边界要跟实际职责对齐** — 鉴远 SOUL.md 写"不接触主人私人信息"，但验证闭环必须读日记结构。矛盾的规则会让 agent 束手束脚或自相矛盾。

3. **agents.list 是整体替换** — config.patch 时必须包含所有已有 agent（包括 main），否则会丢失其他 agent 配置。

4. **bindings 是消息路由的核心** — 只加 accounts 不加 bindings，bot 收到的消息会路由到 main agent。

5. **cron 任务的 agentId** — 创建 cron 时默认 agentId 是 main，需要手动指定为目标 agent id。

6. **announce + message 工具会重复发送** — cron 配了 `delivery.mode: "announce"` 同时 prompt 又要求用 message 发送，会重复。二选一。

7. **thinkingDefault 在 agents.list[] 里不生效** — gateway 会静默忽略。用 cron payload 的 `thinking` 字段代替。

8. **sub-agent vs 独立 agent 的文件加载不同** — sessions_spawn 只注入 AGENTS.md + TOOLS.md；独立 agent（有自己 channel/cron）加载全部文件。关键规则必须写在 AGENTS.md 里。

## Agent Collaboration Protocol

参见 `~/clawd/hub/wiki/shared/COLLAB.md`（collab-platform 协作规范）。

核心原则：
- collab-platform 是主要协作渠道（提案→任务→步骤）
- `sessions_send` 只做提醒和简单通知，不做复杂交互
- 新 Agent 的 AGENTS.md 必须引用 COLLAB.md

Read `references/collaboration.md` for legacy patterns（仅供参考，以 COLLAB.md 为准）。

## Shared Specs（共享规范）

新建 Agent 时，以下共享规范必须在 AGENTS.md 的 Every Session 中引用：

| 规范 | 路径 | 用途 |
|------|------|------|
| 通用工具规范 | `~/clawd/hub/wiki/shared/TOOLS-SPEC.md` | 搜索/抓取/浏览器/MCP |
| 协作规范 | `~/clawd/hub/wiki/shared/COLLAB.md` | collab-platform 使用 |
| 写入决策树 | `~/clawd/hub/wiki/shared/写入决策树.md` | 文件该写到哪里 |
| 命名与目录约定 | `~/clawd/hub/wiki/shared/命名与目录约定.md` | 文件/目录怎么命名 |
| 知识治理总入口 | `hub/wiki/Knowledge-Governance.md` | L0/L1/L2 分层、索引体系 |
| 资产注册表 | `hub/wiki/Knowledge-Asset-Registry.md` | 结论型资产登记 |
| Agent 花名册 | `~/clawd/hub/wiki/shared/REGISTRY.md` | 团队成员查询 |
| Agent间通信规范 | `~/clawd/hub/wiki/shared/Agent间通信规范.md` | agent 之间协作走协作平台 |
| 子Agent隔离规范 | `~/clawd/hub/wiki/shared/Agent-子Agent隔离与结构化回传规范.md` | 隔离触发条件/回传schema |
| 摘要协议 | `~/clawd/hub/wiki/shared/Agent-摘要协议（Critical-Routine）.md` | 上下文管理/摘要规则 |
| 经验条目Schema | `~/clawd/hub/wiki/shared/Agent-经验条目Schema与登记检索流程.md` | 经验学习/登记/检索 |
## Agent Registry

After creating an Agent, register it in `hub/wiki/shared/REGISTRY.md`（共享目录，非根目录）。

Auto-increment 工号 for each new Agent.

## Important Notes

- Always read the user's existing SOUL.md and AGENTS.md as reference for style consistency
- Each Agent should have a distinct personality — avoid clones
- Security first: new Agents should NOT have access to the owner's private data by default
- Keep IDENTITY.md concise — it's a quick reference, not a novel
