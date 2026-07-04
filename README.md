# Search Agent — 行业研究工具合集

File First 工作区 + **Pipeline Skills**，可直接在 Cursor / Claude Code 使用。

## Pipeline 架构

```
User
  ↓
Planner ──→ Workflow YAML (tasks/running/)
  ↓
Search  ──→ 来源清单 (knowledge/references/)
  ↓
Read    ──→ 原始笔记 (knowledge/raw/)     ← kimi-webbridge 优先
  ↓
Summarize → 综合摘要 (knowledge/summaries/)
  ↓
Evaluate ── 足够? ──No──→ Planner (replan, max 3 轮)
  │              │
 Yes             │
  ↓              │
Report ──→ Final Report (reports/)
```

## 快速开始

```bash
./scripts/install-skills.sh cursor   # 或 claude / all
```

对话示例：

```
用 industry-research 分析存储行业竞争格局，输出深度报告
```

## Skill 分层

### Pipeline（核心流水线）

| Skill | 阶段 | 职责 |
|-------|------|------|
| `industry-research` | 入口 | 驱动整条流水线 |
| `planner` | 1 | 生成 Workflow YAML |
| `search` | 2 | 发现来源（不读正文） |
| `read` | 3 | 提取内容 |
| `summarize` | 4 | 综合 + Domain Lens |
| `evaluate` | 5 | 质量门控 / replan |
| `report` | 6 | Final Report |

### Domain Lens（Planner 按需注入）

| Lens | 场景 |
|------|------|
| `crypto` | Crypto 行业语境 |
| `competitor` | 竞品对比 |
| `trend` | 趋势阶段 |
| `opportunity` | 商业机会 |

### 已废弃

`research`、`news` → 已拆入 Pipeline，保留文件仅作参考。

## 目录结构

```
search-agent/
├── skills/
│   ├── industry-research/   # 入口
│   ├── planner/ search/ read/ summarize/ evaluate/ report/
│   ├── crypto/ competitor/ trend/ opportunity/  # Domain Lens
│   └── _shared/             # 架构 + workflow schema
├── tasks/running/           # Workflow YAML
├── knowledge/
│   ├── references/          # 来源清单
│   ├── raw/                 # Read 输出
│   └── summaries/           # Summarize 输出
└── reports/                 # Final Report
```

## 文档

- [Pipeline 架构](./skills/_shared/pipeline-architecture.md)
- [Workflow Schema](./skills/_shared/workflow-schema.md)
- [工具合集交付说明](./docs/工具合集交付说明.md)
