---
title: "实战演练：RAG代码实战1(Java)"
wiki_token: PFgWwQqGpi6rRYkwjCechf8MnWh
obj_token: BZr6dfu2LoEACNxVikpc1RK0ngj
obj_type: 22
source_url: https://wcnumqqrnwl4.feishu.cn/wiki/PFgWwQqGpi6rRYkwjCechf8MnWh
captured_at: 2026-05-19T18:34:54.276Z
---
# 实战演练：RAG代码实战1(Java)

实战演练：RAG代码实战1(Java)
AI 速览
试用
本文讨论了 RAG 代码实战（Java）中知识库 Agent 的上半部分，即文件向量化后存储到数据库的实现过程，关键要点包括：1.目标与代码位置：目标是将文件向量化后存储到数据库，代码位于 SuperBizAgent/src/main/java/org/example/service/VectorIndexService.java。2.流程步骤：实现流程包括读取文件、切分文件、索引（Embedding 和存储）。3.读取文件：传入文件路径，使用 Files.readString 读取文件内容到内存，同时删除旧数据。4.文件分块：第一层按 Markdown 标题切分文档为章节，第二层对章节进一步分配，若章节大于 MaxSize 则在段落边界切分，并根据 Overlap 实现段落间内容重叠。5.文件索引：对所有分片进行向量化，获取向量数组，构造符合 milvus 表记录的结构体（id、content、vector、metadata），然后插入到数据库中。6.向量生成：调用阿里云 DashScope Text Embedding API 生成向量嵌入。7.插入数据库：构建插入参数，执行插入操作，若插入失败会抛出异常。
展开
文件上传知识库
大模型基于知识库内容回答问题
前言
本节我们来实现知识库Agent的上半部分，即将文件向量化后存储到数据库中。
这部分代码在： SuperBizAgent/src/main/java/org/example/service/VectorIndexService.java
知识库Agent架构图
流程梳理
我们的目标是将文件向量化后存储到数据库中，这里面具体步骤：
1.
读取文件
2.
切分文件
