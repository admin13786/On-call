---
title: "实战演练：运维Agent代码实现(Python)"
wiki_token: K3nOwqaoUifME5kyWhtciukznMW
obj_token: T45zdKbhkoD96xxJi2zcM6Donic
obj_type: 22
source_url: https://wcnumqqrnwl4.feishu.cn/wiki/K3nOwqaoUifME5kyWhtciukznMW
captured_at: 2026-05-19T18:34:54.276Z
---
# 实战演练：运维Agent代码实现(Python)

实战演练：运维Agent代码实现(Python)
AI 速览
试用
本文讨论了运维 Agent 代码实现（Python）的相关内容，包括整体架构、流程梳理、各节点功能及代码实现、工作流构建与执行等。关键要点包括：1.运维 Agent 核心目标与流程：核心目标是规划→执行→评估→调整，整体流程有 Planner、Executor、Replanner 三个节点，通过 LangGraph StateGraph 串联，共享 PlanExecuteState 状态对象。2.Planner 节点：负责制定执行计划，先查询知识库获取经验文档，获取可用工具，将工具列表和经验文档注入 prompt 调用 LLM 生成结构化计划，输出格式用 Pydantic Plan 模型约束。3.Executor 节点：每次执行计划中的第一个步骤，使用 LangGraph 的 ToolNode 自动处理工具调用，执行完后移除该步骤并追加执行结果到 past_steps。4.Replanner 节点：根据原始任务、已执行步骤和剩余计划做决策，有 respond、continue、replan 三种决策，决策用 Pydantic 模型约束输出，有安全限制。5.构建 LangGraph 工作流：三个节点通过 StateGraph 连接，replanner 后根据状态中是否存在 response 进行条件路由。6.执行工作流（流式输出）：AIOpsService.execute 使用 graph.astream 流式执行，每个节点完成后产生事件实时推送给前端展示进度，有多种流式事件类型。7.核心原理：代码核心是 LangGraph 的 StateGraph 管理节点间状态流转，PlanExecuteState 在流程中传递，Plan - Execute - Replan 是带反馈的闭环调度器，Replanner 收敛策略决定流程质量与效率。
展开
Agent按照计划的步骤逐一执行
前言
关键代码： app/agent/aiops/ 目录下的 state.py 、 planner.py 、 executor.py 、 replanner.py ，以及 app/services/aiops_service.py 。
