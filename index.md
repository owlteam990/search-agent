# Search Agent Index

> File First 行业研究工作区入口。Agent 执行任务前先读此文件。

## Pipeline 入口

**[industry-research](./skills/industry-research/SKILL.md)** — 唯一入口，驱动以下流水线：

```
Planner → Search → Read → Summarize → Evaluate → Report
                              ↑ insufficient ↓
                           Planner (replan)
```

架构说明：[pipeline-architecture.md](./skills/_shared/pipeline-architecture.md)

## Pipeline Skills

| 阶段 | Skill | 职责 |
|------|-------|------|
| 入口 | [industry-research](./skills/industry-research/SKILL.md) | 驱动流水线 |
| 1 | [planner](./skills/planner/SKILL.md) | 生成 Workflow YAML |
| 2 | [search](./skills/search/SKILL.md) | 发现来源 |
| 3 | [read](./skills/read/SKILL.md) | 提取内容（kimi-webbridge 优先） |
| 4 | [summarize](./skills/summarize/SKILL.md) | 综合 + Domain Lens |
| 5 | [evaluate](./skills/evaluate/SKILL.md) | 质量门控 / replan |
| 6 | [report](./skills/report/SKILL.md) | Final Report |

## Domain Lens（Planner 注入）

| Lens | 用途 |
|------|------|
| [crypto](./skills/crypto/SKILL.md) | Crypto 行业语境 |
| [competitor](./skills/competitor/SKILL.md) | 竞品对比 |
| [trend](./skills/trend/SKILL.md) | 趋势阶段 |
| [opportunity](./skills/opportunity/SKILL.md) | 商业机会 |

## Industries

- [Crypto Exchange](./industries/crypto/overview.md)
- [竞品列表](./industries/crypto/competitors.md)
- [产品模块](./industries/crypto/product-modules.md)
- [趋势跟踪](./industries/crypto/trends.md)
- [游戏化](./industries/crypto/gamification.md)

## Knowledge

- [原始资料](./knowledge/raw/)
- [清洗后](./knowledge/cleaned/)
- [摘要 / Synthesis](./knowledge/summaries/)
- [来源清单](./knowledge/references/)

## Reports

- [日报](./reports/daily/)
- [周报](./reports/weekly/)
- [月报](./reports/monthly/)
- [深度研究](./reports/deep-research/)

## Tasks / Workflow

- [待处理](./tasks/pending/)
- [进行中 / Workflow YAML](./tasks/running/)
- [已完成](./tasks/done/)

## Tags

`#crypto` `#exchange` `#copy-trading` `#prediction` `#gamefi` `#competitor-analysis`

## Last Updated

2026-07-04 — Pipeline 架构重构
