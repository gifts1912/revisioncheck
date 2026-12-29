# Manuscript Revision Review · RevisionCheck

Manuscript Revision Review — Cross-check reviewer comments against replies and manuscript edits. Verify quotes and flag unsupported claims. Local processing on your computer.

[中文使用指南](packages/harness/README.zh.md) · [English guide](packages/harness/README.md) · [Zhiyuan Vision tools](https://www.zhiyuanv.com/software.html?lang=en)

## Try it in DeepSeek Harness

Load the two DOCX files, comments and letter. Verify each quotation in the source and resolve missing evidence before export.

[See the walkthrough](https://www.zhiyuanv.com/en/deepseek-harness-revisioncheck-plugin.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=revisioncheck)

导入两版 DOCX 和意见、回复材料。核对每条引句与原文，检查无法定位的证据后再导出。

[操作教程](https://www.zhiyuanv.com/deepseek-harness-revisioncheck-plugin.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=revisioncheck)

## Install

```bash
dsh plugin --profile web add dsh-revisioncheck
```

Use DeepSeek Harness 0.4.0-rc.1. Choose the profile you run, close it before installation, then restart it. Each profile has its own plugin list.

```bash
dsh plugin --profile web add dsh-revisioncheck@0.1.2
```

For Desktop, start it once, quit it fully, then install into its desktop profile.

```bash
dsh plugin --profile desktop add dsh-revisioncheck@0.1.2
```

If your registry has not picked up the release or your package manager delays new versions, download the [release archive](https://github.com/gifts1912/revisioncheck/releases/download/v0.1.2/dsh-revisioncheck-0.1.2.tgz). From the folder containing that file, run the following command for the web profile. Replace web with desktop for the desktop application.

```bash
dsh plugin --profile web add ./dsh-revisioncheck-0.1.2.tgz
```

![RevisionCheck demo](assets/demo-revisioncheck-en.gif)

## Features

- Cross-check reviewer comments against replies and manuscript edits
- Verify quotes and flag unsupported claims
- Process files locally without uploading source data

## Example

Open a local workspace in Harness. Click Try Demo in the welcome area to explore the sample in the right panel. For your own work, open the plugin from the document preview toolbar. Use paths relative to the open workspace and review any confirmation in the panel before allowing a write.

Opening More tools requests and caches a list from ZhiyuanV as needed. It sends the plugin name, version, language, host, OS and display settings. Workspace paths, files and conversations stay out of this request.

## Uninstall

Close the running profile before removing the package. Use the same profile you chose when installing.

```bash
dsh plugin --profile web remove dsh-revisioncheck
```

## 中文安装

论文返修核查 · RevisionCheck 适用于 DeepSeek Harness 0.4.0-rc.1。网页端和桌面端的插件分别安装。请先关闭对应的应用，按上方步骤安装，重启后点击「体验示例」。可在工作台右上角打开「更多工具」查看产品目录。

## RevisionCheck · 论文返修核查

论文返修核查：逐条核对审稿意见、回复和两版稿件，验证原文引句并标出缺乏依据的回复。提交前由作者复核，本机处理。

打开「更多工具」时，插件会按需向智元视界请求并缓存工具清单。请求包含插件名、版本、语言、宿主、系统和展示配置，不含工作区路径、文件或对话内容。

从 Harness 本机工作区的文档预览工具栏进入，右下角可体验内置示例。文件路径相对当前工作区，输出目录需已存在。确认操作请在本机页面执行。

操作顺序　index → candidates → verify → export

### 核对返修

原稿和修订稿用 DOCX，意见与回复也可用 UTF-8 文本。每位审稿人单列一行 `Reviewer 1`，分条使用 `1. 说明理由`。支持原始或最终修订视图。遇到重号时，用段落序号手动关联回复。意见可按字符偏移继续拆分。

先查看候选片段。引文传给当前模型前需人工检查匿名化结果并授权。每包最多 5 项，每段最多 600 字，授权 15 分钟。核验字段由 `describe` 列出。引用定位仅证明文字出处，不能替作者确认科学结论。未定位的图片或图表内容需人工核对。导出报告含稿件文字，请妥善保管。

## Distribution

The prebuilt Harness plugin is in [packages/harness](packages/harness). See [license terms](packages/harness/LICENSE.md). This independent plugin is published by Zhiyuan Vision.

## Local MCP and CLI

Node.js 24 or newer is required. Inspect the command list before using real files. Run this in a directory you control.

```bash
npx -y revisioncheck-mcp@0.1.2 describe
npx -y revisioncheck-mcp@0.1.2 serve --open
```

Use `npx -y revisioncheck-mcp@0.1.2 mcp` for stdio. To register with one of Cursor, Claude Code or Codex, use `npx -y revisioncheck-mcp@0.1.2 install --hosts cursor`, substituting `claude-code` or `codex` as needed. Use `uninstall` with the same host to remove registration. The local panel uses paths relative to the current workspace. Confirm any writes in the panel. The standalone CLI cannot observe live Harness sessions. Skill-only installations have no direct access to your computer.

## 本机使用

在自己的测试工作区中运行，先试用内置示例。需要实时会话的功能只能在支持的 Harness 宿主内使用，独立模式仅处理已提供的本地资料或离线记录。确认写入前请核对范围和目标目录。不要将凭据、私人会话或原始名单粘贴到外部服务。遇到问题时请在 [Issues](https://github.com/gifts1912/revisioncheck/issues) 提供版本、复现步骤与脱敏示例。

![RevisionCheck 中文示例](assets/demo-revisioncheck-zh.gif)

## DeepSeek Harness

[如何逐条核对审稿回复与论文返修稿？](https://www.zhiyuanv.com/deepseek-harness-revisioncheck-plugin.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=revisioncheck) · [科研论文返修](https://www.zhiyuanv.com/deepseek-harness-research-workflows.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=revisioncheck)

点击「体验示例」，找到意见 P1-1。 这条意见对应的文本未修改。先读原文上下文，再判断回复是否需要补充。

[Does the revised manuscript match the reviewer response?](https://www.zhiyuanv.com/en/deepseek-harness-revisioncheck-plugin.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=revisioncheck) · [Manuscript revision](https://www.zhiyuanv.com/en/deepseek-harness-research-workflows.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=revisioncheck)

Run the example and locate reviewer point P1-1. The corresponding text is unchanged. Read the surrounding passage before revising your response.

[More local tools by Zhiyuan Vision](https://www.zhiyuanv.com/software.html?utm_source=github_crosspromo)
