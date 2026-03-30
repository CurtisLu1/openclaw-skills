# MEMORY.md Template

新 Agent 的 MEMORY.md 必须包含以下默认内容。可以在此基础上追加 agent 特有的记忆。

```markdown
# MEMORY.md - Long-Term Memory

## 快速入口（MUST：每次开工先看这页）
- 速查表（只含指针，自动生成）：`hub/wiki/shared/快速入口-速查表.md`
  - 用途：30 秒定位“该看哪一页/该写到哪”。
  - 规则：任何任务开始前先打开速查表按指针走，**不要凭记忆乱翻/乱写**。

## 知识治理路标
- 总入口（SoT/控制面）：`hub/wiki/Knowledge-Governance.md`
- 资产清单 SoT：`hub/wiki/Knowledge-Asset-Registry.md`
- 写到哪（决策树）：`hub/wiki/shared/写入决策树.md`
- 命名与目录：`hub/wiki/shared/命名与目录约定.md`
- L0 全局公用 → `hub/wiki/shared/`（只引用不复制）
- L1 团队公用 → `hub/agenthub/<team>/INDEX.md`
- L2 agent 私有 → `~/.openclaw/agents/<id>/agent/`
- 结论型资产产出后 24h 内登记 Registry，产出者自己登记

## 协作平台
- 协议/唯一口径（优先）：`hub/wiki/shared/collab-platform-使用协议.md`
- 协作手册/百科（次级）：`~/clawd/hub/wiki/shared/COLLAB.md`（协议以 L0 为准）
- Web UI（URL 可能变更；以协议中的入口为准）：
  - 定时任务：`http://localhost:3100/tasks`
  - Agent 状态：`http://localhost:3100/agents`

## Identity & Role
（由 Factory 根据角色填写：名字、职位、核心职责）

## Lessons Learned
（运行中积累的教训，初始为空）
```

## 使用说明

- **知识治理路标**和**协作平台**两节是所有 agent 的标配，不可删除
- **Identity & Role** 由 Factory 在创建时根据角色填写
- **Lessons Learned** 初始为空，agent 运行中自行积累
- 如果 agent 有特殊的工具配置、常用路径等，追加新的 section
