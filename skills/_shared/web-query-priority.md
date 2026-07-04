# 网页查询工具优先级

行业研究涉及**打开 URL、读页面、抓官网/公告**时，按以下顺序选择工具。

## 优先级

| 优先级 | 工具 | 适用场景 |
|--------|------|----------|
| **1** | **kimi-webbridge** | 打开具体 URL、读页面正文、竞品官网/公告/博客、需登录态的页面、多页对比 |
| 2 | Firecrawl / Web Search MCP | kimi-webbridge 不可用，或仅需**广泛关键词搜索**、发现新 URL |
| 3 | GitHub MCP | 开源仓库、Release、Issue 动态 |

## kimi-webbridge 快速用法

> 完整说明见用户环境 Skill：`kimi-webbridge`（`~/.claude/skills/kimi-webbridge/SKILL.md`）

**任务开始时**：选定一个 `session` 名（如 `crypto-gamification-research`），全程复用。

```bash
# 1. 打开页面（首 tab 带 group_title）
curl -s -X POST http://127.0.0.1:10086/command \
  -H 'Content-Type: application/json' \
  -d '{"action":"navigate","args":{"url":"https://example.com/blog/announcement","newTab":true,"group_title":"Crypto 竞品调研"},"session":"crypto-gamification-research"}'

# 2. 读页面内容（优先 snapshot，用 @e 引用元素）
curl -s -X POST http://127.0.0.1:10086/command \
  -H 'Content-Type: application/json' \
  -d '{"action":"snapshot","args":{},"session":"crypto-gamification-research"}'
```

**典型流程**：`navigate` → `snapshot` 读正文 → 必要时 `screenshot` 存证 → 多页用 `newTab:true` + 同一 `session`。

**daemon 未启动时**（连接 refused）：

```bash
~/.kimi-webbridge/bin/kimi-webbridge start
```

仍失败则降级为 Firecrawl / Web Search MCP。

## 何时不用 kimi-webbridge

- 只有关键词、没有目标 URL → 先用 Web Search 发现链接，再对具体 URL 用 kimi-webbridge
- 纯 GitHub 仓库动态 → GitHub MCP
- 本地已有足够资料 → 仅 `rg`，无需上网

## 输出要求

- 标注 `source` URL 与访问日期
- 区分页面原文事实 vs Agent 推断
