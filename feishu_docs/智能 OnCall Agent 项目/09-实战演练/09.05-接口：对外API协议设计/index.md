---
title: "接口：对外API协议设计"
wiki_token: XRBzwG7hxi9rK5kSDiHcSsuXnqh
obj_token: KTInds559oLY0ix4EKQcTmQcn0e
obj_type: 22
source_url: https://wcnumqqrnwl4.feishu.cn/wiki/XRBzwG7hxi9rK5kSDiHcSsuXnqh
captured_at: 2026-05-19T18:34:54.276Z
---
# 接口：对外API协议设计

接口：对外API协议设计
AI 速览
试用
本文讨论了对外 API 协议设计，涵盖对话接口、流式对话接口、AI 运维接口和文件上传接口的相关信息。关键要点包括：1.对话接口：与大模型对话，相同 Id 的对话有上下文记忆功能，请求方法为 POST /api/chat，请求字段有 Id（对话唯一标识）和 Question（用户提问），响应字段有 Answer（系统回答）。2.流式对话接口：同样与大模型对话且有上下文记忆功能，通过 SSE 实现流式输出回答，请求方法是 POST /api/chat_stream，请求字段与对话接口相同，SSE 响应格式有 connected（连接建立成功）、message（回复文本片段）、error（连接异常断开）、done（消息推送完毕断开）。3.AI 运维接口：调用后自动查询活跃告警并判断根因，请求方法为 POST /api/ai_ops，响应字段有 Result（结果）和 Detail（详细信息列表）。4.文件上传接口：用于上传文档到知识库，请求方法为 POST /api /upload （multipart/form-data ），响应字段有 fileName（保存的文件名）、filePath（文件保存路径）、fileSize（文件大小，字节）。
展开
对话接口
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
流式对话接口
与大模型对话，相同Id的对话带有上下文记忆功能，通过SSE实现流式输出回答
