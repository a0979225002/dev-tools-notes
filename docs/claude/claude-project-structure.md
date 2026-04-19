<h1 align="center">Claude Code 專案 .claude/ 結構</h1>

<p align="center">
  <strong><span style="color:#c4b5fd;">project</span></strong>
  <span style="color:#cbd5e1;"> / </span>
  <strong><span style="color:#c4b5fd;">.claude/</span></strong>
  <span style="color:#cbd5e1;"> / </span>
  <strong><span style="color:#c4b5fd;">@import</span></strong>
</p>

<p align="center">
  接手或新建一個專案時，在專案根目錄放的 Claude Code 設定長相與模組化模式。
</p>

## 這是什麼

每個專案根目錄可以放一個 `.claude/` 資料夾 + 一份 `CLAUDE.md`，告訴 Claude Code「這個專案的規則」。跟 `~/.claude/`（全域）的差別是：專案這層優先、只對這個 repo 生效，而且通常會 commit 進 git 讓團隊共用。

這份筆記記錄我上新專案時固定會用的目錄骨架、每個檔案的用途、以及用 `@import` 把規則模組化的寫法。

## 完整結構

```
your-project/
├── CLAUDE.md                      # 主 instructions（team 共用，commit）
├── .claude/
│   ├── settings.json              # 權限 / hooks / env（commit）
│   ├── settings.local.json        # 個人覆蓋（gitignore）
│   ├── commands/                  # 自訂 slash command
│   │   └── <name>.md              # 檔名對應 /<name>
│   ├── agents/                    # 自訂 subagent
│   │   └── <name>.md
│   ├── skills/                    # 自訂 skill（或放 .agents/skills/）
│   │   └── <name>/SKILL.md
│   ├── output-styles/             # 自訂回答風格模板
│   │   └── <name>.md
│   ├── rules/                     # 模組化的指令片段（非官方，靠 @import）
│   │   ├── code-style.md
│   │   ├── testing.md
│   │   └── api-conventions.md
│   └── personal.md                # 個人偏好（gitignore，靠 @import）
├── .agents/
│   └── skills/                    # npx skills add（不加 -g）的安裝位置
└── .mcp.json                      # 專案級 MCP server 設定（team 共用）
```

## 每個東西的用途

| 路徑 | 作用 | Git |
| --- | --- | --- |
| `CLAUDE.md` | 每次對話自動載入的主指令，專案行為規則寫這裡 | commit |
| `.claude/settings.json` | 允許的工具、hooks、env var、模型偏好，團隊共用 | commit |
| `.claude/settings.local.json` | 個人 permissions、本機 path，自己用 | gitignore |
| `.claude/commands/<n>.md` | 自訂 `/<n>` 指令，檔名就是指令名 | commit |
| `.claude/agents/<n>.md` | 自訂 subagent（isolated context，獨立跑） | commit |
| `.claude/skills/<n>/SKILL.md` | 自動觸發的 skill，專案版蓋過全域版 | commit |
| `.claude/output-styles/<n>.md` | 回答風格模板 | commit |
| `.claude/rules/*.md` | 拆細的規則片段，需在 CLAUDE.md `@import` 才生效 | commit |
| `.claude/personal.md` | 自己的偏好覆蓋，同樣 `@import` | gitignore |
| `.agents/skills/<n>/` | `npx skills add` 裝到專案層級的位置 | commit |
| `.mcp.json` | 專案級 MCP server 設定 | commit |

**自動識別 vs 需要 import**：

- **自動載入**：`CLAUDE.md`、`.claude/settings*.json`、`.claude/commands/`、`.claude/agents/`、`.claude/skills/`、`.claude/output-styles/`
- **需要 @import**：`.claude/rules/`、`.claude/personal.md`，以及任何自己想拆的檔

## @import 語法

寫在 `CLAUDE.md`（或任何被載入的檔）裡，Claude Code 會把目標檔內容當 context 一起讀入。

```markdown
# CLAUDE.md

## 規則
@.claude/rules/code-style.md
@.claude/rules/testing.md
@.claude/rules/api-conventions.md

## 個人覆蓋
@.claude/personal.md
```

細節：

- `@` 必須在行首（前面不能有其他非空白字元）
- 路徑可相對目前檔案、也可用 `~/...` 或絕對路徑
- 檔案不存在**會靜默跳過**，所以 `@.claude/personal.md` 放 gitignore 沒問題，別人 clone 下來缺檔不會壞
- 可以**遞迴 import**，被載入的檔裡也能再寫 `@xxx.md`

## 我上專案時的固定流程

1. **建骨架**
   ```bash
   mkdir -p .claude/{commands,agents,skills,rules,output-styles}
   touch CLAUDE.md .claude/settings.json
   echo '.claude/settings.local.json' >> .gitignore
   echo '.claude/personal.md' >> .gitignore
   ```

2. **寫 `CLAUDE.md` 骨架**
   ```markdown
   # CLAUDE.md

   這個 repo 是什麼、技術 stack、常見指令。

   ## 規則
   @.claude/rules/code-style.md
   @.claude/rules/testing.md

   ## 個人覆蓋
   @.claude/personal.md
   ```

3. **依需要填 `rules/` 下的片段**
   - 一個主題一個檔，未來想改某塊不用動主檔
   - 範例：`code-style.md`（命名、格式）、`testing.md`（要跑什麼測）、`api-conventions.md`（API 設計慣例）

4. **`settings.json` 先開允許的工具集**，跑起來缺啥再補（或用 `/fewer-permission-prompts` 自動掃）

5. **Commit `.claude/` 的共用檔**，個人檔（`settings.local.json`、`personal.md`）留在本機就好

## 常見誤解

### 誤解一：「`.claude/rules/` 是官方資料夾」
不是。那只是社群慣例，要靠 `@import` 才會載入。資料夾名叫 `rules` / `docs` / `snippets` 都行，Claude Code 不認這個名字。

### 誤解二：「`CLAUDE.local.md` 會自動載入」
舊版本支援，目前版本**不會自動讀**。改走 `@.claude/personal.md`（或任何檔名）+ `@import` 才穩。

### 誤解三：「`.claude/commands/review.md` 的指令是 `/project:review`」
舊版寫法。現在直接是 `/review`，沒有 `project:` 命名空間。

## 優先順序

同名衝突時：

```
專案 .claude/ > 使用者 ~/.claude/ > Claude Code 內建
```

例如專案有 `.claude/agents/reviewer.md`，會覆蓋掉 `~/.claude/agents/reviewer.md`。

## 補充

- 驗證 import 是否生效：在 `CLAUDE.md` 最後加一行 `@.claude/rules/xxx.md` 後開新對話，問 Claude「你讀到 xxx 的規則嗎？」
- `CLAUDE.md` 不用一次寫完，邊用邊補。Claude 做錯或偏掉時，把校正寫進對應的 `rules/` 檔就好
- 團隊共用的規則放 `rules/`、commit 上 git；自己的偏好放 `personal.md`、不 commit
- 本 repo 自己的 `CLAUDE.md` 可參考 [configs/claude/CLAUDE.md](../../configs/claude/CLAUDE.md)（全域版本）
