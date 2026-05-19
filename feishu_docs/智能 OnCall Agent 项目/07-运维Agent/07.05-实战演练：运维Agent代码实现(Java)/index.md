---
title: "实战演练：运维Agent代码实现(Java)"
wiki_token: UZPiwku51iF0fck6TmccVQQbnlh
obj_token: PcOTdWvN8oT8U1xfMtPcQopxnXe
obj_type: 22
source_url: https://wcnumqqrnwl4.feishu.cn/wiki/UZPiwku51iF0fck6TmccVQQbnlh
captured_at: 2026-05-19T18:34:54.276Z
---
# 实战演练：运维Agent代码实现(Java)

实战演练：运维Agent代码实现(Java)
AI 速览
试用
本文讨论了运维 Agent 代码实现（Java）的相关内容，包括整体架构、流程梳理、实战中各 Agent 的创建与构建，以及各 Agent 的提示词设置和总结流程控制要点。关键要点包括：1.运维 Agent 核心目标与流程：核心目标是规划 -> 执行 -> 评估 -> 调整，整体流程为 Planer 拆解排查步骤、Executer 执行计划第一步、Replaner 评估结果并调整计划。2.创建 Plan、Executer Agent：使用 Spring AI 创建两个 ReAct 类型的 Agent，分别为 Planner Agent 和 Executor Agent，并给出了构建这两个 Agent 的代码示例。3.构建 Supervisor Agent：使用框架里的 Supervisor 完成 Plan - Execute 设计模式的多 Agent 协作，构建了 Supervisor Agent 并给出代码示例，其可自动管理 Plan Agent 和 Executor Agent 之间的执行扭转。4.各 Agent 提示词设置：分别给出了 Planner Agent、Executor Agent 和 Supervisor Agent 的系统提示词，明确了各 Agent 的职责、执行要求和输出格式等。5.流程总结：Planner、Executer、Replanner 之间的交互逻辑为 Planner Agent 生成计划，Executor Agent 按计划执行，每次执行完将计划和结果给 Replanner 评估，Replanner 决定修改计划或完成，核心是流程控制和 Plan 对象传递。
展开
Agent按照计划的步骤逐一执行
前言
关键代码：SuperBizAgent/src/main/java/org/example/service/AiOpsService.java
