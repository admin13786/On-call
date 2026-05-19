---
title: "实战演练：API接口与Agent的整合"
wiki_token: ODRUwP6DNivamIkNkHPcJX8PnEh
obj_token: Iu2gdUSkJodWsSx8zVrcye8Qn8c
obj_type: 22
source_url: https://wcnumqqrnwl4.feishu.cn/wiki/ODRUwP6DNivamIkNkHPcJX8PnEh
captured_at: 2026-05-19T18:34:54.276Z
---
# 实战演练：API接口与Agent的整合

实战演练：API接口与Agent的整合
AI 速览
试用
本文讨论了 API 接口与 Agent 整合的实战演练，重点介绍了文件上传接口的定义、不同语言（Go、Java、Python）下的核心实现。关键要点包括：1.接口定义：文件上传接口用于上传文档到知识库，请求方法为 POST /api/upload （multipart/form-data），响应字段包含 fileName、filePath、fileSize。2.Go 语言实现：代码路径为 SuperBizAgent/internal/controller/chat/chat_v1_file_upload.go，先保存文件到本地，再检查数据库中是否有元数据一样的文件，若有则删除，接着创建知识库 Agent 的执行器并执行向量化，最后构造返回结构体。3.Java 语言实现：代码路径为 SuperBizAgent/src/main/java/org/example/controller/FileUploadController.java，先保存文件到本地，然后调用 vectorIndexService.indexSingleFile 对文件进行索引存储，最后构造返回结构体。4.Python 语言实现：代码路径为 app/api/[file.py](file.py)，先验证文件名和扩展名，规范化文件名，保存文件到 uploads/ 目录，若同名文件已存在则覆盖更新，调用 vector_index_service.index_single_file 对文件进行向量化索引存储，最后构造响应结构体。5.向量索引核心流程：index_single_file 接收文件路径后完成读取、删旧、分片、入库全流程。6.文件大小限制：Python 实现中文件大小最大为 10MB。7.支持文件格式：Python 实现中仅支持 .txt 和 .md 格式的文件。
展开
项目使用goframe作为web框架，如果想了解API定义到提供服务的流程，先看： 📄 下面实验演练里面的小试牛刀：使用goframe框架3分钟实现一个http接口
小试牛刀：使用goframe框架3分钟实现一个http接口
文件上传接口的定义
该接口用于上传文档到知识库中，便于后续召回使用
请求方法： POST /api /upload （ multipart/form-data ）
multipart/form-data ：是 HTTP 请求的一种内容类型（Content-Type）， 用于在表单中上传文件或二进制数据。
请求字段：
字段名
类型
描述
响应字段：
字段名
类型
描述
fileName
string
保存的文件名
filePath
string
文件保存路径
fileSize
int64
文件大小（字节）
示例：
代码块
Bash
复制
# 用curl上传一个 Markdown 文件
# -F 参数会自动设置 multipart/form-data 格式
# @ 符号后面跟文件的绝对路径或相对路径
curl -X POST http://localhost:6872/api/upload \
-F "file=@README.md"
# 响应
{
"message": "OK",
"data": {
"fileName": "README.md",
"filePath": "/path/to/saved/file/example.txt",
"fileSize": 1024
}
