---
title: "常见问题汇总（持续更行中）"
wiki_token: FvpbwAqhriWH2EkNb4hcLQ44nic
obj_token: BAtddHaYioU077xvRlfceN9vn2B
obj_type: 22
source_url: https://wcnumqqrnwl4.feishu.cn/wiki/FvpbwAqhriWH2EkNb4hcLQ44nic
captured_at: 2026-05-19T18:34:54.276Z
---
# 常见问题汇总（持续更行中）

常见问题汇总（持续更行中）
AI 速览
试用
本文讨论了常见问题汇总，涵盖了在运行 Java 项目、学习项目、下载源码、插件使用、项目管理、工具连接、报错处理等方面遇到的问题及解决办法。关键要点包括：1.make init 失败：因终端不是 git bash，需换成 git bash 运行；若 git bash 无 make 和 gcc 工具，下载 GNUwin32 - make 工具并配置系统环境变量。2.执行乱码：是字符集问题，按指定路径修改即可。3.学习时间：静下心看文档，有问题在话题群提问或划词评论，2 周可学完。4.源码下载：在上面目录的实战演练里下载。5.Python 版本：会推出，langchain 正在开发中。6.Prometheus 连接失败：项目中 prometheus 给的是 localhost，本地未启动会失败，Go 版本可让 AI 软件修改函数 mock 数据，Java 版本把 mock - enabled 改成 true。7.docker 拉镜像报错：Docker Desktop 4.x 版本默认启用 containerd 拉取镜像，网络抖动会报 MediaType 错误，取消勾选相关选项并重启 docker 后尝试重新 make init。
展开
1.windows跑java项目make init失败
这是因为你的终端不是git bash。请把终端换成git bash运行:
https://blog.csdn.net/w8y56f/article/details/127152802
如果连接跳转失败，就copy路径查询！！
•
gie bash可能不带make和gcc工具，所以make命令也不成功
•
这时只需要下载GNUwin32-make工具就行，然后将其bin目录配置到系统环境变量中
•
即可在gitbash命令行中使用make命令
2.windows跑java项目执行乱码
这是字符集的问题，按照下面路径修改即可：
