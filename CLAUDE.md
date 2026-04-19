# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## 這個 repo 是什麼

純筆記型 repo，沒有 build / test / lint，也沒有執行時期程式。內容是繁體中文寫的 AI / 開發工具 / 終端機設定使用筆記，搭配少量可攜設定檔與安裝腳本。

日常動作就兩種：**新增或修改 `docs/` 下的 markdown**、**更新 `README.md` 分類表格的連結**。腳本 (`scripts/*.sh`) 只在手動測試時用 `bash` 直接跑。

## 目錄對應關係

README 的每個分類 (`## AI` / `## TOOLS` / `## CLAUDE` / `## SKILLS` / `## CLI`) 同時對應三處：

- `docs/<category>/` — 教學型 markdown 筆記（主要內容）
- `configs/<category>/` — 可攜設定檔原始版本，設計為複製到 `~/.claude/`、`~/.agents/skills/` 等位置即可使用
- `scripts/<category>/` — 對應的安裝或輔助腳本

新增一份筆記通常要同時在這三處判斷是否需要對應檔案，並在 README 對應分類的表格補上連結。

另外兩個特別目錄：

- `.agents/skills/` — 從外部（目前只有 `github/awesome-copilot`）安裝進來的 skill，由 `skills-lock.json` 追蹤來源與 hash，不要手動編輯
- `.claude/` — Claude Code 本機設定，視情況可被 git 追蹤

## README 維護規則

每個工具、設定或主題都獨立寫一份 doc，以教學風格撰寫（使用 `/documentation-writer` skill），並在 README 對應分類的表格中加上連結。
全部使用繁體中文撰寫。

`docs/` 依 README 的分類建立子目錄，新增文件時放到對應的子目錄：
- `docs/ai/` — AI 相關
- `docs/tools/` — 開發工具
- `docs/cli/` — 終端機設定
- `docs/claude/` — Claude Code 設定與規則
- `docs/skills/` — Claude Code Skills

腳本放 `scripts/`，同樣歸入 README 對應分類的表格。

新增筆記時，判斷屬於哪個分類，加進對應的表格和子目錄。
如果不屬於現有分類，新增 `docs/` 下的子目錄、README 中的 `## 分類名` 區塊與表格，並在標題下方的標籤列加上新分類。

每個分類對應一個高亮顏色，用於標題標籤和表格連結的 `<span style="color:...">`。
顏色以 README 標題標籤列現有的為準，新分類須選一個與現有不重複的高亮色。

CLI 分類永遠排在最後面（標籤列和 `## CLI` 區塊都放最底部）。

## Doc 撰寫格式

每份 doc 的結構如下：

1. `<h1 align="center">` 居中標題
2. `<p align="center">` 彩色標籤列（用 `<span style="color:...">` 標示關鍵字）
3. `<p align="center">` 一行居中副標描述
4. 內容區塊，依序為：
   - **這是什麼** — 簡介這個工具或設定
   - **常用指令** — code block，每行帶中文註解
   - **指令怎麼看** — 表格解釋指令（不跟常用指令重複，如果常用指令已經夠清楚就不需要這段）
   - **什麼時候用** — 列出使用情境
   - **補充** — 額外資訊

不是每個區塊都必要，看內容決定要不要放。

## 語氣風格

- 繁體中文、口語化、教學導向
- 表格欄位用白話（例如「這行拿來做什麼」而不是「說明」）
- 不使用 emoji 或裝飾性圖示（🚀、✨、📝、🎉、❌、✅ 這類彩色 / 表情類符號一律禁止）
- 需要強調時用粗體 `**...**` 或純文字標籤（「注意：」、「警告：」）
- 簡單的功能性符號可用（例如腳本輸出的 `✓` / `✗`、對應關係用的 `→`），但不放在標題或分類標籤上

## README 表格連結格式

- 文件連結用 `<strong><span style="color:...">` 包對應分類的高亮色
- 腳本連結用一般 markdown link，不加顏色
