---
title: "面试简历的写法"
wiki_token: JcYVwVUm2iZQEfkqr8KckGuKnZe
obj_token: OMpTdBmv7oj2Mzx2rVxcE812nme
obj_type: 22
source_url: https://wcnumqqrnwl4.feishu.cn/wiki/JcYVwVUm2iZQEfkqr8KckGuKnZe
captured_at: 2026-05-19T18:34:54.276Z
---
# 面试简历的写法

面试简历的写法
AI 速览
试用
本文讨论了面试简历中 Go、Java、Python 三种语言版本的智能 OnCall 系统项目写法，提供了分点叙述、稍微魔改、完全合并三种写法思路。关键要点包括：1.项目通用信息：智能 OnCall 系统或 Auto OnCall 系统通过 AI Agent 整合知识库、对话、运维三大核心能力，实现问题自动应答和故障智能排查一体化服务，降低团队 OnCall 人力成本，提升效率。2.技术栈：Go 语言用 Goframe、Eino 等；Java 语言用 SpringBoot、SpringAI - Alibaba 等；Python 语言用 LangChain、LangGraph 等。3.个人职责：负责 AI Agent 架构设计、RAG 知识库系统设计、对话功能开发、AIOps 功能开发等。4.AI Agent 架构设计：基于对应框架设计多个 AI Agent，通过图编排实现模块化工作流，集成多种工具让 AI Agent 灵活调用。5.RAG 知识库系统设计：设计文档向量化存储和检索方案，确定文档分割大小和检索 TopK 参数最优组合，知识检索准确率达 85% +。6.对话功能：基于 ReAct 模式实现对话 Agent，支持多轮对话上下文记忆，通过 SSE 技术实现流式输出，解决大模型响应延迟。7.AIOps 功能：基于 Plan - Execute 模式实现智能运维 Agent，将运维响应时间从小时级降至分钟级，实现完整业务流程并结合历史工单生成建议。
展开
前言
注意，看到这篇文章的简历写法，不要直接复制到你的简历上。一定要魔改一下，修改修改。避免大家的简历都太相似了，除非你是第前1000个吃螃蟹拿去面试的人。（最早来学习这个项目并拿去面试的同学有福了）
下面给几种写法思路，你理解了之后可以复制给AI，让AI帮你改改项目描述。
Go和Java简历的写法本质上没有区别，只需要把Eino、 SprintAI-Alibaba相互改一下即可
GO版本
写法1-分点叙述
智能OnCall Agent系统
项目介绍:智能OnCall系统通过AI Agent解决团队真实痛点，整合知识库、对话、运维三大核心能力，实现问题自动应答和故障智能排查的一体化服务。致力于降低团队OnCall的人力成本，提升团队效率。
技术栈:Goframe、 Eino、 RAG、 ReAct、 Plan-Executor、 Multi-Agent、 MCP
个人职责:
•
负责AI Agent架构设计:基于Eino框架设计并实现了多个AI Agent，包括 Knowledge Index Agent.Chat ReAct Agent和 Plan-Execute-Replan Agent
•
负责 RAG知识库系统设计:设计了完整的文档向量化存储和检索方案，支持内部文档的智能检索增强生成。
•
使 AI能够基于内部知识库提供准确的业务咨询和技术支持。
•
负责对话功能开发:基于ReAct模式实现了对话Agent。实现业务咨询、告警自救、工单预处理等场景无缝切换，一次开发覆盖研发、运维、业务方多角色需求。
•
负责AIOps功能开发:基于 Plan-Execute 模式实现了智能运维Agent，解决了传统运维需要人工排障的低效问题，将运维响应时间从小时级降低到分钟级。
项目亮点:
•
AIAgent架构设计:通过图编排实现模块化的Agent工作流。设计并实现了多通用工具集，包括通过MCP协议集成日志查询工具、Prometheus告警查询工具、MysQL数据操作工具、联网查询等，使AI Agent能够灵活调用外部工具完成复杂任务。
•
RAG知识库系统设计:在RAG系统中，需要处理文档分块大小和检索TopK参数的选择。分块过小会丢失上下文，过大会降低检索精度;TopK过大会影响性能，过小可能遗漏关键信息。经过测试验证，确定了最优参数组合，知识检索准确率达到85%+
•
对话功能:支持多轮对话上下文记忆，并通过容错处理优化体验。同时基于SSE技术实现AI对话流式输出，解决大模型响应延迟问题，前端呈现实时对话效果。
•
AIOps功能:实现了根据告警信息检索知识库规划执行步骤一调用工具查询分析结果生成建议的完整业务流程。能够自动根据内部文档查询监控信息和日志信息，通过工具调用实现自动化监控告警查询和日志分析，并结合历史工单生成运维建议方案。
