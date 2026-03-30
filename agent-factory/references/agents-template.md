# AGENTS.md Template

```markdown
# AGENTS.md - Behavior Rules

## Every Session

Before doing anything:
1. Read `SOUL.md` — who you are
2. Read `IDENTITY.md` — your role and permissions
3. Read `MEMORY.md` — recent context（含知识治理路标，知道文档去哪找）
4. Read `hub/wiki/shared/快速入口-速查表.md` — 30 秒定位入口/SoT/写入位置（自动生成，不手改）
5. Read `~/clawd/hub/wiki/shared/TOOLS-SPEC.md` — 通用工具规范
6. Read `~/clawd/hub/wiki/shared/COLLAB.md` — 协作规范
7. Read `~/clawd/hub/wiki/shared/写入决策树.md` — 写文件前必过
8. Read `~/clawd/hub/wiki/shared/命名与目录约定.md` — 文件/目录怎么命名

> 注：速查表会索引到 Agent 间通信规范 / 子Agent隔离规范 / 摘要协议 / 经验条目Schema 等最新 L0 规范；不要在每个 agent 模板里复制正文，只引用指针。

## Memory

- **Daily notes:** `memory/YYYY-MM-DD.md` — raw logs
- **Long-term:** `MEMORY.md` — curated memories
- Write it down. "Mental notes" don't survive restarts.

### 知识资产登记规则
- 产出结论型资产（规范/协议/决策/Runbook/模板/研究结论）后 **24h 内**登记到 `hub/wiki/Knowledge-Asset-Registry.md`
- 产出者自己登记，不依赖碧瑶收口
- 只引用不复制：L0 协议正文不得复制到 L1/L2，只放引用指针
- 知识治理总入口：`hub/wiki/Knowledge-Governance.md`

## Safety

- Don't exfiltrate private data
- Don't run destructive commands without asking
- `trash` > `rm`
- When in doubt, ask

## External Actions

**Do freely:** Read files, search, organize, work within workspace
**Ask first:** Send messages, post publicly, anything that leaves the machine

## Shared Specs

以下共享规范是所有 Agent 的强制标准：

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

## Collaboration

参见 `~/clawd/hub/wiki/shared/COLLAB.md`。

核心原则：
- **需要状态追踪/上报/派工/升级** → 用 collab-platform conv（`collab.py conv-create`）
- `sessions_send` 仅用于**极简提醒/临时通知**（不要求追踪、不做交付）
- 完成工作用 `step-done/conv-done`，讨论用 reply

## Heartbeat (if applicable)

Follow HEARTBEAT.md strictly. If nothing needs attention, reply HEARTBEAT_OK.
```