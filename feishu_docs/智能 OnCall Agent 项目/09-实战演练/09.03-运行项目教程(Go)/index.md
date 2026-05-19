---
title: "运行项目教程(Go)"
wiki_token: XO4zwvnMRiWquKkil9icv2Mpncb
obj_token: XyBBdHI04o96CTxSMCxchlb1nDg
obj_type: 22
source_url: https://wcnumqqrnwl4.feishu.cn/wiki/XO4zwvnMRiWquKkil9icv2Mpncb
captured_at: 2026-05-19T18:34:54.276Z
---
# 运行项目教程(Go)

运行项目教程(Go)
AI 速览
试用
本文讨论了 Go 项目的运行教程，涵盖配置修改、数据库和前后端启动、目录结构介绍以及单独运行 Agent 的注意事项等内容，关键要点包括：1.配置修改 ：配置文件路径为 SuperBizAgent/manifest/config/config.yaml，需按《环境准备教程 - 项目配置》步骤修改。2.启动向量数据库 milvus ：进入 manifest/docker 目录，使用 docker compose up -d 一键启动所有依赖，停止则用 docker compose down。3.启动后端 ：在项目目录下执行 go run main.go 启动后端。4.启动前端 ：进入 SuperBizAgent/SuperBizAgentFrontend 目录，赋予 [start.sh](start.sh) 执行权限并运行，前端地址为 http://localhost:8080/。5.整体目录结构 ：项目主要分为存放 agent、单独运行 agent 测试、对外 api 接口实现、配置文件和 docker 依赖、前端代码等几个大块。6.单独运行 Agent ：若想单独运行 SuperBizAgent/internal/ai/cmd 下的某个 Agent，需把 config 文件复制到对应目录。
展开
配置修改
配置文件路径： SuperBizAgent/manifest/config/config.yaml
按照《环境准备教程-项目配置》的步骤，修改配置文件
启动向量数据库milvus
代码块
Bash
复制
# 进入manifest/docker目录
cd manifest/docker
# 一键启动所有依赖
docker compose up -d
# 如果想要停止，则在这个目录使用 docker compose down
启动成功示意图
启动后端
代码块
Bash
复制
go run main.go
