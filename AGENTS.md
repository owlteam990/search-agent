# 行业研究 Agent 工作区

本仓库是 **File First 行业研究工具合集**，采用 **Pipeline + Domain Lens** 架构。

## Pipeline 架构

```
User
  ↓
Planner（生成 Workflow YAML）
  ↓
Search → Read → Summarize → Evaluate
                              ↓ insufficient
                           Planner (replan)
                              ↓ sufficient
                           Report（Final Report）
```

详见 [skills/_shared/pipeline-architecture.md](./skills/_shared/pipeline-architecture.md)

## 使用方式

1. 打开本仓库作为工作区
2. `./scripts/install-skills.sh cursor`（或 `claude`）
3. 对话：「用 industry-research 分析 XXX，输出专题报告」

Agent 自动执行 Planner → Search → Read → Summarize → Evaluate 循环，最终输出 Final Report。

## 核心原则

- **Planner 只规划**，输出 `tasks/running/{id}.workflow.yaml`
- **Search 只发现**，不读正文
- **Read 只提取**，kimi-webbridge 优先
- **Summarize 只综合**，应用 Domain Lens
- **Evaluate 只判断**，不足则 replan
- **Report 只写作**，基于 synthesis

## 网页查询

Read 阶段优先 **kimi-webbridge**，见 `skills/_shared/web-query-priority.md`

## 目录

| 目录 | 用途 |
|------|------|
| `skills/planner\|search\|read\|summarize\|evaluate\|report/` | Pipeline Skills |
| `skills/crypto\|competitor\|trend\|opportunity/` | Domain Lens |
| `tasks/running/` | Workflow YAML |
| `knowledge/references/` | 来源清单 |
| `knowledge/summaries/` | Synthesis |
| `reports/` | Final Report |
