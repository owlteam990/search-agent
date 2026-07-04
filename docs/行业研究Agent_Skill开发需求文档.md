# 行业研究 Agent + Skill 开发需求文档

> 版本：V1.1  
> 架构方向：File First / 无数据库 / grep 搜索 / Agent + Skill 插件化  
> **交付形态**：工具合集（Skills + 工作区），直接在 Cursor / Claude Code 使用，**不开发独立系统**

> 实际交付说明见 [工具合集交付说明.md](./工具合集交付说明.md)

---

## 0. 交付范围（V1.1 澄清）

**本仓库交付**：

- File First 工作区（`index.md`、`industries/`、`knowledge/`、`reports/`）
- 8 个 Skill（`industry-research` 主控 + 7 个子 Skill）
- Prompts、报告模板、行业模板（crypto）
- 配置文件 + Skills 安装脚本

**本仓库不交付**：

- Python Agent Runtime（Planner / Router / Executor）
- CLI（`search-agent init` 等）
- 数据库、向量库、后台采集服务

Cursor / Claude Code Agent 即 Runtime；Skill 文件即工作流；`rg` 即搜索。

---

## 1. 项目背景

行业研究需要持续跟踪新闻、竞品、产品变化、融资、社区讨论、Github、论文和官方公告。传统方式依赖人工搜索和手动整理，效率低，难以沉淀长期知识。

本项目目标是开发一个 **行业研究 Agent Platform**，通过文件系统作为知识库，以 `index.md` 作为主索引，通过 `grep / rg` 完成搜索，再由 Agent 调用不同 Skill 完成研究、分析和报告生成。

---

## 2. 项目目标

打造一个不依赖数据库的行业研究 Agent，支持：

- 行业信息整理
- 文档索引
- 本地知识搜索
- 竞品分析
- 趋势分析
- 商业机会发现
- 自动生成日报、周报、月报、专题报告
- 通过 Skill 扩展能力
- 后续可升级到 RAG、向量数据库、MCP 工具体系

---

## 3. 核心设计原则

### 3.1 File First

所有知识、任务、报告、Skill、行业模板都以 Markdown 文件形式存在。

优点：

- 简单
- 可读
- 可版本管理
- 可直接 grep
- 方便人工编辑
- 不依赖数据库
- 适合 MVP 快速落地

---

### 3.2 index.md 作为统一入口

系统不使用数据库索引，而是使用一个主索引文件：

```text
index.md
```

它负责记录：

- 行业列表
- Skill 列表
- 知识库入口
- 报告入口
- 任务入口
- 标签体系
- 重要文档链接
- 最近更新时间

---

### 3.3 grep / rg 作为搜索引擎

MVP 阶段不接 Elasticsearch、不接向量数据库。

搜索使用：

```bash
grep
rg
find
cat
sed
awk
```

推荐使用：

```bash
rg "关键词" .
rg "Binance" industries/crypto
rg "Prediction" knowledge/
rg "AI Agent" reports/
```

---

### 3.4 Skill 插件化

每个 Skill 是一个独立目录，包含：

```text
SKILL.md
prompts/
templates/
examples/
scripts/
```

Agent 根据任务意图选择对应 Skill。

---

## 4. 总体架构

```text
Industry Research Agent Platform

├── Workspace
│   ├── index.md
│   ├── industries/
│   ├── knowledge/
│   ├── reports/
│   ├── tasks/
│   └── skills/
│
├── Agent Runtime
│   ├── Planner
│   ├── Skill Router
│   ├── Executor
│   ├── Memory Reader
│   └── Report Writer
│
├── Skills
│   ├── research
│   ├── news
│   ├── trend
│   ├── competitor
│   ├── opportunity
│   ├── report
│   └── crypto
│
└── Tools
    ├── grep / rg
    ├── file reader
    ├── web search
    ├── github search
    ├── rss reader
    └── export tool
```

---

## 5. 推荐项目目录

