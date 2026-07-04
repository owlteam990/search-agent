---
name: industry-research
description: >-
  行业研究入口 Skill：驱动 Planner→Search→Read→Summarize→Evaluate→Report 流水线。
  用于行业研究、深度研究、竞品、趋势、机会、日报周报。网页读取优先 kimi-webbridge。
---

# Industry Research（入口 Skill）

## 定位

行业研究**唯一入口**。不直接执行搜索或写作，而是驱动 Pipeline。

架构详见 [_shared/pipeline-architecture.md](../_shared/pipeline-architecture.md)

## 流水线

```
User
  ↓
Planner ──→ tasks/running/{id}.workflow.yaml
  ↓
Search  ──→ knowledge/references/{id}-sources.yaml
  ↓
Read    ──→ knowledge/raw/
  ↓
Summarize → knowledge/summaries/{id}-synthesis.md
  ↓
Evaluate ── sufficient?
  │              │
  No             Yes
  ↓              ↓
Planner      Report → reports/（Final Report）
(replan)
```

## 启动

1. 读 [index.md](../../index.md) + [config/workspace.yaml](../../config/workspace.yaml)
2. 加载 [Planner](../planner/SKILL.md) → 生成 Workflow
3. 按 `status.phase` 依次执行 Pipeline Skill
4. Evaluate 循环直到 sufficient 或达 max_iterations
5. Report 输出 Final Report，更新 index.md

## Pipeline Skills

| 阶段 | Skill | 职责 |
|------|-------|------|
| 1 | [planner](../planner/SKILL.md) | 生成 Workflow YAML |
| 2 | [search](../search/SKILL.md) | 发现来源（不读正文） |
| 3 | [read](../read/SKILL.md) | 提取内容（kimi-webbridge 优先） |
| 4 | [summarize](../summarize/SKILL.md) | 综合 + Domain Lens |
| 5 | [evaluate](../evaluate/SKILL.md) | 质量门控 / replan |
| 6 | [report](../report/SKILL.md) | Final Report |

## Domain Lens（Planner 注入）

| Lens | Skill | 场景 |
|------|-------|------|
| crypto | [crypto](../crypto/SKILL.md) | Crypto 行业语境 |
| competitor | [competitor](../competitor/SKILL.md) | 竞品对比 |
| trend | [trend](../trend/SKILL.md) | 趋势阶段 |
| opportunity | [opportunity](../opportunity/SKILL.md) | 商业机会 |

Lens 在 **Summarize** 阶段应用分析框架，不单独跑流水线。

## 任务示例

**用户**：「分析 Crypto 交易所游戏化趋势，输出专题报告」

```yaml
# Planner 输出摘要
task:
  type: deep-research
  industry: crypto
  topic: "交易所游戏化趋势"
  depth: deep
domain_lenses: [crypto, competitor, trend, opportunity]
```

执行：Planner → Search → Read → Summarize → Evaluate → Report

Evaluate 若 gaps → Planner replan → Search → ... → Report

## 任务跟踪

- Workflow：`tasks/running/{id}.workflow.yaml`
- 完成后移至 `tasks/done/`
- 模板：[../report/templates/task-template.md](../report/templates/task-template.md)

## 质量要求

- 外部信息标注来源与日期
- 区分事实与推断
- 本地知识优先
- 中文输出（除非用户指定英文）
