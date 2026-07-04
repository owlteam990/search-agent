---
name: evaluate
description: >-
  行业研究 Evaluate Skill：判断信息是否足够支撑 Final Report。
  不足则触发 Planner replan。Pipeline 第五步，不写报告。
---

# Evaluate Skill

## 定位

Pipeline **第五步** — 质量门控。

输入：Workflow evaluate.criteria + synthesis  
输出：`sufficient: true/false` + gaps → 决定进入 Report 或回到 Planner

## When to Use

- Workflow `status.phase: evaluate`

## Workflow

### 1. 读输入

```bash
cat tasks/running/{id}.workflow.yaml
cat knowledge/summaries/{id}-synthesis.md
```

### 2. 逐项检查

| 标准 | 检查方法 |
|------|----------|
| `min_sources` | source_list 中 status=read 的数量 |
| `min_questions_answered` | synthesis 中每个 question 是否有 high/medium 置信度结论 |
| `require_competitor_data` | synthesis 竞品章节是否有 ≥2 个平台的一手来源 |
| `require_recent_data` | 来源日期是否在 time_range 内 |

### 3. 输出判定

**足够** (`sufficient: true`)：

```yaml
evaluate:
  gaps: []
status:
  phase: report
  sufficient: true
  notes: "8 来源，3/3 问题已回答，可进入 Final Report"
```

**不足** (`sufficient: false`)：

```yaml
evaluate:
  gaps:
    - "Q2 缺少交易指标数据，需搜索 Binance/OKX 官方数据"
    - "competitor 仅覆盖 2 个平台，需补充 Bitget"
status:
  phase: planner
  sufficient: false
  notes: "iteration 1/3，触发 replan"
```

### 4. Replan 决策

```
if sufficient == true:
    → Report Skill
elif iteration < max_iterations:
    → Planner Skill（iteration += 1）
else:
    → Report Skill（附带 gaps 警告，标注「信息不完整」）
```

### 5. 更新 Workflow 文件

写回 `tasks/running/{id}.workflow.yaml`。

## 判定原则

- **宁缺勿滥**：depth=deep 时标准从严
- gaps 必须**可执行**（Planner 能转化为 search 关键词）
- 不重复已成功读取的来源

## 下一步

| 结果 | 下一步 |
|------|--------|
| sufficient | → [Report Skill](../report/SKILL.md) |
| replan | → [Planner Skill](../planner/SKILL.md) |