```text
search-agent/
├── README.md
├── index.md
├── config/
│   ├── workspace.yaml
│   ├── sources.yaml
│   ├── agents.yaml
│   └── skills.yaml
│
├── industries/
│   └── crypto/
│       ├── overview.md
│       ├── competitors.md
│       ├── product-modules.md
│       ├── metrics.md
│       ├── trends.md
│       ├── reports/
│       └── notes/
│
├── knowledge/
│   ├── raw/
│   ├── cleaned/
│   ├── summaries/
│   └── references/
│
├── reports/
│   ├── daily/
│   ├── weekly/
│   ├── monthly/
│   └── deep-research/
│
├── tasks/
│   ├── pending/
│   ├── running/
│   ├── done/
│   └── failed/
│
├── skills/
│   ├── research/
│   ├── news/
│   ├── trend/
│   ├── competitor/
│   ├── opportunity/
│   ├── report/
│   └── crypto/
│
├── prompts/
├── templates/
├── scripts/
└── outputs/
```

---

## 6. index.md 设计

`index.md` 是整个项目的导航入口。

示例：

```md
# Search Agent Index

## Industries

- [Crypto Exchange](./industries/crypto/overview.md)
- [AI Agent](./industries/ai/overview.md)

## Skills

- [Research Skill](./skills/research/SKILL.md)
- [Trend Skill](./skills/trend/SKILL.md)
- [Competitor Skill](./skills/competitor/SKILL.md)
- [Report Skill](./skills/report/SKILL.md)

## Knowledge

- [Raw Knowledge](./knowledge/raw/)
- [Cleaned Knowledge](./knowledge/cleaned/)
- [Summaries](./knowledge/summaries/)

## Reports

- [Daily Reports](./reports/daily/)
- [Weekly Reports](./reports/weekly/)
- [Deep Research](./reports/deep-research/)

## Tags

- #crypto
- #exchange
- #copy-trading
- #prediction
- #gamefi
- #ai-agent
- #competitor-analysis

## Last Updated

2026-07-04
```

---

## 7. Skill 系统设计

### 7.1 Skill 标准目录

```text
skills/research/
├── SKILL.md
├── prompts/
│   ├── research-plan.md
│   ├── source-summary.md
│   └── final-report.md
├── templates/
│   └── research-report-template.md
├── examples/
│   └── crypto-example.md
└── scripts/
    └── source_ranker.py
```

---

### 7.2 SKILL.md 标准格式

```md
# Skill: Research

## Description

用于对指定行业、公司、产品、趋势进行资料搜集、整理和分析。

## When to Use

当用户提出以下需求时使用：

- 行业研究
- 深度研究
- 资料汇总
- 竞品研究
- 趋势背景分析

## Inputs

- topic
- industry
- time_range
- keywords
- sources
- output_format

## Outputs

- research_plan
- source_list
- summary
- analysis
- report

## Tools

- rg
- grep
- file_read
- web_search
- github_search

## Workflow

1. 读取 index.md
2. 搜索相关行业文档
3. 搜索已有知识库
4. 判断信息是否足够
5. 不足时调用外部搜索
6. 汇总资料
7. 生成研究报告
```

---

## 8. 核心 Skills

### 8.1 Research Skill

作用：

- 生成研究计划
- 搜集资料
- 汇总信息
- 输出研究结论

输入：

```yaml
topic: Crypto Exchange Gamification
industry: crypto
time_range: 30d
depth: medium
```

输出：

```text
研究问题
资料来源
核心发现
分析结论
后续建议
```

---

### 8.2 News Skill

作用：

- 采集行业新闻
- 判断新闻重要性
- 过滤低价值内容

输出字段：

```text
title
source
date
url
summary
importance_score
tags
```

---

### 8.3 Trend Skill

作用：

- 判断关键词是否升温
- 分析历史变化
- 输出趋势阶段

趋势阶段：

```text
萌芽期
增长期
爆发期
成熟期
衰退期
```

---

### 8.4 Competitor Skill

作用：

- 分析竞品动态
- 对比产品功能
- 判断竞品策略

适用于：

- Binance
- OKX
- Bybit
- Bitget
- Gate
- Coinbase
- Robinhood
- Polymarket

