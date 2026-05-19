---
title: "实战演练：RAG代码实战1(Python)"
wiki_token: TJGHw0rLYiEmQ1kDeRDcKgIan1g
obj_token: KjW4dEsQuoPUqDxNQTWcFCbYn1b
obj_type: 22
source_url: https://wcnumqqrnwl4.feishu.cn/wiki/TJGHw0rLYiEmQ1kDeRDcKgIan1g
captured_at: 2026-05-19T18:34:54.276Z
---
# 实战演练：RAG代码实战1(Python)

实战演练：RAG代码实战1(Python)
AI 速览
试用
本文讨论了知识库 Agent 中将文件向量化后存储到数据库的实战代码实现，介绍了具体流程和各步骤的代码逻辑。关键要点包括：1.目标与流程：目标是将文件向量化后存储到数据库，流程为读取文件、切分文件、索引（Embedding 和存储）。2.读取文件：通过 index_single_file 函数读取文件内容，若文件不存在或索引失败会抛出相应异常，读取后会删除旧数据、切分文档并添加到向量存储。3.文件分块：使用 LangChain 分割器分三个阶段进行，按 Markdown 标题切分、二次分割、合并过小分片，避免过度碎片化并保持语义连贯。4.Embedding 生成：DashScopeEmbeddings 实现 LangChain 标准接口，通过阿里云 DashScope 的 OpenAI 兼容模式调用 text - embedding - v4 模型生成 1024 维向量。5.向量存储到 Milvus：VectorStoreManager 封装 langchain_milvus.Milvus，将 LangChain Document 对象批量写入 Milvus，批量入库时自动调用 embed_documents 完成向量化。6.删除旧数据：重新索引同一文件前，按 _source 路径删除旧数据。7.总结：提问前数据准备的三个流程核心是理解步骤内容及代码串联方式。
展开
文件上传知识库
大模型基于知识库内容回答问题
前言
本节我们来实现知识库Agent的上半部分，即将文件向量化后存储到数据库中。
这部分代码在： app/services/vector_index_service.py
知识库Agent架构图
流程梳理
我们的目标是将文件向量化后存储到数据库中，具体步骤如下：
1.
读取文件
2.
切分文件
