---
title: "架构设计：ReAct设计模式核心原理"
wiki_token: FV6mwxem3iLTplkrAUFcKaNMn2d
obj_token: SPzTddGOsoeELJxwEOmcxHR1n0f
obj_type: 22
source_url: https://wcnumqqrnwl4.feishu.cn/wiki/FV6mwxem3iLTplkrAUFcKaNMn2d
captured_at: 2026-05-19T18:34:54.276Z
---
# 架构设计：ReAct设计模式核心原理

架构设计：ReAct设计模式核心原理
AI 速览
试用
本文讨论了 ReAct 设计模式的核心原理、实现方式及古法与现代 ReAct 的对比，为理解和应用该模式提供了全面的信息。关键要点包括：1.ReAct 定义：ReAct 是 AI 的解题方法论，即 Reasoning（推理）+ Acting（行动），核心是让 AI 像人一样边想边做、边做边调整，通过思考->行动->观察->再思考来解决问题。2.对话 Agent 需求与 ReAct 模式：对话 Agent 的核心需求是知识检索和工具调用，ReAct 先思考调用工具，再行动调用对应工具生成答案，是对话 Agent 的核心技术支柱。3.古法 ReAct：通过严格的 prompt 规范 AI 输出格式，强制其按 Thought->Action->Pause->Observation 流程执行，需对大模型消息进行字符串解析，处理复杂数据较困难。4.现代 ReAct：大模型厂商推出 Function Call，用 JSON 统一工具定义和调用格式，工具描述和回复格式统一，降低用户端开发难度和 token 开销。5.两者执行流程：古法 ReAct 需发送 prompt、解析 AI 返回、调用工具、更新 prompt；现代 ReAct 将工具信息和用户输入给大模型，大模型自行判断是否使用工具，根据工具响应循环，直到不再 tool call 结束。6.两者对比：核心差异是从人工字符串约定升级为机器可理解的结构化协议，现代 ReAct 在工具调用格式、描述方式、解析方式、复杂数据处理、错误处理等方面更具优势。7.ReAct 本质：先想后做，拆解问题、制定计划；边做边说，调用工具、观察结果、反复验证，形成思考->行动->观察->再思考的闭环。
展开
对话Agent的核心需求是 知识检索+工具调用，比如：先问时间，然后问告警，再问错误码原因：ReAct会 先思考 需要调用什么工具 ，再 行动 调用对应的工具，最终生成答案。这种思考->行动的模式就是ReAct，ReAct是对话Agent的核心技术支柱。
Agent复杂任务执行
ReAct是什么？
先给定义：ReAct 是 AI 的解题方法论
ReAct = Reasoning（推理）+ Acting（行动） ，核心是让 AI 像人一样 边想边做、边做边调整 ，通过 思考->行动->观察->再思考 来解决问题。
