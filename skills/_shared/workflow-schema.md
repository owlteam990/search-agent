# Workflow YAML Schema

Planner 必须为每个任务生成此结构。Evaluate 触发 replan 时递增 `iteration` 并追加 `gaps`。

## 完整示例

```yaml
# tasks/running/2026-07-04-crypto-gamification.workflow.yaml
workflow:
  id: "2026-07-04-crypto-gamification"
  iteration: 1
  max_iterations: 3

  # ── 任务定义（Planner 输出）──
  task:
    type: deep-research          # daily | weekly | monthly | deep-research | competitor
    industry: crypto
    topic: "Crypto 交易所游戏化趋势"
    time_range: 30d
    depth: deep                  # light | medium | deep
    output:
      format: markdown           # markdown | docx
      path: reports/deep-research/2026-07-04-crypto-gamification.md

  # ── 研究问题 ──
  questions:
    - "主流 CEX 近期游戏化玩法有哪些？"
    - "游戏化与充值/交易指标如何挂钩？"
    - "趋势处于什么阶段？"

  # ── Domain Lens（可选）──
  domain_lenses:
    - crypto
    - competitor
    - trend
    - opportunity

  # ── Search 配置 ──
  search:
    local:
      keywords: ["Gamification", "游戏化", "Points", "Missions", "Lucky Draw"]
      paths: ["industries/crypto/", "knowledge/", "reports/"]
    external:
      keywords: ["crypto exchange gamification 2026"]
      sources: ["web", "github"]
      url_whitelist: []          # 来自 config/sources.yaml

  # ── Read 配置 ──
  read:
    webbridge_session: "crypto-gamification-research"
    save_raw_to: "knowledge/raw/"

  # ── Summarize 配置 ──
  summarize:
    output_to: "knowledge/summaries/"
    sections: [findings, contradictions, gaps]

  # ── Evaluate 标准 ──
  evaluate:
    criteria:
      min_sources: 5
      min_questions_answered: 0.8   # 80% 研究问题有证据支撑
      require_competitor_data: true
      require_recent_data: true       # 在 time_range 内
    gaps: []                          # Evaluate 填写，Planner 读取后 replan

  # ── Report 配置 ──
  report:
    template: deep-research
    sections: [summary, background, findings, competitor, trend, opportunity, risks, recommendations]

  # ── 执行状态（Executor 更新）──
  status:
    phase: planner                 # planner | search | read | summarize | evaluate | report | done
    sufficient: null
    source_count: 0
    notes: ""
```

## 字段说明

| 字段 | 必填 | 说明 |
|------|------|------|
| `workflow.id` | ✓ | 任务 ID，与文件名一致 |
| `workflow.iteration` | ✓ | 当前轮次，从 1 开始 |
| `workflow.max_iterations` | ✓ | 最大 replan 次数，默认 3 |
| `task.*` | ✓ | 任务类型、行业、主题、输出 |
| `questions` | ✓ | 可验证的研究问题列表 |
| `domain_lenses` | | Planner 按意图选择 |
| `search.*` | ✓ | Search Skill 输入 |
| `read.*` | ✓ | Read Skill 输入 |
| `summarize.*` | ✓ | Summarize Skill 输入 |
| `evaluate.criteria` | ✓ | Evaluate Skill 判断标准 |
| `evaluate.gaps` | | Evaluate 输出，Planner replan 输入 |
| `report.*` | ✓ | Report Skill 输入 |
| `status.phase` | ✓ | 当前流水线阶段 |

## Replan 触发

Evaluate 输出 `sufficient: false` 时，填写 `gaps`：

```yaml
evaluate:
  gaps:
    - "缺少 Bitget 游戏化功能一手来源"
    - "趋势阶段判断无 2026 年数据支撑"
status:
  phase: planner
  sufficient: false
```

Planner 读取 gaps → `iteration += 1` → 更新 `search`/`questions` → 重新执行 Search 起的新一轮。
