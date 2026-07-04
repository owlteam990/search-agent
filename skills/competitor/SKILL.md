---
name: competitor
description: >-
  Competitor Domain Lens：为 Summarize 提供竞品对比框架与功能矩阵模板。
  由 Planner 注入 domain_lenses。网页读取优先 kimi-webbridge。
---

# Competitor Domain Lens

## 定位

**Domain Lens** — Summarize 阶段生成竞品对比矩阵与策略解读。

Planner 在用户意图含「竞品/对比」时注入 `domain_lenses: [competitor]`。

## 默认竞品（crypto）

见 [industries/crypto/competitors.md](../../industries/crypto/competitors.md)

Tier 1: Binance, OKX, Bybit, Coinbase  
Tier 2: Bitget, Gate, MEXC, KuCoin

## 在 Pipeline 中的位置

| 阶段 | 作用 |
|------|------|
| Search | 追加竞品名关键词 + 官网 URL 模式 |
| Read | kimi-webbridge 读竞品公告/产品页 |
| Summarize | 输出功能矩阵、运营动作、策略解读 |
| Report | 整合为报告「竞品动态」章节 |

## Search 阶段

```bash
rg "{competitor}" industries/crypto/ knowledge/ reports/
```

### Read 阶段（官网/公告）

网页查询**优先 kimi-webbridge**，见 [_shared/web-query-priority.md](../_shared/web-query-priority.md)。

### Summarize 阶段

| 维度 | 说明 |
|------|------|
| 功能变化 | 新模块、下线、改版 |
| 运营动作 | 活动、费率、奖励 |
| 商业策略 | 获客/留存/变现意图 |
| 可借鉴点 | 值得参考的设计 |
| 风险提示 | 合规、用户预期 |

模板：[templates/competitor-report-template.md](./templates/competitor-report-template.md)

## 功能对比矩阵示例

| 功能 | Binance | OKX | Bybit | Bitget |
|------|---------|-----|-------|--------|
| Copy Trading | ✓ | ✓ | ✓ | ✓ 重点 |
| Prediction | 部分 | ✓ | - | - |
| 保护金 | ✓ | ✓ | ✓ | ✓ |
