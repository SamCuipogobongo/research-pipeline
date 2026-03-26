# Research Pipeline

A Claude Code skill that turns any topic into a structured knowledge base in ~2 hours.

Built on the IPO model: **Collect** (manual) -> **Digest** (automated) -> **Express** (automated).

## How It Works

```
You collect articles, videos, transcripts about a topic
    |
    v
Upload them as Markdown to a Google NotebookLM notebook
    |
    v
This skill generates 20+ research questions
    |
    v
Queries NotebookLM for source-grounded answers (no hallucination)
    |
    v
Saves all Q&A locally as Markdown files
    |
    v
Generates content: outlines, articles, scripts, tweet threads
```

NotebookLM is powered by Gemini and answers exclusively from your uploaded documents, with citations. Claude Code handles the question generation, batch querying, and content synthesis. You get the best of both: Gemini's grounded retrieval + Claude's reasoning.

## Install

```bash
# Clone into your Claude Code skills directory
git clone https://github.com/samcuipogobongo/research-pipeline.git .claude/skills/research-pipeline
```

First time you run `/research-pipeline`, it will automatically:
1. Install [notebooklm-skill](https://github.com/PleasePrompto/notebooklm-skill) (NotebookLM browser automation)
2. Install [video-downloader](https://github.com/downloader-mcp/video-downloader-mcp) MCP server
3. Install [whisper](https://github.com/openai/whisper) CLI (local speech-to-text)
4. Install [yt-dlp](https://github.com/yt-dlp/yt-dlp) (video downloader)
5. Guide you through Google account login for NotebookLM
6. Show you a quick start guide

## Usage

### Digest: Research a topic

```
/research-pipeline digest "AI Agent frameworks" --notebook-url https://notebooklm.google.com/notebook/xxx
```

Generates 20+ questions across 4 dimensions (fundamentals, deep analysis, practical methods, trends), queries NotebookLM, saves all Q&A to `research-data/<topic>/qa/`.

### Express: Generate content

```
/research-pipeline express "AI Agent frameworks" --format outline
```

Formats: `outline` | `article` | `script` | `threads` | `slides` | `all`

### Full pipeline

```
/research-pipeline full "AI Agent frameworks" --notebook-url https://notebooklm.google.com/notebook/xxx
```

Runs digest + express in sequence.

## Before First Use: Collect Your Sources

The collect phase is manual (see [SOP](sop/sop-research-collect.md)). You gather content from multiple platforms and convert to Markdown:

| Source | Tool |
|--------|------|
| YouTube | YouTube to NotebookLM plugin (Chrome) |
| Twitter / WeChat / blogs | Obsidian Web Clipper |
| Feishu docs | Cloud Document Converter (Chrome) |
| Bilibili / podcasts / Douyin | Get Biji (getbiji.com) |
| Any video file | `whisper` CLI (auto-installed) |

Then upload all Markdown files to a NotebookLM notebook.

## Data Structure

```
research-data/
  <topic-slug>/
    qa/
      questions.md       # Generated question list
      answers/            # One file per Q&A
      summary.md          # Key findings + index
    output/
      outline.md          # Xmind-compatible outline
      article.md          # Long-form article
      script.md           # Speaking script
      threads.md          # Tweet thread
    meta.json             # Project metadata
```

## File Structure

```
research-pipeline/
  SKILL.md          # Skill definition (read by Claude Code)
  setup.sh          # Auto-installs all dependencies
  sop/              # Manual operation guides
    sop-research-collect.md
  .gitignore
  README.md
```

## Limitations

- NotebookLM free tier: ~50 queries/day
- Document upload to NotebookLM must be done manually
- Max 300 documents per NotebookLM notebook

## Credits

Inspired by [@longdechen12](https://x.com/longdechen12)'s "3-hour domain mastery" workflow. Core idea: **Use AI for research, use humans for expression.**

## License

MIT