输出：

```text
竞品变化
功能对比
运营动作
商业意图
可借鉴点
风险提示
```

---

### 8.5 Opportunity Skill

作用：

- 从趋势和竞品空白中发现机会

输出：

```text
机会名称
目标用户
用户痛点
产品形态
商业价值
落地难度
优先级
```

---

### 8.6 Report Skill

作用：

- 生成日报
- 周报
- 月报
- 专题报告
- 竞品分析报告

支持格式：

```text
Markdown
Docx
PDF
HTML
```

---

### 8.7 Crypto Skill

Crypto 行业专用 Skill。

包含：

```text
交易所
现货
合约
跟单
Earn
Launchpad
Prediction
GameFi
钱包
链上数据
交易赛
邀请裂变
保护金
首充奖励
```

分析指标：

```text
注册转化率
首充率
充值金额
提现率
净充值
留存率
交易频次
跟单使用率
合约使用率
活动参与率
沉淀资金
```

---

## 9. Agent Runtime 设计

### 9.1 Planner Agent

负责理解用户任务。

示例：

用户输入：

```text
分析最近 Crypto 交易所游戏化趋势
```

Planner 输出：

```yaml
task_type: industry_research
industry: crypto
topic: exchange gamification
skills:
  - research
  - competitor
  - trend
  - opportunity
  - report
output: markdown_report
```

---

### 9.2 Skill Router

负责选择 Skill。

规则示例：

```yaml
if task contains "趋势":
  use trend_skill

if task contains "竞品":
  use competitor_skill

if task contains "报告":
  use report_skill

if industry == "crypto":
  use crypto_skill
```

---

### 9.3 Executor

负责执行 Skill 工作流：

```text
读取 SKILL.md
读取 Prompt
调用工具
收集中间结果
生成最终输出
写入 reports/
```

---

## 10. 文件搜索机制

### 10.1 基础搜索

```bash
rg "关键词" .
```

### 10.2 限定行业搜索

```bash
rg "Prediction" industries/crypto/
```

### 10.3 搜索报告

```bash
rg "GameFi" reports/
```

### 10.4 搜索 Skill

```bash
rg "When to Use" skills/
```

### 10.5 搜索知识库

```bash
rg "Binance" knowledge/
```

---

## 11. 文档命名规范

### 11.1 行业文档

```text
industries/crypto/overview.md
industries/crypto/competitors.md
industries/crypto/product-modules.md
industries/crypto/trends.md
```

### 11.2 报告文档

```text
reports/weekly/2026-07-04-crypto-weekly-report.md
reports/deep-research/2026-07-04-crypto-gamification.md
```

### 11.3 任务文档

```text
tasks/pending/2026-07-04-task-crypto-gamification.md
tasks/done/2026-07-04-task-crypto-gamification.md
```

---

## 12. 报告模板

### 12.1 周报模板

```md
# {{industry}} 行业周报

## 1. 本周摘要

## 2. 重要事件

## 3. 竞品动态

## 4. 趋势分析

## 5. 商业机会

## 6. 风险提示

## 7. 下周关注
```

---

### 12.2 竞品分析模板

```md
# {{industry}} 竞品分析报告

## 1. 分析对象

## 2. 竞品列表

## 3. 功能变化

## 4. 运营动作

## 5. 商业策略

## 6. 差异化机会

## 7. 建议跟进事项
```

---

## 13. Crypto 行业 Workspace 示例

```text
industries/crypto/
├── overview.md
├── competitors.md
├── product-modules.md
├── user-growth.md
├── gamification.md
├── copy-trading.md
├── prediction-market.md
├── metrics.md
└── reports/
```

### 13.1 competitors.md

```md
# Crypto Exchange Competitors

## Tier 1

- Binance
- OKX
- Bybit
- Coinbase

## Tier 2

- Bitget
- Gate
- MEXC
- KuCoin

## 新兴平台

- Backpack
- Hyperliquid
- Polymarket
```

---

### 13.2 product-modules.md

