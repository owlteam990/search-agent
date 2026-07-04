---
name: read
description: >-
  行业研究 Read Skill：从来源提取正文。本地读文件 + kimi-webbridge 读网页。
  Pipeline 第三步。只提取，不分析、不写作。
---

# Read Skill

## 定位

Pipeline **第三步**。从 source_list **提取原始内容**，写入 `knowledge/raw/`。

输入：`knowledge/references/{id}-sources.yaml`  
输出：每条来源一份 raw 笔记 + 更新 source `status: read`

## When to Use

- Workflow `status.phase: read`

## Workflow

### 1. 读来源清单

```bash
cat knowledge/references/{workflow-id}-sources.yaml
```

按 `relevance: high` 优先处理。

### 2. 按类型提取

| type | 方法 |
|------|------|
| `local` | Read 工具 / `cat` 读文件，摘录与 questions 相关段落 |
| `web` | **kimi-webbridge**：`navigate` → `snapshot`；见 [_shared/web-query-priority.md](../_shared/web-query-priority.md) |
| `github` | GitHub MCP 或 webbridge 打开 README/Release |

**webbridge session**：使用 workflow 中 `read.webbridge_session`，全程同一 session。

```bash
curl -s -X POST http://127.0.0.1:10086/command \
  -H 'Content-Type: application/json' \
  -d '{"action":"navigate","args":{"url":"{url}","newTab":true,"group_title":"{topic}"},"session":"{session}"}'

curl -s -X POST http://127.0.0.1:10086/command \
  -H 'Content-Type: application/json' \
  -d '{"action":"snapshot","args":{},"session":"{session}"}'
```

daemon 未启动：`~/.kimi-webbridge/bin/kimi-webbridge start`，失败则 Firecrawl 降级。

### 3. 写入 raw 笔记

路径：`knowledge/raw/{date}-{source-id}-{slug}.md`

模板：[templates/raw-note-template.md](./templates/raw-note-template.md)

### 4. 更新来源状态

```yaml
- id: src-002
  status: read
  raw_path: knowledge/raw/2026-07-04-src-002-binance-gamification.md
  read_at: 2026-07-04
```

### 5. 更新 Workflow

```yaml
status:
  phase: summarize
```

## 原则

- **只摘录，不推断** — 分析留给 Summarize
- 标注原文 vs 引用
- 网页必须记录访问 URL 和日期
- 失败来源标记 `status: failed` + 原因，不阻塞流水线

## 下一步

→ [Summarize Skill](../summarize/SKILL.md)
