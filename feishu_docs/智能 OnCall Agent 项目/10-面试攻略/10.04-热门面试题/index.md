---
title: "热门面试题"
wiki_token: Mp0GwAOtXiYXi2k8JRcc2s65nhb
obj_token: AZVCdEsrnoHE0Cxs0S2cg2aZnGt
obj_type: 22
source_url: https://wcnumqqrnwl4.feishu.cn/wiki/Mp0GwAOtXiYXi2k8JRcc2s65nhb
captured_at: 2026-05-19T18:34:54.276Z
---
# 热门面试题

热门面试题
AI 速览
试用
本文讨论了《智能OnCall Agent项目》的相关内容，包括项目背景、使用的框架、实现的Agent、核心技术、遇到的困难及改进方向等。关键要点包括：1.项目背景：源于团队传统OnCall依赖人工值守和排查问题的痛点，为提高效率打造智能化OnCall助手。2.使用框架：采用Eino和Spring - AI - Alibaba框架构建Agent，二者适合高性能生产环境，具备强类型和工作流编排能力。3.实现的Agent：包括知识库Agent、对话Agent和运维Agent，分别用于文档管理、处理高频咨询和解决值班排查问题。4.核心技术：运用RAG和ReAct技术，RAG先检索再生成答案，ReAct让大模型先思考再行动。5.项目部署：项目分为向量数据库、前端和后端，部署在办公环境开发机，用docker启动。6.遇到的困难：主要是文档编写不完善影响召回质量和大模型判断。7.改进方向：增强多模态能力、构建评测基准、支持多租户和增强可观测性。
展开
如果各位林友用《智能OnCall Agent项目》去面试的时候，遇到了本文档没有的面试题，希望导师扩充的，欢迎登记这个表格：
•
项目面试题登记：https://icnaxnmh86kx.feishu.cn/share/base/form/shrcnIrmLbgpaH5gCl5iKXoYKTh
后续导师会根据同学们的反馈新增题目，一起共建题库，目标100道！
1.简单介绍一下这个项目
2.简单说说Eino是什么框架
3.简单说说Spring-AI-Alibaba是什么框架
4.为什么选择用Eino,不用langchain
5.为什么选择用Spring-AI-Alibaba,不用langchain
6.简单介绍一下你设计的几个Agent
7.知识库的使用场景是什么
8.对话Agent的使用场景是什么
9.你刚才提到RAG，详细说下RAG吧
10.你刚才提到ReAct,详细说下ReAct吧
11.运维Agent的使用场景是什么
12.你刚才提到的Plan-Execute-Replan是什么意思
13.ReAct和Plan-Execute-Replan有什么区别?
14.我看你提到运维响应时间从小时级降低到分钟级，这个数据是怎么来的?
15.简历里提到的文档分块大小，和检索topK参数是怎么选择的?
16.简历里提到的多轮对话和上下文记忆是什么意思?
17.你提到通过SSE技术实现对话的流式输出，为什么不用websocket?
18.你能详细说一下SSE吗，核心是怎么实现的?
19.我看你简历上还写了MCP工具，谈谈你对MCP的理解
20.你的工具集有哪些Tool，分别有什么功能?
21.向量数据库为什么使用Milvus
22.你的项目怎么部署的
23.你的项目用的是什么模型?
24.为什么用这个模型?
25.你做这个项目遇到过什么困难/挑战?
26.召回与重排的区别是什么?
27.简历里提到的Agent，Agent是什么意思?
