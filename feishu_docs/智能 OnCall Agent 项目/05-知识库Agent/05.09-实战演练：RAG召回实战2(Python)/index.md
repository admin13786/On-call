---
title: "实战演练：RAG召回实战2(Python)"
wiki_token: AvYcwbmVRig56bkBcjwcNrXrnEb
obj_token: XHdFdYZSkoVANJxUGVzcj4kVnxf
obj_type: 22
source_url: https://wcnumqqrnwl4.feishu.cn/wiki/AvYcwbmVRig56bkBcjwcNrXrnEb
captured_at: 2026-05-19T18:34:54.276Z
---
# 实战演练：RAG召回实战2(Python)

实战演练：RAG召回实战2(Python)
AI 速览
试用
本文讨论了 RAG 召回实战 2（Python）的相关内容，包括知识库召回功能的实现步骤、代码示例以及后续计划。关键要点包括：1.召回功能实现背景：上一节实现了知识库 Agent 的上半部分，本节要实现知识库的召回功能。2.核心代码位置：核心代码分布在 app/services/[vector_search_service.py](vector_search_service.py)，使用原生 PyMilvus 执行向量检索。3.召回流程：先将文档向量化存储到 Milvus，召回时从该数据库查询，分两步，即查询文本向量化和相似度查询。4.查询文本向量化：调用 DashScopeEmbeddings.embed_query，通过 DashScope OpenAI 兼容接口获取 1024 维向量。5.构建搜索参数并检索：使用 PyMilvus 的 collection.search 进行相似度查询，搜索参数中 metric_type 为“L2”（欧氏距离），params 中 nprobe 为 10，返回最相似的前 K 条。6.搜索结果封装：将搜索结果封装到 SearchResult 对象中，score 为 L2 欧氏距离，越小越相似。7.后续计划：后续会介绍 RAG Agent 如何使用知识库、结合召回来与大模型进行交互。
展开
文件上传知识库
大模型基于知识库内容回答问题
前言
上一节我们实现了知识库Agent的上半部分，这一节我们来实现知识库的召回功能。
核心代码分布在： app/services/vector_search_service.py — 使用原生 PyMilvus 执行向量检索
知识库Agent架构图
召回
我们之前已经将文档向量化存储到了 Milvus，所以召回时也从这个数据库去查询。流程分两步：
1.
将查询文本向量化
2.
相似度查询
search_similar_documents 是底层召回的完整实现：
代码块
Python
复制
