---
title: "让AI拥有调用工具的能力，Tool和MCP代码实战"
wiki_token: EeFjwUc9Ei2CfckWzxGcDHLcnCc
obj_token: RjwNdFnqgocKg4xNulqcdAGmngc
obj_type: 22
source_url: https://wcnumqqrnwl4.feishu.cn/wiki/EeFjwUc9Ei2CfckWzxGcDHLcnCc
captured_at: 2026-05-19T18:34:54.276Z
---
# 让AI拥有调用工具的能力，Tool和MCP代码实战

让AI拥有调用工具的能力，Tool和MCP代码实战
AI 速览
试用
本文讨论了让 AI 拥有调用工具的能力的代码实战，包括当前时间查询工具、腾讯云日志 MCP 工具的实现，以及让大模型使用工具的代码示例和可用工具介绍。关键要点包括：1.当前时间查询工具：按照 eino 框架规范组装接口，通过 NewGetCurrentTimeTool 函数创建获取当前时间的工具，能输出秒、毫秒、微秒级时间戳和可读格式时间。2.腾讯云日志 MCP 工具：通过 MCP Server 查询日志服务 CLS 中存储的日志数据，降低日志查询复杂度，需创建 SSE MCP 客户端并初始化，最后调用 GetTools 获取可用工具。3.大模型使用工具代码实战：核心代码在 SuperBizAgent/internal/ai/cmd/llm_tool_cmd/main.go，需创建大模型、可用工具并绑定到大模型，创建处理链并运行。4.可用工具：包括获取当前时间戳、根据地区名称搜索地区代码、根据主题名称搜索主题信息、搜索日志、自然语言转日志查询、获取当前系统时间等工具，用于日志搜索、地区信息查询和时间相关操作。
展开
前言
在《Tool 与 MCP 设计思路》一节中我们提到了几个工具，那么这一节我们就来手把手的写2个工具，并交给大模型使用。
核心代码目录： SuperBizAgent/internal/ai/tools
当前时间查询工具
那么就可以直接按照eino框架的规范，组装接口：
•
第一个参数是 toolName ，用于表示工具名
•
第二个参数是 toolDesc ，用于告诉大模型这个工具的功能
•
第三个参数是一个函数，里面写核心逻辑即可
代码块
Go
复制
// NewGetCurrentTimeTool 创建获取当前时间的工具
func NewGetCurrentTimeTool() tool.InvokableTool {
t, err := utils.InferOptionableTool(
"get_current_time",
"Get current system time in multiple formats. Returns the current time in seconds (Unix timestamp), milliseconds, and microseconds. Use this tool when you need to retrieve current system time for logging, timing operations, or timestamping events.",
func(ctx context.Context, input *GetCurrentTimeInput, opts ...tool.Option) (output string, err error) {
// 获取当前时间
now := time.Now()
// 计算各种时间格式
seconds := now.Unix()                                 // 秒
milliseconds := now.UnixMilli()                       // 毫秒
microseconds := now.UnixMicro()                       // 微秒
timestamp := now.Format("2006-01-02 15:04:05.000000") // 可读格式
// 构建输出
timeOutput := GetCurrentTimeOutput{
Success:      true,
Seconds:      seconds,
Milliseconds: milliseconds,
Microseconds: microseconds,
Timestamp:    timestamp,
Message:      "Current time retrieved successfully",
}
// 转换为JSON
jsonBytes, err := json.MarshalIndent(timeOutput, "", "  ")
if err != nil {
log.Printf("Error marshaling result to JSON: %v", err)
return "", err
}
return string(jsonBytes), nil
