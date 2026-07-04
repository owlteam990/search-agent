# Pipeline 架构

行业研究 Skill 采用**固定流水线 + 可选 Domain Lens** 设计。

## 总览

```
User（用户任务）
    ↓
Planner（生成 Workflow YAML）
    ↓
Workflow 执行循环 ─────────────────────────┐
    ↓                                      │
Search（发现来源：本地 + 外部 URL）          │
    ↓                                      │
Read（提取内容：文件 + kimi-webbridge）      │
    ↓                                      │
Summarize（结构化摘要 + 交叉验证）           │
    ↓                                      │
Evaluate（信息是否足够？）                   │
    ↓                                      │
  sufficient? ──No──→ Planner（补充规划）───┘
    │
   Yes
    ↓
Report（Final Report → reports/）
```

## 两层 Skill

| 层级 | Skill | 职责 |
|------|-------|------|
| **入口** | `industry-research` | 启动流水线、读 index.md、写最终输出 |
| **流水线** | `planner` → `search` → `read` → `summarize` → `evaluate` → `report` | 通用研究流程 |
| **Domain Lens** | `crypto` / `competitor` / `trend` / `opportunity` | Planner 按任务注入的行业分析视角 |

## Workflow 文件

Planner 输出写入 `tasks/running/{task-id}.workflow.yaml`，Evaluate 不足时追加 `iteration` 并回到 Planner。

Schema 见 [workflow-schema.md](./workflow-schema.md)。

## 与旧 Skill 的关系

| 旧 Skill | 新定位 |
|----------|--------|
| `research` | 已拆分 → planner + search + read + summarize |
| `news` | 已拆分 → search（发现）+ read（精读） |
| `competitor` / `trend` / `opportunity` / `crypto` | **Domain Lens**，由 Planner 注入 workflow |
| `report` | 流水线最后一步 Final Report |

## 原则

1. **Planner 只规划，不执行** — 输出 Workflow YAML
2. **Search 只发现，不读正文** — 输出 source_list
3. **Read 只提取，不分析** — 输出 raw_notes → knowledge/raw/
4. **Summarize 只综合，不搜索** — 输出 synthesis → knowledge/summaries/
5. **Evaluate 只判断，不写作** — sufficient / replan
6. **Report 只写作，不采集** — 基于 synthesis 输出 Final Report