```md
# Crypto Exchange Product Modules

## Trading

- Spot
- Futures
- Margin
- Copy Trading

## Growth

- Referral
- Rewards Center
- Trading Competition
- First Deposit Bonus
- Loss Protection

## Gamification

- Points
- Missions
- Badges
- Lucky Draw
- Prediction
- GameFi
```

---

## 14. MVP 开发范围

### Phase 1：文件框架

目标：

- 建立项目目录
- 建立 index.md
- 建立 skills 目录
- 建立 crypto 行业模板
- 支持 grep 搜索

交付：

```text
index.md
skills/
industries/crypto/
reports/
tasks/
```

---

### Phase 2：Agent Runtime

目标：

- 实现 Planner
- 实现 Skill Router
- 实现文件读取
- 实现 rg 搜索
- 实现 Markdown 报告生成

---

### Phase 3：核心 Skill

实现：

- Research Skill
- Competitor Skill
- Trend Skill
- Opportunity Skill
- Report Skill
- Crypto Skill

---

### Phase 4：自动采集

实现：

- RSS 采集
- Github 搜索
- 官网页面采集
- 新闻搜索
- 内容清洗
- 自动写入 knowledge/

---

### Phase 5：自动报告

实现：

- 日报
- 周报
- 专题报告
- 报告归档
- 报告索引更新

---

## 15. 开发任务拆分

### 15.1 CLI 命令

```bash
search-agent init
search-agent search "关键词"
search-agent research "主题"
search-agent report weekly crypto
search-agent skill list
search-agent skill run competitor
```

---

### 15.2 Python 模块

```text
src/
├── main.py
├── agent/
│   ├── planner.py
│   ├── router.py
│   ├── executor.py
│   └── context.py
├── skills/
│   ├── loader.py
│   ├── registry.py
│   └── runner.py
├── tools/
│   ├── grep_tool.py
│   ├── file_tool.py
│   ├── web_tool.py
│   └── export_tool.py
└── reports/
    └── writer.py
```

---

## 16. Skill Loader 设计

Skill Loader 负责读取：

```text
skills/{skill_name}/SKILL.md
skills/{skill_name}/prompts/
skills/{skill_name}/templates/
```

返回：

```python
{
    "name": "competitor",
    "description": "...",
    "when_to_use": "...",
    "inputs": [...],
    "outputs": [...],
    "workflow": [...]
}
```

---

## 17. grep Tool 设计

输入：

```python
{
    "query": "Prediction",
    "path": "industries/crypto",
    "limit": 20
}
```

输出：

```python
[
    {
        "file": "industries/crypto/product-modules.md",
        "line": 42,
        "content": "- Prediction"
    }
]
```

---

## 18. Report Writer 设计

输入：

```yaml
industry: crypto
type: weekly
title: Crypto Exchange Weekly Report
sections:
  - summary
  - competitor_updates
  - trend_analysis
  - opportunities
```

输出：

```text
reports/weekly/2026-07-04-crypto-weekly-report.md
```

---

## 19. 未来演进

### 19.1 RAG 升级

未来可以增加：

- embedding
- vector db
- semantic search
- chunk index

但不影响当前 File First 架构。

---

### 19.2 MCP 升级

未来可以把工具抽象成 MCP：

```text
filesystem-mcp
github-mcp
browser-mcp
rss-mcp
notion-mcp
```

---

### 19.3 多行业模板

支持：

```text
AI
Crypto
SaaS
Education
Healthcare
Finance
E-commerce
```

---

### 19.4 Skill Marketplace

未来可以实现 Skill 插件市场：

```text
skills/
├── official/
├── community/
└── private/
```

---

## 20. 总结

本系统第一版不追求复杂技术栈，而是优先完成：

```text
文件即知识
index.md 即索引
grep 即搜索
Skill 即能力
Agent 即调度
Markdown 即报告
```

这样的架构简单、可控、可扩展，适合快速开发 MVP。

后续再逐步升级：

```text
grep → semantic search
Markdown → knowledge graph
Skill → MCP tool
Agent → multi-agent workflow
File First → File + DB hybrid
```
