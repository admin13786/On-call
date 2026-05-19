---
title: "实战演练：API接口与Agent的整合"
wiki_token: LRJKwSHpZiuLyKkivoact0HRndc
obj_token: MLUgd7uhioipEUxd4mmck1uenwg
obj_type: 22
source_url: https://wcnumqqrnwl4.feishu.cn/wiki/LRJKwSHpZiuLyKkivoact0HRndc
captured_at: 2026-05-19T18:34:54.276Z
---
# 实战演练：API接口与Agent的整合

实战演练：API接口与Agent的整合
AI 速览
试用
本文讨论了 API 接口与 Agent 整合的实战演练，涵盖对话接口定义、不同语言下快速和流式对话接口的核心实现，以及待完成的挑战。关键要点包括：1.项目框架：使用 goframe 作为 web 框架，可参考“小试牛刀：使用 goframe 框架 3 分钟实现一个 http 接口”了解 API 定义到服务提供流程。2.对话接口定义：有快速对话接口（POST /api/chat）和流式对话接口（POST /api/chat_stream），相同 Id 的对话都带有上下文记忆功能，流式对话通过 SSE 实现流式输出。3.Go 语言实现：快速对话根据用户 id 查询历史对话、构造消息结构体、创建执行器、执行对话并存储问答；流式对话创建 sse 客户端，使用流式输出模式，从流中读取内容发送给用户。4.Java 语言实现：快速对话查询历史对话、构造 prompt、创建并执行 ReActAgent、更新历史对话；流式对话使用 SSE 客户端和流式输出模式，实时发送内容到前端，完成后更新历史对话。5.Python 语言实现：快速对话接收请求，调用 rag_agent_service.query 执行推理，LangGraph MemorySaver 自动管理历史消息；流式对话使用 EventSourceResponse 实现 SSE，Agent 逐 token 输出，将内容发送给客户端。6.会话历史裁剪：Python 中由 trim_messages_middleware 节点负责，保留第一条系统消息和最近 6 条消息，防止超出大模型上下文窗口。7.TODO 挑战：Go 语言流式对话接口增加记忆功能；实现“总结对话 Agent”，在对话超过 5 轮时对前 5 轮历史对话进行总结替换。
展开
项目使用goframe作为web框架，如果想了解API定义到提供服务的流程，先看： 📄 小试牛刀：使用goframe框架3分钟实现一个http接口
对话接口的定义
快速对话接口
与大模型对话，相同Id的对话带有上下文记忆功能
请求方法 : POST /api/chat
请求字段:
字段名
类型
描述
Id
string
对话的唯一标识
Question
string
用户提问
响应字段:
字段名
类型
描述
Answer
string
系统回答
示例：
代码块
Bash
复制
# 示例：快速对话
curl -X POST http://localhost:6872/api/chat \
-H "Content-Type: application/json" \
-d '{
"Id": "session-001",
"Question": "什么是人工智能？"
}'
# 响应
{
"message": "OK",
"data": {
"answer": "AI 的回答内容..."
}
