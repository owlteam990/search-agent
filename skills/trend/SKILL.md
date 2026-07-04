---
name: trend
description: >-
  Trend Domain Lens：为 Summarize 提供趋势阶段判断框架（萌芽/增长/爆发/成熟/衰退）。
  由 Planner 注入 domain_lenses。
---

# Trend Domain Lens

## 定位

**Domain Lens** — Summarize 阶段判断关键词/主题的趋势阶段。

## 趋势阶段

| 阶段 | 信号 |
|------|------|
| 萌芽期 | 少数提及，无主流跟进 |
| 增长期 | 讨论量上升，多平台试点 |
| 爆发期 | 媒体密集、全行业跟进 |
| 成熟期 | 成为标配，差异化减弱 |
| 衰退期 | 关注度下降，替代方案出现 |

## 在 Pipeline 中的位置

| 阶段 | 作用 |
|------|------|
| Search | 搜索历史 trends 记录 + 近期新闻密度 |
| Read | 读行业 trends.md + 近期来源 |
| Summarize | 输出阶段判断 + 信号 + 置信度 |
| Report | 「趋势分析」章节 |

## Summarize 输出格式

```yaml
keyword: "Prediction Market"
industry: crypto
current_stage: 爆发期
previous_stage: 增长期
confidence: high  # high | medium | low
signals:
  - "Polymarket 交易量创新高"
  - "3+ CEX 上线 Prediction 产品"
evidence:
  - source: url
    date: YYYY-MM-DD
    note: "..."
recommendation: "关注合规边界与差异化玩法"
```

### 4. 更新

- 更新 `industries/{industry}/trends.md` 跟踪表
- 详细分析写入 `knowledge/summaries/trends/YYYY-MM-DD-{keyword}.md`

模板：[templates/trend-analysis-template.md](./templates/trend-analysis-template.md)

## Outputs

- 当前阶段 + 置信度
- 支撑信号列表
- 与历史对比
- 下一步关注
