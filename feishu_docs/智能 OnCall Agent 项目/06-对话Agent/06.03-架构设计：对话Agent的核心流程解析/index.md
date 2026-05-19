---
title: "架构设计：对话Agent的核心流程解析"
wiki_token: ZqfHwG6t3iGHtfkxCkAcMWVIn2g
obj_token: MZpzdVITRoMLZmxRmC0cWwUMnRg
obj_type: 22
source_url: https://wcnumqqrnwl4.feishu.cn/wiki/ZqfHwG6t3iGHtfkxCkAcMWVIn2g
captured_at: 2026-05-19T18:34:54.276Z
---
# 架构设计：对话Agent的核心流程解析

架构设计：对话Agent的核心流程解析
AI 速览
试用
本文讨论了对话 Agent 的架构设计和核心流程，包括多轮对话、工具调用等方面，详细解析了 RAG 召回、Prompt 构建、ReAct 模式等关键环节。关键要点包括：1.核心目标与流程：对话 Agent 结合外部知识与工具调用能力解决复杂问题，整体流程为用户输入 -> embedding -> 向量数据库召回 -> 构建带上下文的 prompt -> ReAct 模式多轮交互 -> 最终输出答案。2.RAG 召回：目标是从向量数据库获取与用户问题相关的上下文信息，步骤为用户输入经 InputToRag Lambda Node 处理生成召回字符串，调用 Retriever 组件向量化问题，向量数据库匹配返回相关文档并存入 map["documents"]。3.Prompt 构建：将用户输入、RAG 召回内容、对话历史整合成大模型可理解的 prompt，核心组件是 ChatTemplate，输入为两个 lambda node 的输出合并。4.ReAct 模式：通过“显式思考→工具调用→结果观察”循环解决复杂问题，循环步骤为 Reason（思考）、Action（执行）、Observation（观察），结束条件是大模型判断现有信息足够回答无需工具。5.关键组件：Lambda Node 是数据流转的“转换器”，Retriever 是向量召回的“连接器”，Tool 是 Agent 的“双手”，本质是带描述的函数。6.时间工具示例：给出了定义获取当前时间工具的代码示例，包括输入输出参数和工具创建函数。7.Agent 能力支柱：对话 Agent 的智能源于 RAG 召回、动态 Prompt、ReAct 模式三方面协同。
展开
多轮对话
工具调用
从RAG召回到ReAct多轮交互
架构总览
对话Agent的核心目标是结合外部知识（RAG召回）与工具调用能力（ReAct模式），解决复杂问题。
整体流程可概括为：
1.
用户输入 -> embedding -> 向量数据库召回
2.
构建带上下文(召回的内容)的 prompt
3.
ReAct模式多轮交互
4.
最终输出答案
