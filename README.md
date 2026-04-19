<h1 align="center">開發工具筆記</h1>

<p align="center">
  <strong><span style="color:#c4b5fd;">CLAUDE</span></strong>
  <span style="color:#cbd5e1;"> / </span>
  <strong><span style="color:#99f6e4;">AI</span></strong>
  <span style="color:#cbd5e1;"> / </span>
  <strong><span style="color:#7dd3fc;">TOOLS</span></strong>
  <span style="color:#cbd5e1;"> / </span>
  <strong><span style="color:#fb7185;">SKILLS</span></strong>
  <span style="color:#cbd5e1;"> / </span>
  <strong><span style="color:#fbbf24;">CLI</span></strong>
</p>

<p align="center">
  AI 工具、開發工具與終端機配置的使用筆記。
</p>

## 上專案先看這個

新 repo 的起手式：`.claude/` 目錄骨架、`@import` 模組化寫法、常見誤解。

<strong><span style="color:#c4b5fd;">[專案 .claude/ 結構](docs/claude/claude-project-structure.md)</span></strong>

---

## CLAUDE

| 文件 | 內容 |
| --- | --- |
| <strong><span style="color:#c4b5fd;">[CLAUDE.md 私人全域持久指令](docs/claude/claude-global-config.md)</span></strong> | 私人全域 persistent instructions，換電腦可直接複製 |
| <strong><span style="color:#c4b5fd;">[專案 .claude/ 結構](docs/claude/claude-project-structure.md)</span></strong> | 新專案的 `.claude/` 目錄骨架、@import 模組化、常見誤解 |
| [`CLAUDE.md`](configs/claude/CLAUDE.md) | 目前使用的全域指令檔，複製到 `~/.claude/` 即可 |

## AI

| 文件 | 內容 |
| --- | --- |
| <strong><span style="color:#99f6e4;">[Claude Code + Codex 安裝與指令](docs/ai/claude-codex-install.md)</span></strong> | 安裝流程、`/codex:setup`、常用 review 指令與使用情境 |
| <strong><span style="color:#99f6e4;">[Claude Code Skills 安裝與使用](docs/ai/claude-skills.md)</span></strong> | Skill 搜尋、安裝、管理與本專案使用的 skill |

## TOOLS

| 文件 | 內容 |
| --- | --- |
| <strong><span style="color:#7dd3fc;">[port-whisperer 連接埠工具](docs/tools/port-whisperer.md)</span></strong> | 查看、清理佔用 port 的程式，常用指令與使用情境 |

## SKILLS

| 文件 | 內容 |
| --- | --- |
| <strong><span style="color:#fb7185;">[常用 Skills 整理](docs/skills/common-skills.md)</span></strong> | 本機常備 20 個 skill 的分類表、來源與用途說明 |
| <strong><span style="color:#fb7185;">[Codebase Review Skill](docs/skills/codebase-review-skill.md)</span></strong> | 全 codebase code review，平行 subagent 分區掃描，產出 markdown 報告 |
| [`SKILL.md`](configs/skills/codebase-review/SKILL.md) | 原始 skill 檔，複製到 `~/.agents/skills/codebase-review/` 即可 |
| [`install-skills.sh`](scripts/skills/install-skills.sh) | 一鍵安裝常備 skill，已裝會自動跳過 |

## CLI

| 文件 | 內容 |
| --- | --- |
| <strong><span style="color:#fbbf24;">[Claude 終端機樣式設定](docs/cli/claude-statusline.md)</span></strong> | `statusLine` 本機設定、顯示內容、其他 Mac 一鍵安裝 |
| [`statusline-command.sh`](scripts/claude-statusline/statusline-command.sh) | 可攜版 status line 腳本 |
| [`install-statusline.sh`](scripts/claude-statusline/install-statusline.sh) | 將 status line 安裝到 `~/.claude/` 的一鍵腳本 |