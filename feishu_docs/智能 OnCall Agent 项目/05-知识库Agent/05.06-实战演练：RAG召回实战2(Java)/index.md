---
title: "实战演练：RAG召回实战2(Java)"
wiki_token: PX6IwTLKgidcjskbhPAc5B9Cnvb
obj_token: Hn76dHHauoSdbbxuXyoc3FIlnnb
obj_type: 22
source_url: https://wcnumqqrnwl4.feishu.cn/wiki/PX6IwTLKgidcjskbhPAc5B9Cnvb
captured_at: 2026-05-19T18:34:54.276Z
---
# 实战演练：RAG召回实战2(Java)

实战演练：RAG召回实战2(Java)
AI 速览
试用
本文讨论了 RAG 召回实战（Java）相关内容，包括知识库召回功能的实现过程及总结。关键要点包括：1.实现目标：上节完成知识库 Agent 上半部分，本节实现知识库的召回功能。2.核心代码位置：SuperBizAgent/src/main/java/org/example/service/VectorSearchService.java。3.召回方式：因文档存储在 Milvus 向量数据库，召回时从该数据库查询。4.召回步骤：先将查询文本向量化，再进行相似度查询。5.向量化方法：按照 Spring AI 的 sdk 要求，拼接请求参数，调用阿里云 DashScope Text Embedding API 生成向量嵌入。6.相似度查询：使用 Milvus 的 sdk，构建搜索参数并执行搜索，获取相似的向量数据。7.总结：RAG 的分片、索引、召回功能已实现，后续将介绍其他 Agent 使用知识库及结合召回与大模型交互的内容。
展开
🔗 原
文件上传知识库
大模型基于知识库内容回答问题
前言
上一节我们实现了知识库Agent的上半部分，这一节我们来实现知识库的召回功能。
核心代码： SuperBizAgent/src/main/java/org/example/service/VectorSearchService.java
知识库Agent架构图
召回
我们之前是将文档存储到了Milvus向量数据库里面，所以召回的时候也是从这个数据库去查询。
1.
将查询文本向量化
2.
相似度查询
代码块
Java
复制
