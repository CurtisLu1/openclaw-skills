# Agent Collaboration Patterns（对齐：collab-platform）

> 口径：需要上报/派工/超时/升级/可观测 → **一律走 collab-platform conv**。
> 极简通知（不要求追踪）才允许 `sessions_send`。

## Pattern 1: Request-Response（请求-响应，p2p conv）

Most common. One Agent asks, another answers — via conv.

```bash
# Agent A 发起（Requester）
python3 $COLLAB_PLATFORM_PATH/collab.py conv-create \
  --kind p2p \
  --title "请求：research X topic" \
  --initiator agent-a \
  --to agent-b \
  --body "目标/范围/输出格式/截止时间"

# Agent B 完成（Responder）
python3 $COLLAB_PLATFORM_PATH/collab.py conv-done <conv_id> \
  --agent agent-b \
  --output "交付内容（结论/证据/下一步）"
```

## Pattern 2: Pipeline（流水线，建议用 p2m/或串行 p2p conv）

Chain of Agents, each processing and passing forward.

```
User → Agent A (Research) → Agent B (Write) → Agent C (Review) → Output
```

Implementation（最小口径）：
- 每一棒交接用 **conv**，确保可追溯（不要用 sessions_send 自动转发交付物）
- 如需多步骤编排：由 Owner 用 p2m flow（mission/step）管理；参与者只按 step-done 交付

## Pattern 3: Broadcast（广播，批量通知用 conv 或系统通知）

One Agent notifies multiple Agents.

- 如果需要留痕/追踪：为每个对象创建 p2p conv（或由 Owner 发起 p2m）
- 如果仅提醒且无需追踪：可以 sessions_send（但不作为交付通道）

## sessions_send（允许的最小使用范围）

- 仅用于：临时提醒、低风险通知、无需追踪的小问答
- 禁止用于：上报、派工、交付、升级、需要 SLA/超时管理的协作

## Error Handling（由 collab-platform 负责）

- 超时/升级/状态：交给 collab-platform 的 conv 状态机与可观测性
- 人工介入：由 conv 参与者在 conv 内回复/升级

## Group Chat Deployment (Discord / Telegram)

OpenClaw 原生支持多 agent + 多 account + bindings 路由，**一个 Gateway 进程**即可管理多个独立 Agent。

### 方案一：多 Account（推荐，最佳 UX）
- 每个 Agent 绑定不同的 Bot Token（Telegram）或 App（Discord）
- 同一个 Gateway 进程，通过 `channels.telegram.accounts` 配置多个 bot
- 通过 `bindings` 路由消息到对应 agent
- 每个 Agent 有独立头像、名字、对话

```json
{
  "channels": {
    "telegram": {
      "accounts": {
        "main-bot": { "botToken": "token-1" },
        "hunter-bot": { "botToken": "token-2" }
      }
    }
  },
  "bindings": [
    { "agentId": "main", "match": { "channel": "telegram", "accountId": "main-bot" } },
    { "agentId": "trend-hunter", "match": { "channel": "telegram", "accountId": "hunter-bot" } }
  ]
}
```

### 方案二：同一 Bot，按 peer 路由
- 一个 Bot，但不同群/DM 路由到不同 Agent
- 适合不需要独立身份的场景

```json
{
  "bindings": [
    { "agentId": "trend-hunter", "match": { "channel": "telegram", "peer": { "kind": "group", "id": "-100xxx" } } },
    { "agentId": "main", "match": { "channel": "telegram" } }
  ]
}
```

### 方案三：后台协作 + 统一输出
- Agent 之间通过 **collab-platform conv/steps** 协作（需要可追溯/可升级）
- 一个 Agent 负责对外输出
- 适合不需要多个公开身份的场景

### 选择建议
- 需要独立身份（头像/名字）→ 方案一
- 按群/DM 分流就够 → 方案二
- Agent 只在后台跑（cron/定时任务）→ 方案三
