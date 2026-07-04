---
name: report
description: >-
  行业研究 Final Report Skill：基于 synthesis 生成最终报告。
  Pipeline 最后一步。只写作，不采集。支持日报/周报/月报/深度研究。
---

# Report Skill（Final Report）

## 定位

Pipeline **最后一步** — Final Report。

输入：`knowledge/summaries/{id}-synthesis.md` + Workflow `report` 段  
输出：`reports/{type}/{date}-{slug}.md`（+ 可选 docx）

**不采集、不搜索** — 素材必须来自 Summarize 输出。

## When to Use

- Workflow `status.phase: report`
- Evaluate `sufficient: true`（或达 max_iterations 强制输出）

## Workflow

### 1. 读输入

```bash
cat tasks/running/{id}.workflow.yaml
cat knowledge/summaries/{id}-synthesis.md
```

### 2. 选择模板

| type | 模板 |
|------|------|
| daily | [templates/daily-template.md](./templates/daily-template.md) |
| weekly | [templates/weekly-template.md](./templates/weekly-template.md) |
| monthly | [templates/monthly-template.md](./templates/monthly-template.md) |
| deep-research | [templates/deep-research-template.md](./templates/deep-research-template.md) |

workflow `report.template` 决定使用哪个。

### 3. 写作原则

- 所有结论可追溯到 synthesis 中的 source_id
- synthesis 中的 gaps 写入「局限性」章节
- Domain Lens 章节直接整合（竞品矩阵、趋势阶段、机会卡片）
- Evaluate 强制输出时，标题加注「⚠️ 信息不完整」

### 4. 写入

路径来自 `task.output.path`，默认：

```
reports/{type}/YYYY-MM-DD-{industry}-{slug}.md
```

### 5. 收尾

```yaml
status:
  phase: done
  sufficient: true
```

- 移动 workflow → `tasks/done/`
- 更新 [index.md](../../index.md) Last Updated
- 用户要求 docx → pandoc 转换

## 导出

| 格式 | 方法 |
|------|------|
| Markdown | 默认 |
| Docx | pandoc MCP / CLI |
| PDF | pandoc + PDF engine |

## Outputs

Final Report 文件路径
