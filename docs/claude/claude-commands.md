<h1 align="center">Claude Code 常用指令</h1>

<p align="center">
  <strong><span style="color:#c4b5fd;">slash commands</span></strong>
  <span style="color:#cbd5e1;"> / </span>
  <strong><span style="color:#c4b5fd;">prefixes</span></strong>
  <span style="color:#cbd5e1;"> / </span>
  <strong><span style="color:#c4b5fd;">thinking</span></strong>
</p>

<p align="center">
  在 Claude Code 對話視窗裡會常用到的 slash command、特殊前綴與思考強度關鍵字整理。
</p>

## 這是什麼

Claude Code 的輸入框除了打一般訊息，還吃幾種特別寫法：

- **Slash command**：`/` 開頭，叫 Claude Code 做某個內建動作
- **特殊前綴**：`!`、`#`、`@` 開頭，分別做 bash、存記憶、引用檔案
- **思考強度關鍵字**：訊息裡加 `think` / `ultrathink` 等字觸發 extended thinking

這份筆記把我每天會用到的整理出來。

## 特殊前綴

| 前綴 | 作用 | 範例 |
| --- | --- | --- |
| `!` | 在目前 session 跑 shell 指令，輸出進對話 context | `!git status` |
| `#` | 把這段話存到 memory，按下會問你要存哪一層 | `# 這個 repo 的部署走 GitHub Actions` |
| `@` | 引用檔案或資料夾給 Claude 讀 | `@src/api/routes.ts 幫我加一個 endpoint` |
| `/` | 觸發 slash command | `/clear` |

補充：

- `!` 比讓 Claude 自己跑 Bash 快，輸出完整留在對話裡，互動式指令（`gcloud auth login`、`ssh`）必須用這個
- `#` 是你主動讓 Claude 記事；Claude 自己判斷要記的不需要下 `#`
- `@` 可以一次寫多個，也可以接資料夾（`@docs/`）

## 思考強度關鍵字

在訊息裡（放前面最保險）加這些關鍵字，Claude 會進入 extended thinking，thinking budget 由低到高：

| 關鍵字 | 強度 |
| --- | --- |
| `think` | 低，簡單問題先想一下 |
| `think hard` | 中 |
| `think harder` | 高 |
| `ultrathink` | 最高，重設計、難 debug 用 |

不加任何關鍵字就是一般回覆，不跑 extended thinking。強度越高 token 花越多、回覆越慢，沒必要別亂用。

## 常用 slash commands

### 對話控制

| 指令 | 拿來做什麼 |
| --- | --- |
| `/clear` | 清空對話 context，等於開新 session |
| `/compact` | 壓縮目前對話，保留摘要繼續聊，context 快滿時用 |
| `/context` | 顯示目前 context 用量分佈，看 system prompt、tools、對話各佔多少 |
| `/resume` | 列出過去 session 挑一個接著聊 |
| `/rename` | 幫目前 session 改名，方便之後 `/resume` 找回來 |
| `/cost` | 看目前這個 session 花了多少 token 與費用 |
| `/status` | 顯示目前模型、工作目錄、權限模式等狀態 |

另外按 `Esc Esc` 會跳出歷史訊息清單，選一則跳回去重編重跑，之後的對話會被截掉，也是縮 context 的一招。

### 專案與設定

| 指令 | 拿來做什麼 |
| --- | --- |
| `/init` | 在目前資料夾生一份 `CLAUDE.md` 骨架 |
| `/memory` | 開編輯器改 `CLAUDE.md`，可選全域或專案那層 |
| `/config` | 開互動選單調 Claude Code 設定 |
| `/permissions` | 看或改目前允許的工具與指令 |
| `/doctor` | 診斷安裝與環境，升級或裝壞時先跑這個 |

### 模型

| 指令 | 拿來做什麼 |
| --- | --- |
| `/model` | 切換模型（Opus / Sonnet / Haiku） |
| `/fast` | 切到 fast mode，使用 Opus 4.6，輸出更快 |

### Agents / Skills / Hooks / MCP

| 指令 | 拿來做什麼 |
| --- | --- |
| `/agents` | 管理 subagent，看清單、建新的、改設定 |
| `/hooks` | 管理 hooks |
| `/mcp` | 看已連線的 MCP server 狀態 |

Skill 沒有專屬 slash command，直接打 `/<skill-name>` 就會觸發，例如 `/codebase-review`。

### GitHub 與 PR

| 指令 | 拿來做什麼 |
| --- | --- |
| `/review` | 請 Claude review 目前 diff 或指定檔案 |
| `/pr_comments` | 讀取目前 branch 對應 PR 的 comment |

### 其他

| 指令 | 拿來做什麼 |
| --- | --- |
| `/help` | 列出所有 slash command |
| `/login` / `/logout` | 切換或登出帳號 |
| `/bug` | 回報 bug 給 Anthropic |
| `/release-notes` | 看目前版本的 release notes |

## 自訂 slash command

把 markdown 檔放進 `.claude/commands/<name>.md`（專案層）或 `~/.claude/commands/<name>.md`（全域），打 `/<name>` 就會觸發，內容會當成 prompt 送進去。

例：`.claude/commands/deploy-check.md` → `/deploy-check`

細節看 [專案 .claude/ 結構](claude-project-structure.md)。

## 什麼時候用

- context 爆了 → 先 `/context` 看誰佔最多，再決定 `/compact` 留摘要、`Esc Esc` 砍後段、或 `/clear` 整個重來
- 要接續之前的工作 → `/resume`
- 剛剛問錯方向想回頭改 → `Esc Esc` 跳回那則重編
- 只想跑一次 shell、不需要 Claude 思考 → `!` 前綴
- 要 Claude 記一件事 → `#` 前綴
- 要 Claude 看某個檔 → `@` 前綴，比貼 path 準確
- 遇到難題、重大設計決定 → 訊息加 `ultrathink`
- 不確定現在用什麼模型 → `/status` 或看 status line
- 自己常打的一串 prompt → 寫成 custom slash command

## 補充

- slash command 會在輸入框彈出 autocomplete，打 `/` 之後按方向鍵選
- `@` 也會跑 fuzzy 檔名 autocomplete
- 想改指令行為或新增自己的，看 [專案 .claude/ 結構](claude-project-structure.md) 的 `commands/` 段落
