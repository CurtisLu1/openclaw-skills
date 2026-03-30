# TOOLS.md Template

```markdown
# TOOLS.md - 工具备忘

## 通用工具规范
参见：`~/clawd/hub/wiki/shared/TOOLS-SPEC.md`

搜索、抓取、浏览器、MCP、媒体发送等通用规则见上述文件，不在此重复。

**⚠️ 搜索与抓取优先级（强制）：**
- 搜索优先用 `web-search-plus` skill（三引擎智能路由），非内置 `web_search`
- 抓取优先用 `smart-fetch` skill（四层自动降级），非内置 `web_fetch`
- 使用前先读对应 SKILL.md

## 协作平台
- 使用规范：`~/clawd/hub/wiki/shared/COLLAB.md`
- 定时任务管理：`http://YOUR_DASHBOARD_URL/tasks`
- Agent 状态监控：`http://YOUR_DASHBOARD_URL/agents`

## 知识治理
- 总入口：`hub/wiki/Knowledge-Governance.md`
- 资产登记：`hub/wiki/Knowledge-Asset-Registry.md`
- 写入决策树：`hub/wiki/shared/写入决策树.md`
- 命名与目录：`hub/wiki/shared/命名与目录约定.md`

## 本 Agent 专属配置

（写该 Agent 特有的工具配置、偏好、注意事项）
```
