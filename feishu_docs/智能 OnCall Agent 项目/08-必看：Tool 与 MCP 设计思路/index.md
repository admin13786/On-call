---
title: "必看：Tool 与 MCP 设计思路"
wiki_token: QnkkwCxe5iq8bykvUDScPSKjnwd
obj_token: Du2hdxHGSoyh9LxoTvzc2WLpnrf
obj_type: 22
source_url: https://wcnumqqrnwl4.feishu.cn/wiki/QnkkwCxe5iq8bykvUDScPSKjnwd
captured_at: 2026-05-19T18:34:54.276Z
---
# 必看：Tool 与 MCP 设计思路

必看：Tool 与 MCP 设计思路
AI 速览
试用
本文讨论了 Tool 与 MCP 的设计思路，介绍了 Agent 需要的工具、核心 Tool 的设计、MCP 集成方式以及典型场景下的应用，旨在让大模型从“被动对话”升级为“主动诊断”，实现 AI 在运维场景的落地价值。关键要点包括：1.Agent 所需工具：对话 Agent 需要 query_internal_docs 工具支撑知识检索；运维 Agent 需要 query_prometheus_alerts、query_log、get_current_time 和 query_internal_docs 工具，用于告警响应、日志排查、时间获取和经验补充。2.query_prometheus_alerts：通过 API 对接 Prometheus 官方告警查询接口，从 JSON 响应中解析关键字段，为大模型提供实时告警信息，用于故障诊断。3.query_internal_docs：采用向量数据库存储文档，当大模型需要背景知识时自动调用，返回相关文档片段，避免大模型“幻觉”。4.get_current_time：提供极简接口返回多格式时间，解决大模型“时间失忆”问题，辅助时间维度计算，支撑运维 Agent 时间校准需求。5.query_log：集成腾讯云 CLS MCP，将自然语言转为查询语句，让业务人员用日常语言查日志，降低技术门槛，动态适配不同日志源语法差异。6.典型场景应用：以“服务下线”告警为例，Agent 协同各工具和 MCP 完成数据采集、时间校准、日志回溯、知识补充和决策输出，生成故障报告。7.实现价值：通过标准化 Tool 接口和灵活 MCP 集成，使大模型升级为主动诊断，衔接监控数据、内部知识与业务系统，实现 AI 在运维场景的落地。
展开
Agent 需要哪些 Tool ？
要明确需要哪些工具，需先锚定每个Agent的核心目标与场景痛点，再对应工具的价值：
对话Agent
核心需求 ：智能问答交互
所需工具 query_internal_docs ：该工具基于RAG召回技术，能从向量数据库中快速匹配与问题相关的知识片段。支撑知识检索，回答 API鉴权失败怎么办 等问题时，直接定位文档关键片段
运维Agent
核心需求 ：自动告警响应、日志/监控联动排查、故障根因分析。
所需工具 ：
•
query_prometheus_alerts ：实时获取告警详情
•
query_log ：通过腾讯云CLS MCP实现自然语言日志检索（如 服务下线前5分钟错误日志 ）
•
get_current_time ：实时获取当前时间
•
query_internal_docs ：补充运维经验（如故障处理步骤），形成完整排查闭环
总结 ：四个工具覆盖所有Agent需求，其中 query_internal_docs 是通用支撑工具，其他工具聚焦运维Agent的故障排查场景。
核心 Tool 设计
query_prometheus_alerts：告警数据精准提取
功能定位 ：实时获取 Prometheus 告警信息，为大模型提供故障诊断的第一手数据。
实现细节：
•
API 对接 ：调用 Prometheus 官方告警查询接口 GET /api/v1/alerts 。
•
数据提取逻辑 ：从 JSON 响应中解析关键字段，结构化输出给大模型：
◦
alertname ：告警名称（如 服务下线 ），来自 labels.alertname ；
◦
description ：告警详情（如 广告微服务下线 ），来自 annotations.description ；
◦
activeAt ：告警触发时间（如 2025-10-29T08:48:42Z ），直接提取 activeAt 字段。
核心优势 ：实时性强，能快速获取故障诊断的起点数据。
