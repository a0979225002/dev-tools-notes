<h1 align="center">常用 Skills 整理</h1>

<p align="center">
  <strong><span style="color:#fb7185;">SKILL</span></strong>
  <span style="color:#cbd5e1;"> / </span>
  <strong><span style="color:#fb7185;">CATALOG</span></strong>
  <span style="color:#cbd5e1;"> / </span>
  <strong><span style="color:#fb7185;">INSTALL</span></strong>
</p>

<p align="center">
  目前本機 `~/.agents/skills/` 常備的 20 個 skill，依用途分類，含來源與用途說明。
</p>

## 這是什麼

Claude Code 的 skill 是一包給 agent 用的專門知識與工作流程，觸發時 Claude 會讀 `SKILL.md` 載入該領域的操作規範。
這份筆記把目前裝在本機的 skill 依用途分類，列出每個的來源（`<owner>/<repo>@<skill>`）和實際在做什麼，方便：

- 換電腦要補裝時知道要裝什麼
- 搞不清楚某個 skill 在做什麼時來查
- 挑同類 skill 做取捨時有比較基準

一鍵安裝腳本：[`scripts/skills/install-skills.sh`](../../scripts/skills/install-skills.sh)（含「已裝就跳過」判斷）

## 安裝位置

```bash
~/.agents/skills/<skill-name>/    # 實體檔案（使用者層級 global）
~/.claude/skills/<skill-name>     # Claude Code 讀取用的 symlink，自動建立
```

- 加 `-g` 旗標：裝到 `~/.agents/skills/`（所有專案都能用）
- 不加 `-g`：裝到目前專案的 `.agents/skills/`

## Claude Code 開發

做 skill / agent / slash command / hook / MCP 串接相關的工作流。

| Skill | 來源 | 做什麼 |
| --- | --- | --- |
| `skill-creator` | `anthropics/skills@skill-creator` | 從零建立 skill、修改現有 skill、跑 eval 測 skill 表現與觸發準確度 |
| `skill-development` | `anthropics/claude-code@Skill Development` | 官方 skill 開發指南，寫 `SKILL.md` 的格式與 metadata 規範 |
| `agent-development` | `anthropics/claude-code@Agent Development` | 寫 sub-agent（`.claude/agents/*.md`）、設計 system prompt 與工具授權 |
| `command-development` | `anthropics/claude-code@Command Development` | 寫 slash command（`.claude/commands/*.md`）、參數與 frontmatter 規則 |
| `hook-development` | `anthropics/claude-code@Hook Development` | 寫 Claude Code hook（PreToolUse、PostToolUse、Stop 等），在 `settings.json` 掛 shell |
| `mcp-integration` | `anthropics/claude-code@MCP Integration` | 把 MCP server 串進 Claude Code，設定 `mcpServers` 與 scope |
| `mcp-builder` | `anthropics/skills@mcp-builder` | 從零蓋一個 MCP server（Python / TypeScript SDK），含 tools / resources / prompts |
| `find-skills` | `vercel-labs/skills@find-skills` | 搜尋 skills.sh 上的 skill、安裝、檢查更新 |

## 瀏覽器自動化 / 測試

讓 Claude 去網頁上做事或測 webapp。

| Skill | 來源 | 做什麼 |
| --- | --- | --- |
| `agent-browser` | `vercel-labs/agent-browser@agent-browser` | Rust 寫的 CLI 瀏覽器自動化，接 Chrome for Testing，用 accessibility tree + `@eN` ref 互動 |
| `use-my-browser` | `xixu-me/skills@use-my-browser` | 接手你現有 Chrome session 做 debug，處理登入態、DevTools 選到的元素、localhost app |
| `webapp-testing` | `anthropics/skills@webapp-testing` | webapp 黑箱測試流程，通常搭 `agent-browser` 或 Playwright 跑 E2E |

## 前端 / UI 品質

寫前端 code 或 review UI 品質時自動觸發。

| Skill | 來源 | 做什麼 |
| --- | --- | --- |
| `frontend-design` | `anthropics/skills@frontend-design` | 生出高設計品質的 React / HTML / CSS UI，避免 AI 常見的通用 / 呆板風格 |
| `vercel-react-best-practices` | `vercel-labs/agent-skills@vercel-react-best-practices` | Vercel 內部 React / Next.js 效能最佳實踐（data fetching、bundle、rendering） |
| `web-design-guidelines` | `vercel-labs/agent-skills@web-design-guidelines` | 依 Web Interface Guidelines 審查 UI code，看可及性、設計、UX |

## Code Review / Git / 文件

程式碼品質與文件撰寫。

| Skill | 來源 | 做什麼 |
| --- | --- | --- |
| `requesting-code-review` | `obra/superpowers@requesting-code-review` | 請 Claude 扮演 reviewer 看 PR diff，給第二意見 |
| `git-commit` | `github/awesome-copilot@git-commit` | 產符合 convention 的 commit message（看 diff 內容推斷 type） |
| `gh-cli` | `github/awesome-copilot@gh-cli` | `gh` CLI 專家（PR、issue、release、api 命令） |
| `documentation-writer` | `github/awesome-copilot@documentation-writer` | 用 Diátaxis 框架寫技術文件（tutorial / how-to / reference / explanation 分流） |

## 遊戲引擎

做遊戲時用的特化 skill。

| Skill | 來源 | 做什麼 |
| --- | --- | --- |
| `unity-ecs-patterns` | `wshobson/agents@unity-ecs-patterns` | Unity ECS / DOTS / Jobs / Burst 高效能寫法與 entity 大量運算優化 |
| `cocos-creator-3x-cn` | `zpqq132555/skills@cocos-creator-3x-cn` | Cocos Creator 3.8 中文開發指南（component / 生命週期 / tween / 物件池 / 可試玩廣告） |

## 安裝單一 skill

```bash
# 名稱沒空格
npx skills add <owner>/<repo>@<skill> -g -y

# 名稱有空格要用引號，例如 anthropics/claude-code 的幾個
npx skills add 'anthropics/claude-code@Skill Development' -g -y
```

## 一鍵安裝全部

```bash
bash scripts/skills/install-skills.sh
```

腳本會遍歷上面所有 skill，檢查 `~/.agents/skills/<name>/` 是否已存在，已裝就跳過，沒裝才跑 `npx skills add`，最後印出 `installed / skipped / failed` 統計。

## 補充

- 看本機目前裝了哪些 skill：`npx skills list -g`
- 全部更新到最新版：`npx skills update -g`
- 移除某個 skill：`npx skills remove <name>`
- Skill 名稱與資料夾名可能不同（例如 `Skill Development` → `skill-development`）
- 有些 skill 實際觸發字很寬（例如 `frontend-design` 幾乎只要提到 UI 就會觸發），用之前可以先讀 `~/.agents/skills/<name>/SKILL.md` 的 description 確認觸發條件
