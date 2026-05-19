---
title: "环境准备教程"
wiki_token: X2sZwEfQAi2uspkpc1tc6lQTn0f
obj_token: FTKYdU8r4oVmV3x677xckBVenFf
obj_type: 22
source_url: https://wcnumqqrnwl4.feishu.cn/wiki/X2sZwEfQAi2uspkpc1tc6lQTn0f
captured_at: 2026-05-19T18:34:54.276Z
---
# 环境准备教程

本文讨论了环境准备教程，涵盖编辑器、Go、Java、docker 等的安装，大模型开通及项目配置等内容。关键要点包括：1.编辑器安装：Go 编辑器 Goland 可从官网（https://www.jetbrains.com/go/download/）按电脑对应版本安装，还需安装 Goland Eino - Dev 插件；Java 编辑器 IDEA 可从官网（https://www.jetbrains.com/idea/download/）按对应版本安装。2.Go 安装及配置：Go 安装可参考（https://goframe.org/docs/install - go/index），Go module 配置参考（https://goframe.org/docs/install - go/go - module）。3.docker 安装及镜像源修改：docker 安装可根据电脑类型参考（https://www.runoob.com/docker/windows - docker - install.html），修改镜像源有特定的配置内容。4.大模型开通：Go 版本默认用字节的大模型，在火山云新注册送 50w token，需创建 api key 并开通 DeepSeek - V3.1 和 Doubao - embedding 模型；Java 版本默认用阿里的大模型，在阿里云新注册免费送 token，创建 api key 后可直接使用。5.CLS MCP 配置：登陆腾讯云（https://console.cloud.tencent.com/）创建密钥，进入 CLS MCP 配置页面（https://cloud.tencent.com/developer/mcp/server/11710）进行配置，保存返回的 URL。6.项目配置（Go 版本）：在 SuperBizAgent/manifest/config/config.yaml 中替换 api_key、file_dir、cls_mcp_url。7.项目配置（Java 版本）：在 SuperBizAgent/src/main/resources/application.yml 中替换红框内为阿里 api key，sse - endpoint 替换为 mcp 地址。
展开
编辑器安装
Go编辑器Goland安装
https://www.jetbrains.com/go/download/
进行官网按照你电脑的对应版本即可
Goland Eino-Dev插件安装
进入设置->插件，搜索eino，安装这个Eino Dev
Goland插件安装
Go 安装
Go安装：https://goframe.org/docs/install-go/index
Go module配置：https://goframe.org/docs/install-go/go-module
