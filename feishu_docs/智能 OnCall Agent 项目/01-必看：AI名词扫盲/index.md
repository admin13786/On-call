---
title: "必看：AI名词扫盲"
wiki_token: M9yxwKnukiUiTokpXZdckC3Dnqb
obj_token: T1HldIzZMovX6yxEKHJcub6onNe
obj_type: 22
source_url: https://wcnumqqrnwl4.feishu.cn/wiki/M9yxwKnukiUiTokpXZdckC3Dnqb
captured_at: 2026-05-19T18:34:54.276Z
---
# 必看：AI名词扫盲

必看：AI名词扫盲
AI 速览
试用
本文讨论了随着 AI 从聊天机器人进化到能干活的智能体，出现了很多新概念，对这些 AI 名词进行了扫盲。关键要点包括：1.user prompt：GPT 发布初期，用户通过聊天框发送消息与大模型交互，大模型缺乏人设，仅能聊天，无法执行任务。2.system prompt：将人设信息从 user prompt 中单独拎出形成 system prompt，用于描述大模型的角色、性格等，使对话更自然。3.AI Agent 与 Tool：智能体 agent 作为中间人，接收用户指令，协调 AI 和实际工具完成任务，让 AI 从只动嘴变为能动手。4.function calling：把工具描述从 system prompt 中剥离，用 JSON 格式统一定义，让 AI 理解如何调用工具，具有告别猜谜语、降低开发难度、跨场景通用等好处。5.MCP：是一个通信协议，规范 agent 和 tool 服务之间的交互，为 AI 世界带来即插即用的便利性。6.大模型的上下文窗口：指模型在每一次对话中能够记住和处理的信息总量的上限，窗口越大，大模型记性越好。7.RAG：先从资料库找答案，再让 AI 基于找到的内容生成回答，能解决直接喂文档给大模型的问题，提升效率和准确性。
展开
为什么要做这个名词扫盲？
随着 AI 从聊天机器人进化到能干活的智能体，中间出现了很多新概念（比如system prompt、function calling、AI Agent）。这些术语就像拼图碎片，单独看可能模糊，但拼起来才能理解AI如何从 被动对话 进化为 主动完成任务 的完整逻辑。
user prompt（用户提示词）
GPT发布初期，用户通过聊天框发送消息（ user prompt ）与大模型交互，但大模型缺乏人设，回复通用且仅能聊天，无法执行任务（比如上传PDF让它解析成中文再返回给你）。
你好就是user prompt
system prompt（系统提示词）
为给大模型加上人设，将人设信息从 user prompt 中单独拎出形成 system prompt 。用于描述大模型的角色、性格等非用户直接表达的内容。
设置system prompt，让大模型拥有傲娇的人设
每次用户发送 user prompt，系统自动将 system prompt 一起发给AI模型，使对话更自然
