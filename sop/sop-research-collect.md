# SOP: 研究采集（喂料）

> 领域研究流水线的前置步骤。将多平台信息源统一转为 Markdown，上传到 NotebookLM。

## 目标

打破信息壁垒（平台壁垒、付费壁垒、媒介壁垒），把所有内容转为 AI 最擅长理解的 Markdown 格式。

## 预计耗时

30 分钟 ~ 1 小时

---

## 工具清单

| 来源类型 | 工具 | 安装/获取方式 |
|----------|------|---------------|
| YouTube 视频 | YouTube to NotebookLM 插件 | Chrome Web Store 搜索安装 |
| 推特/公众号/网页 | Obsidian 剪藏助手 | Obsidian 插件市场 |
| 飞书文档（有权限） | Cloud Document Converter | Chrome Web Store |
| B站/小宇宙/抖音（链接） | Get笔记 | getbiji.com |
| 抖音（批量） | 自建脚本 或 Claude Code + agent-reach | 见下方说明 |
| 无链接视频 | 下载狗/GreenVideo + 通义听悟 | 各平台官网 |
| 本地视频文件 | whisper CLI | `pip install openai-whisper` |

---

## 操作步骤

### Step 1: 确定采集范围

在开始采集前，明确：
- [ ] 研究主题是什么？
- [ ] 要覆盖哪些信息源？（博主、关键词、平台）
- [ ] 大概需要多少篇素材？（建议 20-100 篇起步）

### Step 2: 按来源类型采集

#### A. 网页类（文章/帖子）

**推特长文 / 公众号 / 普通网页**
1. 安装 Obsidian 剪藏助手
2. 打开目标页面 → 点击剪藏按钮 → 自动保存为 Markdown
3. 批量场景：搭建 RPA 程序自动遍历页面并剪藏

**飞书文档（有权限限制的）**
1. 安装 Cloud Document Converter 插件
2. 打开飞书文档 → 使用插件导出为 Markdown

#### B. 视频类

**YouTube**
- 安装 YouTube to NotebookLM 插件
- 可一键导入某博主全部视频逐字稿到 NotebookLM
- 也可按关键词搜索后逐个导入

**B站 / 小宇宙 / 抖音（有链接）**
- 把链接发给 Get笔记，提取逐字稿
- 抖音：Get笔记支持一键提取博主全部逐字稿（在线）

**无链接 / 本地视频（兜底方案）**
1. 用下载狗 / GreenVideo 下载视频文件
2. 方案 A：上传到通义听悟提取文字
3. 方案 B：本地用 whisper 转录
   ```bash
   whisper "video.mp4" --model medium --language zh --output_format txt
   ```

### Step 3: 统一整理

1. 所有采集的 Markdown 文件放到一个目录
2. 检查文件质量：是否有乱码、截断、格式错误
3. 文件命名建议：`<来源>-<标题简写>.md`

### Step 4: 上传到 NotebookLM

1. 打开 [NotebookLM](https://notebooklm.google.com)
2. 创建新 Notebook（以研究主题命名）
3. 点击 "Add sources" → 上传所有 Markdown 文件
4. 上限：每个 Notebook 最多 300 个文档
5. 记录 Notebook URL，后续传给 `/research-pipeline digest`

---

## 注意事项

- NotebookLM 文档上传必须手动，无法自动化
- YouTube to NotebookLM 插件可直接导入，无需手动下载再上传
- 采集数量建议：宁多勿少，知识库越厚后续研究起点越高
- 视频转文字优先用平台自带字幕，质量优于 ASR

## 后续步骤

采集完成并上传到 NotebookLM 后，运行：

```
/research-pipeline digest "<主题>" --notebook-url <你的NotebookLM链接>
```
