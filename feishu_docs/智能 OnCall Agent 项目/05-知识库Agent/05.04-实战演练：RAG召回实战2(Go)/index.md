---
title: "实战演练：RAG召回实战2(Go)"
wiki_token: ObxAwchHbioFCtkEDGzccvC3nUf
obj_token: O61qdnWdNovRIlx55Y1cTidYn5I
obj_type: 22
source_url: https://wcnumqqrnwl4.feishu.cn/wiki/ObxAwchHbioFCtkEDGzccvC3nUf
captured_at: 2026-05-19T18:34:54.276Z
---
# 实战演练：RAG召回实战2(Go)

实战演练：RAG召回实战2(Go)
AI 速览
试用
本文讨论了 RAG 召回实战（Go）的相关内容，包括环境准备、代码实现、召回组件原理等，展示了如何实现知识库的召回功能，后续还将介绍其他 Agent 与知识库及大模型的交互。关键要点包括：1.实战内容概述：上节实现知识库 Agent 上半部分，本节实现知识库召回功能，核心代码在 SuperBizAgent/internal/ai/cmd/recall_cmd/main.go。2.运行准备：运行程序前需查看实战演练文件夹里的环境准备教程和运行项目教程（Go 或 Java）。3.代码运行效果：运行代码后，能召回上节上传的文件内容，如查询“服务下线是什么原因”，可得到服务下线可能因服务 panic 导致 pod 重启，解决方案是根据“panic”关键字搜索最近 1 小时日志并分析 bug。4.召回组件配置：召回从 Milvus 向量数据库查询，对 Milvus 客户端配置，指定向量字段为“vector”，需返回的字段有“id”“content”“metadata”等。5.Retriever 接口实现：Retriever 组件用于实现召回，需实现 Retrieve 方法，对输入问题向量化，调用 Milvus 数据库 sdk 的相似度查询接口，构造返回结构体。6.总结召回原理：对问题先向量化，再根据向量调用数据库的向量查询接口进行查询。7.后续计划：RAG 的分片、索引、召回功能已实现，后续将介绍其他 Agent 如何使用知识库及结合召回与大模型交互。
展开
文件上传知识库
大模型基于知识库内容回答问题
注意，运行程序之前请先看：
•
📄 下面实战演练文件夹里面的环境准备教程！！环境准备教程
•
📄 下面实战演练文件夹里面的运行项目教程！！运行项目教程(Go)运行项目教程(Java)
前言
上一节我们实现了知识库Agent的上半部分，这一节我们来实现知识库的召回功能。
核心代码： SuperBizAgent/internal/ai/cmd/recall_cmd/main.go
知识库Agent架构图
实战
