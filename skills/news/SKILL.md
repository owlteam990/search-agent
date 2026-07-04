---
name: news
description: >-
  [已废弃] 请使用 search（发现新闻 URL）+ read（kimi-webbridge 读正文）流水线。
---

# News Skill（已废弃）

> **已拆分进 Pipeline**，请勿直接调用。

| 旧职责 | 新 Skill |
|--------|----------|
| 发现新闻 | [search](../search/SKILL.md) — 外部 URL 发现 |
| 读新闻正文 | [read](../read/SKILL.md) — kimi-webbridge 优先 |
| 重要性评分 | [summarize](../summarize/SKILL.md) — 交叉验证 |
| 筛选阈值 | [evaluate](../evaluate/SKILL.md) — min_sources 等 |

入口：[industry-research](../industry-research/SKILL.md)

保留模板：[templates/news-item-template.md](./templates/news-item-template.md)
