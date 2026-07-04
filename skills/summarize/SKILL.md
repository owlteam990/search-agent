---
name: summarize
description: >-
  行业研究 Summarize Skill：综合 raw 笔记，交叉验证，回答研究问题。
  Pipeline 第四步。只综合，不搜索、不写最终报告。
---

# Summarize Skill

## 定位

Pipeline **第四步**。读取 `knowledge/raw/`，输出结构化 synthesis。

输入：Workflow questions + raw 笔记  
输出：`knowledge/summaries/{workflow-id}-synthesis.md`

## When to Use

- Workflow `status.phase: summarize`

## Workflow

### 1. 收集输入

```bash
cat tasks/running/{id}.workflow.yaml          # questions, domain_lenses
cat knowledge/references/{id}-sources.yaml    # 来源清单
ls knowledge/raw/*{source-id}*                # 本次读取的 raw 笔记
```

### 2. 按问题组织

对每个 `questions` 条目：

- 列出支撑证据（来源 ID + 摘录要点）
- 标注置信度：high / medium / low
- 标注 gaps（无证据的部分）

### 3. 交叉验证

- 多源一致 → 提升置信度
- 多源矛盾 → 记录矛盾点与可能原因

### 4. 应用 Domain Lens

若 workflow 含 `domain_lenses`，读取对应 Skill 的分析框架，追加专门章节：

| Lens | 追加章节 |
|------|----------|
| competitor | 功能对比矩阵、运营动作 |
| trend | 趋势阶段判断 |
| opportunity | 机会卡片 |
| crypto | 产品模块与指标语境 |

Lens 入口：`skills/{lens}/SKILL.md` + 各 Lens 的 templates/

### 5. 输出 synthesis

模板：[templates/synthesis-template.md](./templates/synthesis-template.md)

写入 `knowledge/summaries/{workflow-id}-synthesis.md`

### 6. 更新 Workflow

```yaml
status:
  phase: evaluate
```

## 原则

- 每个结论必须引用 source_id
- 区分**事实**（有来源）与**推断**（Agent 分析）
- 不遗漏 workflow questions 中的任何一条

## 下一步

→ [Evaluate Skill](../evaluate/SKILL.md)
