---
name: crypto
description: >-
  Crypto Domain Lens：为 Pipeline Summarize 阶段提供交易所产品模块、指标、竞品语境。
  由 Planner 注入 workflow.domain_lenses，不独立执行流水线。
---

# Crypto Domain Lens

## 定位

**Domain Lens** — 在 Summarize 阶段注入 Crypto 行业分析框架，不由用户直接调用。

Planner 在 `industry=crypto` 时注入 `domain_lenses: [crypto]`。

## 行业上下文（Summarize 必读）

| 文件 | 内容 |
|------|------|
| [overview.md](../../industries/crypto/overview.md) | 行业概览 |
| [competitors.md](../../industries/crypto/competitors.md) | 竞品分层 |
| [product-modules.md](../../industries/crypto/product-modules.md) | 产品模块 |
| [metrics.md](../../industries/crypto/metrics.md) | 关键指标 |
| [gamification.md](../../industries/crypto/gamification.md) | 游戏化 |
| [trends.md](../../industries/crypto/trends.md) | 趋势跟踪 |

## 产品模块词汇

```
Trading: Spot, Futures, Margin, Copy Trading
Growth: Referral, Rewards, Trading Competition, First Deposit, Loss Protection
Gamification: Points, Missions, Badges, Lucky Draw, Prediction, GameFi
Earn: Staking, Launchpad, Launchpool, VIP
```

## 分析指标

引用 [metrics.md](../../industries/crypto/metrics.md)：

- 注册转化率、首充率、净充值、留存
- 跟单使用率、合约使用率、活动参与率、沉淀资金

## 竞品快捷参考

分析具体平台时：

```bash
rg "Binance|OKX|Bybit" industries/crypto/ knowledge/ reports/
```

## 合规提醒

- 区分不同司法辖区（美国、欧盟、亚洲）
- 预测市场、杠杆产品需标注监管风险
- 不给出投资建议

## 在 Pipeline 中的位置

```
Planner（注入 crypto lens）
  → Search（补充 crypto 关键词）
  → Read
  → Summarize（应用本 Lens 框架）← 此处使用
  → Evaluate → Report
```

## Search 阶段补充关键词

```
Gamification, Copy Trading, Prediction, Launchpad, 首充, 保护金, CEX, exchange
paths: industries/crypto/, knowledge/
```

## Summarize 阶段输出章节

- 产品模块映射（topic 涉及的功能归类）
- 关键指标引用（如有数据）
- 合规提示（Prediction/杠杆等）