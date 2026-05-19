---
title: "实战演练：API接口与Agent的整合"
wiki_token: YUoUw2pfIiMAVJkZadOchICxnag
obj_token: P6P9dtfKwo7FYYxHYf2cxF8Dnke
obj_type: 22
source_url: https://wcnumqqrnwl4.feishu.cn/wiki/YUoUw2pfIiMAVJkZadOchICxnag
captured_at: 2026-05-19T18:34:54.276Z
---
# 实战演练：API接口与Agent的整合

实战演练：API接口与Agent的整合
AI 速览
试用
本文讨论了 API 接口与 Agent 的整合实战演练，包括 AI 运维接口的相关信息、核心实现代码，以及运维 Agent 整体架构、流程梳理、各节点功能和工作流构建等内容。关键要点包括：1.AI 运维接口：调用后自动查询活跃告警并判断根因，请求方法为 POST /api/ai_ops，有特定请求和响应字段，还给出了调用示例。2.核心实现代码：提供了 Go 和 Java 两种语言的 AI 运维接口核心实现代码，Go 语言重点在 prompt 设计，Java 语言在 API 接口使用层面 build 后直接调用并返回输出。3.运维 Agent 架构：核心目标是规划 → 执行 → 评估 → 调整，由 Planner、Executor、Replanner 三个节点通过 LangGraph StateGraph 串联，共享 PlanExecuteState 状态对象。4.Planner 节点：负责制定执行计划，先查询知识库，获取可用工具，将其注入 prompt 调用 LLM 生成结构化计划。5.Executor 节点：每次执行计划中的第一个步骤，使用 ToolNode 自动处理工具调用，执行完移除该步骤并追加执行结果。6.Replanner 节点：根据原始任务、已执行步骤和剩余计划做决策，有 respond、continue、replan 三种决策，有安全限制。7.工作流构建与执行：三个节点通过 StateGraph 连接，根据状态条件路由，工作流采用流式输出，可实时展示执行进度。
展开
项目使用goframe作为web框架，如果想了解API定义到提供服务的流程，先看： 📄 小试牛刀：使用goframe框架3分钟实现一个http接口
AI运维接口
AI运维接口，调用后会自动查询现在活跃的告警，并判断根因
请求方法 : POST /api/ai_ops
请求字段:
字段名
类型
描述
响应字段:
字段名
类型
描述
Result
string
结果
Detail
[]string
详细信息列表
示例：
代码块
Bash
复制
curl -X POST http://localhost:6872/api/ai_ops \
-H "Content-Type: application/json"
# 响应
{
"message": "OK",
"data": {
"result": "汇总的分析结果...",
"detail": [
"执行步骤1...",
"执行步骤2...",
"..."
]
}
