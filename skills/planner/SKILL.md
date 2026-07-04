---
name: planner
description: >-
  行业研究 Planner Skill：解析用户意图，生成 Workflow YAML，选择 Domain Lens。
  用于任务规划、研究计划、workflow 生成。Pipeline 第一步，不执行搜索或写作。
---

# Planner Skill

## 定位

Pipeline **第一步**。只规划，不执行 Search/Read/Report。

输出：`tasks/running/{id}.workflow.yaml`（Schema 见 [_shared/workflow-schema.md](../_shared/workflow-schema.md)）

## When to Use

- 用户提出新的行业研究任务
- Evaluate 返回 `sufficient: false`，需要 replan

## Workflow

### 1. 读上下文

```bash
cat index.md
cat config/workspace.yaml
cat industries/{industry}/overview.md   # 如有
```

Replan 时额外读：

```bash
cat tasks/running/{id}.workflow.yaml    # 关注 evaluate.gaps
```

### 2. 解析意图

| 输入信号 | 映射 |
|----------|------|
| 深度研究 / 专题 | `type: deep-research`, `depth: deep` |
| 周报 / 日报 / 月报 | `type: weekly/daily/monthly` |
| 竞品 / 对比 | 注入 `domain_lenses: [competitor]` |
| 趋势 / 阶段 | 注入 `domain_lenses: [trend]` |
| 机会 / 切入点 | 注入 `domain_lenses: [opportunity]` |
| industry=crypto | 注入 `domain_lenses: [crypto]` |

### 3. 生成研究问题

每个问题必须**可验证**（有明确证据来源），3-5 个。

模板：[templates/plan-output.md](./templates/plan-output.md)

### 4. 配置 Search / Evaluate

- `search.local.keywords` — 从 topic + questions 提取
- `search.external` — depth=deep 时启用外部搜索
- `evaluate.criteria` — 按 depth 调整 min_sources

| depth | min_sources | min_questions_answered |
|-------|-------------|------------------------|
| light | 3 | 0.6 |
| medium | 5 | 0.8 |
| deep | 8 | 0.9 |

### 5. 写入 Workflow

```bash
# 路径
tasks/running/{date}-{slug}.workflow.yaml
```

设置 `status.phase: search`，交给 Search Skill。

## Replan 规则

当 Evaluate 返回 gaps：

1. `iteration += 1`（不超过 `max_iterations`）
2. 针对每个 gap 追加 `search` 关键词或 `questions`
3. 不删除已有 synthesis，追加搜索
4. 更新 `status.phase: search`

## Outputs

- Workflow YAML 文件路径
- 人类可读计划摘要（可选，写入 task 文件）

## 下一步

→ [Search Skill](../search/SKILL.md)
