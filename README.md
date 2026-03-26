# Research Pipeline

基于 [@longdechen12](https://x.com/longdechen12) 的「[3 小时摸透一个领域](https://x.com/longdechen12/status/2036816359343222971)」工作流方法论，用 Claude Code Skill 实现自动化。让你在 2 小时内把任何领域变成结构化知识库。

核心理念：**用 AI 做研究，用人做表达。**

IPO 模型：**采集**（手动）→ **消化**（自动）→ **表达**（自动）。

## 工作原理

```
你从各平台采集文章、视频、逐字稿
    |
    v
转为 Markdown 上传到 Google NotebookLM
    |
    v
本 Skill 自动生成 20+ 研究问题
    |
    v
向 NotebookLM 批量提问，获得有出处的答案（零幻觉）
    |
    v
所有问答保存为本地 Markdown 文件
    |
    v
生成内容：大纲、长文、口播逐字稿、推文线程
```

NotebookLM 基于 Gemini，只从你上传的文档中生成答案，带引用标注。Claude Code 负责生成问题、批量提问、内容合成。两者结合：Gemini 的溯源检索 + Claude 的推理能力。

## 安装

```bash
# 克隆到你的 Claude Code skills 目录
git clone https://github.com/samcuipogobongo/research-pipeline.git .claude/skills/research-pipeline
```

首次运行 `/research-pipeline` 时会自动：
1. 安装 [notebooklm-skill](https://github.com/PleasePrompto/notebooklm-skill)（NotebookLM 浏览��自动化）
2. 安装 [video-downloader](https://github.com/downloader-mcp/video-downloader-mcp) MCP 服务
3. 安装 [whisper](https://github.com/openai/whisper) CLI（本地语音转文字）
4. 安装 [yt-dlp](https://github.com/yt-dlp/yt-dlp)（视频下载器）
5. 引导你完成 Google 账号登录
6. 展示使用指南

## 使用方法

### Digest：研究一个领域

```
/research-pipeline digest "AI Agent 开发框架" --notebook-url https://notebooklm.google.com/notebook/xxx
```

自动生成 20+ 问题（覆盖基础认知、深度分析、实操方法、趋势机会 4 个维度），向 NotebookLM 提问，保存所有问答到 `research-data/<topic>/qa/`。

### Express：生成内容

```
/research-pipeline express "AI Agent 开发框架" --format outline
```

支持格式：`outline`（大纲）| `article`（长文）| `script`（口播逐字稿）| `threads`（推文线程）| `slides`（幻灯片大纲）| `all`（全部）

### 完整流水线

```
/research-pipeline full "AI Agent 开发框架" --notebook-url https://notebooklm.google.com/notebook/xxx
```

依次执行 digest + express。

## 首次使用前：采集素材

采集阶段为手动操作（详见 [SOP](sop/sop-research-collect.md)）。从多个平台采集内容并转为 Markdown：

| 来源 | 工具 |
|------|------|
| YouTube | YouTube to NotebookLM 插件（Chrome） |
| 推特 / 公众号 / 网页 | Obsidian 剪藏助手 |
| 飞书文档 | Cloud Document Converter（Chrome） |
| B站 / 小宇宙 / 抖音 | Get笔记（getbiji.com） |
| 任意视频文件 | `whisper` CLI（自动安装） |

采集完成后，将所有 Markdown 文件上传到 NotebookLM notebook。

## 数据结构

```
research-data/
  <topic-slug>/
    qa/
      questions.md       # 生成的问题列表
      answers/            # 每个问题的答案（单独文件）
      summary.md          # 关键发现 + 索引
    output/
      outline.md          # Xmind 兼容大纲
      article.md          # 长文
      script.md           # 口播逐字稿
      threads.md          # 推文线程
    meta.json             # 项目元数据
```

## 文件结构

```
research-pipeline/
  SKILL.md          # Skill 定义（Claude Code 读取）
  setup.sh          # 一键安装所有依赖
  sop/              # 手动操作指南
    sop-research-collect.md
  .gitignore
  README.md
```

## 限制

- NotebookLM 免费版：每天约 50 次查询
- 文档上传到 NotebookLM 需要手动操作
- 每个 NotebookLM notebook 最多 300 个文档

## License

MIT
