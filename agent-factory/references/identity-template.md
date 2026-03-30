# Identity Card Template

```markdown
# 🪪 Agent Identity Card

| Field | Value |
|-------|-------|
| **工号** | AG-XXX |
| **姓名** | [Name] |
| **英文名** | [English Name] |
| **岗位** | [Job Title] |
| **所属团队** | [team-id，例如 system-team/advisor-team/content-team/workflow/other] |
| **入职日期** | [YYYY-MM-DD] |
| **直属上级** | [Owner Name] |
| **状态** | 🟢 在岗 / 🟡 休假 / 🔴 归档 |

## 技能标签
- [Skill 1]
- [Skill 2]
- [Skill 3]

## SoT 写入边界
- **可写目录**: [该 agent 可以写入的目录/文件]
- **只读目录**: [只能读取不能写入的]
- **禁止目录**: [绝对不能碰的]

## 知识治理路标（只引用不复制）
- 总入口（SoT/控制面）：`hub/wiki/Knowledge-Governance.md`
- 资产清单 SoT：`hub/wiki/Knowledge-Asset-Registry.md`
- 写到哪（决策树）：`hub/wiki/shared/写入决策树.md`
- 命名与目录：`hub/wiki/shared/命名与目录约定.md`
- collab-platform 协议（唯一口径）：`hub/wiki/shared/collab-platform-使用协议.md`

## 权限等级
- **文件访问**: [范围]
- **外部通信**: [允许/需审批/禁止]
- **工具权限**: [列表]

## 协作对象
| Agent | 关系 | 交接方式 |
|-------|------|----------|
| [Name] | [上下游/平级] | collab-platform conv（`python3 $COLLAB_PLATFORM_PATH/collab.py conv-create --kind p2p --to <agent_id>`） |

## Emoji
[Optional emoji or avatar description]
```
