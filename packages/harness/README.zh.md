# RevisionCheck · 论文返修核查

[![Indexed on TensorBlock MCP Index](https://mcp-index.tensorblock.co/v1/servers/github-gifts1912-revisioncheck-c3d81d19/badge.svg)](https://www.tensorblock.co/mcp/servers/github-gifts1912-revisioncheck-c3d81d19)

论文返修核查：逐条核对审稿意见、回复和两版稿件，验证原文引句并标出缺乏依据的回复。提交前由作者复核，本机处理。

打开「更多工具」时，插件会按需向智元视界请求并缓存工具清单。请求包含插件名、版本、语言、宿主、系统和展示配置，不含工作区路径、文件或对话内容。

从 Harness 本机工作区的文档预览工具栏进入，右下角可体验内置示例。文件路径相对当前工作区，输出目录需已存在。确认操作请在本机页面执行。

操作顺序　index → candidates → verify → export

### 核对返修

原稿和修订稿用 DOCX，意见与回复也可用 UTF-8 文本。每位审稿人单列一行 `Reviewer 1`，分条使用 `1. 说明理由`。支持原始或最终修订视图。遇到重号时，用段落序号手动关联回复。意见可按字符偏移继续拆分。

先查看候选片段。引文传给当前模型前需人工检查匿名化结果并授权。每包最多 5 项，每段最多 600 字，授权 15 分钟。核验字段由 `describe` 列出。引用定位仅证明文字出处，不能替作者确认科学结论。未定位的图片或图表内容需人工核对。导出报告含稿件文字，请妥善保管。
