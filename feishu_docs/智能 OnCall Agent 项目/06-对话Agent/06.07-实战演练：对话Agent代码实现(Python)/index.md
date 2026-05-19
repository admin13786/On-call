---
title: "实战演练：对话Agent代码实现(Python)"
wiki_token: KI4NwS0oJiWZFxk4QKScLMgwnDd
obj_token: Q8fXdKxPqoHyy6xh7pBcFMnNnjf
obj_type: 22
source_url: https://wcnumqqrnwl4.feishu.cn/wiki/KI4NwS0oJiWZFxk4QKScLMgwnDd
captured_at: 2026-05-19T18:34:54.276Z
---
# 实战演练：对话Agent代码实现(Python)

实战演练：对话Agent代码实现(Python)
AI 速览
试用
本文讨论了对话 Agent 代码实现（Python）的相关内容，包括核心流程、实战操作及 SSE 接口层等，旨在讲解 RAG 召回与 ReAct 模式的代码设计原理。关键要点包括：1.核心目标与流程：对话 Agent 核心目标是结合外部知识与工具调用能力解决复杂问题，流程为用户输入→embedding→向量数据库召回，注入上下文到 prompt，进行 LangGraph ReAct 模式多轮工具调用，流式输出最终答案。2.消息召回：通过 retrieve_knowledge 工具实现，内部用 VectorStoreManager.similarity_search 完成向量检索，工具挂载到 Agent 上。3.构建 prompt：系统提示词在 _build_system_prompt 中构建，描述 Agent 角色定位和行为准则，会话历史由 LangGraph 的 MemorySaver checkpointer 自动管理。4.创建 ReAct Agent：使用 LangChain 的 create_agent 创建，绑定 ChatQwen 模型、工具列表和 MemorySaver 检查点，MCP 工具首次请求时异步加载并与本地工具合并。5.执行 ReAct Agent：非流式调用使用 agent.ainvoke 一次性返回结果，流式调用使用 agent.astream 逐 token 输出，配合 FastAPI 的 SSE 接口实时推送。6.SSE 接口层：chat_stream 接口将 query_stream 产生的事件包装成 SSE 格式推送给客户端，不同事件对应不同前端展示逻辑。7.总结：对话 Agent 核心流程代码讲解完毕，LangChain 负责工具绑定与调用，LangGraph 负责多轮推理状态流转，MemorySaver 负责会话历史管理，核心是理解 RAG 补充知识和 ReAct 多步骤工具调用的设计原理。
展开
多轮对话
工具调用
前言
这部分代码在： app/api/chat.py 和 app/services/rag_agent_service.py
对话Agent核心流程
流程梳理
对话 Agent 的核心目标是结合外部知识（RAG 召回）与工具调用能力（ReAct 模式），解决复杂问题。
整体流程可概括为：
1.
用户输入 → embedding → 向量数据库召回
2.
将召回内容作为上下文注入 prompt
3.
LangGraph ReAct 模式多轮工具调用
