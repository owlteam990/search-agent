---
name: search
description: >-
  行业研究 Search Skill：发现信息来源，不读正文。本地 rg 搜索 + 外部 URL 发现。
  Pipeline 第二步。网页发现后交给 Read Skill 用 kimi-webbridge 精读。
---

# Search Skill

## 定位

Pipeline **第二步**。只**发现来源**，不提取正文、不做分析。

输入：`tasks/running/{id}.workflow.yaml` → `search` 段  
输出：`source_list`（写入 workflow 或 `knowledge/references/{id}-sources.yaml`）

## When to Use

- Workflow `status.phase: search`
- Planner / Evaluate replan 之后

## Workflow

### 1. 读 Workflow

```bash
cat tasks/running/{id}.workflow.yaml
```

### 2. 本地搜索

```bash
rg "{keyword}" {path} -l --max-count 20
rg "{keyword}" {path} -n --max-count 30
```

对每个 keyword × path 组合执行，去重合并。

### 3. 外部 URL 发现

**只发现 URL，不读页面**（读正文交给 Read Skill）。

| 场景 | 工具 |
|------|------|
| 广泛关键词、无 URL | Web Search / Firecrawl |
| 已有 URL 列表 | 直接加入 source_list |
| GitHub | GitHub MCP search |

网页读取优先级见 [_shared/web-query-priority.md](../_shared/web-query-priority.md) — **Search 阶段不用 webbridge**。

### 4. 加载 Domain Lens 搜索提示

若 workflow 含 `domain_lenses`，读取对应 Skill 的搜索关键词补充：

| Lens | 额外关键词来源 |
|------|---------------|
| crypto | [../crypto/SKILL.md](../crypto/SKILL.md) |
| competitor | [../competitor/SKILL.md](../competitor/SKILL.md) |
| trend | [../trend/SKILL.md](../trend/SKILL.md) |
| opportunity | [../opportunity/SKILL.md](../opportunity/SKILL.md) |

### 5. 输出 source_list

```yaml
sources:
  - id: src-001
    type: local          # local | web | github
    path: industries/crypto/gamification.md
    relevance: high
    reason: "含游戏化模块定义"

  - id: src-002
    type: web
    url: https://www.binance.com/en/blog/...
    relevance: high
    reason: "Binance 游戏化公告"
    status: pending_read   # Read Skill 标记为 read

  - id: src-003
    type: github
    url: https://github.com/...
    relevance: medium
    reason: "相关开源项目"
    status: pending_read
```

写入 `knowledge/references/{workflow-id}-sources.yaml`。

### 6. 更新 Workflow

```yaml
status:
  phase: read
  source_count: 8
```

## 质量要求

- 每条来源必须有 `relevance` + `reason`
- 去重（同 URL / 同文件只保留一条）
- 按 relevance 排序，Read 阶段优先 high

## 下一步

→ [Read Skill](../read/SKILL.md)
