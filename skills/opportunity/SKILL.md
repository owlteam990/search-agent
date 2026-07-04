---
name: opportunity
description: >-
  Opportunity Domain Lens：为 Summarize 提供商业机会识别与优先级框架。
  由 Planner 注入 domain_lenses。
---

# Opportunity Domain Lens

## 定位

**Domain Lens** — Summarize 阶段从趋势空白和竞品差异中识别机会。

Planner 在用户意图含「机会/切入点/空白」时注入，常与 `trend` + `competitor` 组合。

## 在 Pipeline 中的位置

Summarize 输出机会卡片 → Report 写入「商业机会」章节。

## 机会识别框架

| 来源 | 问题 |
|------|------|
| 趋势早期 | 什么需求即将爆发但供给不足？ |
| 竞品空白 | 哪些功能 Tier1 未覆盖或做得差？ |
| 用户痛点 | 留存/转化卡在哪？ |
| 技术变化 | 新链/新协议带来什么可能？ |

## 机会卡片格式

```yaml
name: "智能跟单 + 保护金组合"
target_user: "新手合约用户"
pain_point: "跟单亏损信心不足"
product_form: "带单者筛选 + 首月保护金"
business_value: "提升首充与跟单转化"
implementation_difficulty: medium  # low | medium | high
priority: P1  # P0 | P1 | P2
evidence: ["竞品 A 已验证", "趋势处于增长期"]
risks: ["补贴成本", "滥用风控"]
```

## 优先级

P0 = 高价值 + 低难度 + 趋势窗口  
P1 = 高价值但需投入  
P2 = 探索性

模板：[templates/opportunity-card-template.md](./templates/opportunity-card-template.md)
