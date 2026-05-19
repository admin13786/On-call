---
title: "整体架构：项目的宏观视野"
wiki_token: PkCDw1FvaiFFtXkf2U3cryoGnsg
obj_token: VzyddJMaUo76FAxB0GjcwKO3nNh
obj_type: 22
source_url: https://wcnumqqrnwl4.feishu.cn/wiki/PkCDw1FvaiFFtXkf2U3cryoGnsg
captured_at: 2026-05-19T18:34:54.276Z
---
# 整体架构：项目的宏观视野

整体架构：项目的宏观视野
AI 速览
试用
本文讨论了智能 OnCall 系统的整体架构及三大 Agent（知识库 Agent、对话 Agent、运维 Agent）的相关内容，包括系统层次结构、各 Agent 编排流程等。关键要点包括：1.系统整体架构：智能 OnCall 系统有知识库 Agent、对话 Agent、运维 Agent 三大 Agent，系统分为接入层、业务层、服务层、存储层。2.知识库 Agent 流程：提问前链路进行文档分片、索引构建知识库；提问后链路经召回、重排，选 3 个片段结合用户问题让大模型回答。3.对话 Agent 目标与流程：核心目标是结合外部知识与工具调用能力解决复杂问题，通过从向量数据库获取上下文、构建 system prompt、使用 ReAct 模式多轮交互输出答案。4.ReAct 模式：让 AI 像人一样边想边做、边做边调整，通过思考->行动->观察->再思考的闭环解决问题。5.运维 Agent 目标与架构：将运维人员告警处理经验转化为自动化流程，通过计划生成->工具执行->动态调整的闭环替代人工排查，使用 Plan - Execute - Replan 模式多轮交互。6.Plan - Execute - Replan 模式：遇到复杂任务先设计方案，再按图施工，遇问题灵活调整方案确保达成目标。7.后续讲解安排：架构图和部分术语后续章节会详细讲解，实战章节会递进分析。
展开
整体架构
我们先给出整体的服务架构图，简单来说我们的智能OnCall系统有三大Agent：知识库Agent，对话Agent、运维Agent。
这个的架构图可能一时半会还不能完全看懂，没关系，先有个印象就行 ，后续章节会进行抽丝剥茧的讲解，后面的实战章节也会层层递进更详细的分析。
整体架构
我们先给出整体的服务架构图，简单来说我们的智能OnCall系统有三大Agent：知识库Agent，对话Agent、运维Agent。
这个的架构图可能一时半会还不能完全看懂，没关系，先有个印象就行 ，后续章节会进行抽丝剥茧的讲解，后面的实战章节也会层层递进更详细的分析。
