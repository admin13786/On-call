---
title: "小试牛刀：使用eino框架3分钟实现一个简单AI对话"
wiki_token: SuDFww6ipiqKChkFOHMcJ2Yyn7c
obj_token: VDW9d0r9ooZJBoxXcixc4ysfnCc
obj_type: 22
source_url: https://wcnumqqrnwl4.feishu.cn/wiki/SuDFww6ipiqKChkFOHMcJ2Yyn7c
captured_at: 2026-05-19T18:34:54.276Z
---
# 小试牛刀：使用eino框架3分钟实现一个简单AI对话

小试牛刀：使用eino框架3分钟实现一个简单AI对话
AI 速览
试用
本文讨论了使用 eino 框架 3 分钟实现一个简单 AI 对话的方法，介绍了 eino 框架的特点及实现简单 LLM 对话的具体步骤。关键要点包括：1.eino 框架介绍：eino 是基于 Go 语言的终极大模型应用开发框架，从开源社区优秀 LLM 应用开发框架获取灵感，强调简洁性、可扩展性、可靠性与有效性，更符合 Go 语言编程惯例。2.构造 Message：通过创建模板，使用 FString 格式，包含系统消息模板、对话历史和用户消息模板，再用 map 填充对应的 key 到模板中。3.创建大模型的入口：定义 openAIForDeepSeekV3Quick 函数，设置 APIKey、Model 和 BaseURL，使用 openai.NewChatModel 创建大模型。4.与 LLM 交互：在 main 函数中，先使用模板创建 messages，再创建 llm，最后调用 cm.Generate 与 LLM 交互并输出结果。
展开
Eino
Eino[‘aino] (近似音: i know，希望框架能达到 “i know” 的愿景) 旨在提供基于 Go 语言的终极大模型应用开发框架。 它从开源社区中的诸多优秀 LLM 应用开发框架，如 LangChain 和 LlamaIndex 等获取灵感，同时借鉴前沿研究成果与实际应用，提供了一个强调简洁性、可扩展性、可靠性与有效性，且更符合 Go 语言编程惯例的 LLM 应用开发框架。
实现一个简单的LLM对话
构造Message
代码块
Go
复制
func createMessages(ctx context.Context) []*schema.Message {
// 创建模板，使用 FString 格式
template := prompt.FromMessages(schema.FString,
// 系统消息模板。这里本质就是创建 system prompt
schema.SystemMessage("你是一个{role}。你需要用{style}的语气回答问题。你的目标是帮助程序员保持积极乐观的心态，提供技术建议的同时也要关注他们的心理健康。"),
// 插入需要的对话历史（新对话的话这里不填）
schema.MessagesPlaceholder("chat_history", true),
// 用户消息模板。这里本质就是创建 user prompt
schema.UserMessage("问题: {question}"),
)
// 下面的template.Format就是用一个map，把对应的key填充到对应的{key}的位置里
messages, _ := template.Format(ctx, map[string]any{
"role":     "程序员鼓励师",
"style":    "积极、温暖且专业",
"question": "我的代码一直报错，感觉好沮丧，该怎么办？",
// 对话历史（这个例子里模拟两轮对话历史）
"chat_history": []*schema.Message{
schema.UserMessage("你好"),
schema.AssistantMessage("嘿！我是你的程序员鼓励师！记住，每个优秀的程序员都是从 Debug 中成长起来的。有什么我可以帮你的吗？", nil),
schema.UserMessage("我觉得自己写的代码太烂了"),
schema.AssistantMessage("每个程序员都经历过这个阶段！重要的是你在不断学习和进步。让我们一起看看代码，我相信通过重构和优化，它会变得更好。记住，Rome wasn't built in a day，代码质量是通过持续改进来提升的。", nil),
},
})
return messages
}
创建大模型的入口
