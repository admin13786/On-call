---
title: "实战演练：RAG代码实战1(Go)"
wiki_token: BTQSwXsGWi1eR2kfoo3cM1Dinue
obj_token: TwfFdmtauoJEXqxMH86c0Immn8e
obj_type: 22
source_url: https://wcnumqqrnwl4.feishu.cn/wiki/BTQSwXsGWi1eR2kfoo3cM1Dinue
captured_at: 2026-05-19T18:34:54.276Z
---
# 实战演练：RAG代码实战1(Go)

实战演练：RAG代码实战1(Go)
AI 速览
试用
本文讨论了知识库 Agent 的代码实战，包括环境准备、流程编排、代码运行和分析等内容，旨在实现将文件向量化后存储到数据库的目标。关键要点包括：1.环境准备：运行程序前需查看实战演练文件夹里的环境准备教程和运行项目教程（Go 或 Java），并在指定目录放置 markdown 文件。2.流程编排：目标是将文件向量化后存到数据库，步骤为读取、切分、索引，可使用 eino 可视化编排插件，按特定步骤编排并生成代码。3.代码运行：运行代码将 docs 目录下的 md 文件向量化到数据库，运行成功会显示 [done]，如将文档切分成 5 个分片，数据库前端页面会显示 5 行记录。4.代码实现：通过 knowledge_index_pipeline.BuildKnowledgeIndexing 创建执行器，调用 Invoke 方法处理文件，执行顺序为 START -> FileLoader -> MarkdownSplitter -> MilvusIndexer -> END。5.文件加载：使用 file.NewFileLoader 实现 Load 方法，包括打开文件、记录元数据、读取内容到内存和构造返回值。6.文件分块：使用 markdown.NewHeaderSplitter 实现 Transform 方法，按标题 # 切分文件，为每个分片赋予唯一 uuid 并添加元数据。7.文件索引：使用 milvus.NewIndexer 实现 Store 方法，对分片向量化，构造符合 milvus 表记录的结构体并插入数据库，返回 id。
展开
文件上传知识库
大模型基于知识库内容回答问题
注意，运行程序之前请先看：
•
📄 下面实战演练文件夹里面的环境准备教程！！环境准备教程
•
📄 下面实战演练文件夹里面的运行项目教程！！运行项目教程(Go)运行项目教程(Java)
前言
本节我们来实现知识库Agent的上半部分，即将文件向量化后存储到数据库中。
这部分代码在：SuperBizAgent/internal/ai/agent/knowledge_index_pipeline
运行的代码在：SuperBizAgent/internal/ai/cmd/knowledge_cmd/main.go
知识库Agent架构图
