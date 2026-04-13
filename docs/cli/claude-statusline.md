<h1 align="center">Claude 終端機樣式設定</h1>

<p align="center">
  <strong><span style="color:#fbbf24;">終端機顯示</span></strong>
  <span style="color:#cbd5e1;"> / </span>
  <strong><span style="color:#7dd3fc;">可攜安裝</span></strong>
</p>

<p align="center">
  讓 Claude Code 底部狀態列顯示模型、context、費用、rate limit 與 git 狀態。
</p>

## 這是什麼

Claude Code 的 `statusLine` 可以在終端機底部顯示自訂資訊。這台機器目前是用 shell script 讀 Claude Code 傳進來的 JSON，再把想顯示的狀態印出來。

## 本機目前接法

目前本機是透過 `~/.claude/settings.json` 呼叫 `~/.claude/statusline-command.sh`：

```json
{
  "statusLine": {
    "type": "command",
    "command": "bash ~/.claude/statusline-command.sh"
  }
}
```

> [!NOTE]
> 可攜版本已經改成用 `bash` 執行，因為腳本本身用到了 Bash 語法。

> [!TIP]
> 不一定要先跑 `/statusline`。
> 如果你是用這份筆記裡的 `install-statusline.sh`，它會直接寫入 `~/.claude/settings.json`，所以不需要先用 `/statusline` 做初始化。
> `/statusline` 比較像是 Claude Code 內建的互動式設定入口，想用內建方式建立或調整狀態列時再跑就可以。

## 目前這支腳本顯示什麼

| 區塊 | 顯示內容 |
| --- | --- |
| <strong><span style="color:#7dd3fc;">第 1 行</span></strong> | 模型名稱、agent 名稱、context 進度條、context 百分比、context 容量、累計費用、5 小時重置倒數、5h / 7d 使用率 |
| <strong><span style="color:#fbbf24;">第 2 行</span></strong> | 專案資料夾、子資料夾路徑、git branch、增刪行數、最近一次 commit、目前輸出模式 |

## 現在監聽哪些狀態

這份腳本目前會讀 Claude Code 傳進來的這些欄位：

- `model.display_name`
  顯示現在使用哪個模型。
- `workspace.current_dir`
  顯示你現在工作的資料夾。
- `workspace.project_dir`
  如果你目前在子資料夾內，會把專案根目錄一起顯示成 `project/subdir`。
- `cost.total_cost_usd`
  顯示目前這個 session 累計花了多少錢。
- `context_window.used_percentage`
  顯示 context 用了多少。
- `context_window.context_window_size`
  顯示總 context 容量，例如 `200k`。
- `rate_limits.five_hour.used_percentage`
  顯示 5 小時配額目前用到多少。
- `rate_limits.five_hour.resets_at`
  顯示離 5 小時重置還剩多久。
- `rate_limits.seven_day.used_percentage`
  顯示 7 天配額目前用到多少。
- `agent.name`
  如果現在是某個 agent 在跑，會顯示 agent 名字。
- `output_style.name`
  會翻成繁中顯示，例如 `預設`、`解說模式`、`學習模式`。

除了 Claude Code 本身傳進來的欄位，腳本也會再看目前 repo 的 git 狀態：

- 目前 branch
- 累計 `+新增 / -刪除` 行數
- 最近一次 commit 標題

## 大概會長怎樣

實際畫面會帶 ANSI 顏色和進度條，概念上會像這樣：

```text
Opus | 🤖 review-agent | ◼◼◼◼◼◼◼◼◼◼ 48% 200k | $0.42 | 1h 12m 08s | 5h ◼◼◼◼◼◼ 61% 7d ◼◼◼◼◼◼◼◼ 34%
📁 dev-tools-notes/docs | main +24/-3 | update statusline docs | 🎨 解說模式
```

目前和之前相比，多了幾個比較明顯的資訊：

- 會顯示 `project/subdir`，不只顯示最後一層資料夾名
- 會顯示目前輸出模式
- 如果有 agent 在跑，會顯示 agent 名稱

## 可攜檔案

| 檔案 | 用途 |
| --- | --- |
| [`../scripts/claude-statusline/statusline-command.sh`](../scripts/claude-statusline/statusline-command.sh) | 可攜版 status line 腳本 |
| [`../scripts/claude-statusline/install-statusline.sh`](../scripts/claude-statusline/install-statusline.sh) | 把腳本安裝到 `~/.claude/` 並更新 `settings.json` |

## 其他 Mac 一鍵安裝

> [!IMPORTANT]
> 進到這個資料夾根目錄後，直接跑下面這行即可。

```bash
bash ./scripts/claude-statusline/install-statusline.sh
```

安裝腳本會：

- 複製 `statusline-command.sh` 到 `~/.claude/statusline-command.sh`
- 加上可執行權限
- 更新 `~/.claude/settings.json` 的 `statusLine`
- 缺 `jq` 時，若系統有 Homebrew，會先安裝 `jq`

## 前提

- 已安裝 Claude Code
- `~/.claude/settings.json` 可讀寫
- 建議先有 Homebrew，這樣缺 `jq` 時可以自動補裝

## 補充

- `statusLine` 需要 Claude Code 已接受 workspace trust
- 若狀態列沒出現，先檢查 `jq` 是否存在，再確認 `statusLine` 設定是否生效
- 安裝腳本會先備份既有 `settings.json`
