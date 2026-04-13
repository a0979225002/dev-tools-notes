<h1 align="center">Claude Code + Codex 安裝與指令</h1>

<p align="center">
  <strong><span style="color:#99f6e4;">安裝</span></strong>
  <span style="color:#cbd5e1;"> / </span>
  <strong><span style="color:#7dd3fc;">審查</span></strong>
  <span style="color:#cbd5e1;"> / </span>
  <strong><span style="color:#fbbf24;">交辦</span></strong>
</p>

<p align="center">
  從第一次安裝到日常 review 指令，放在同一頁看完。
</p>

## 第一次安裝

在 Claude Code 內輸入：

```bash
/plugin marketplace add openai/codex-plugin-cc
/plugin install codex@openai-codex
/reload-plugins
/codex:setup
```

如果 `setup` 顯示還沒登入，再補：

```bash
!codex login
```

## `codex@openai-codex` 是什麼

`codex@openai-codex` 是 Claude Code 的外掛。裝好之後，你可以直接在 Claude Code 裡叫 Codex 幫你做這些事：

- 看你改的程式有沒有問題
- 故意挑毛病，看看做法對不對
- 把問題交給 Codex 查
- 看背景任務有沒有跑完

## 安裝流程

| 步驟 | 指令 | 用途 |
| --- | --- | --- |
| <strong><span style="color:#99f6e4;">1</span></strong> | `/plugin marketplace add openai/codex-plugin-cc` | 把 OpenAI marketplace 加進 Claude Code |
| <strong><span style="color:#99f6e4;">2</span></strong> | `/plugin install codex@openai-codex` | 安裝 Codex 外掛 |
| <strong><span style="color:#99f6e4;">3</span></strong> | `/reload-plugins` | 重新載入外掛，讓指令立即生效 |
| <strong><span style="color:#99f6e4;">4</span></strong> | `/codex:setup` | 檢查 Codex CLI 是否已安裝且已登入 |

## `/codex:setup` 是什麼

`/codex:setup` 就是看 Codex 現在能不能用。

它主要看這幾件事：

- 本機有沒有 Codex CLI
- Codex CLI 有沒有登入
- 目前是不是已經能在 Claude Code 裡正常呼叫 Codex

> [!TIP]
> 不確定能不能用時，先跑 `/codex:setup` 就對了。

如果缺少 CLI，通常可手動安裝：

```bash
npm install -g @openai/codex
```

安裝完再跑一次：

```bash
/codex:setup
```

## 什麼時候該跑 `/codex:setup`

- 第一次安裝完外掛後
- 換新電腦後
- 很久沒用，不確定登入是否還在
- `/codex:review` 或 `/codex:rescue` 無法工作時

## 常用指令

```bash
/codex:setup
/codex:review
/codex:review --background
/codex:review --base main
/codex:adversarial-review
/codex:rescue <你的問題>
/codex:status
/codex:result
/codex:cancel
/codebase-review
/code-review:code-review
```

## 指令怎麼看

| 指令 | 適合情境 | 說明 |
| --- | --- | --- |
| <strong><span style="color:#99f6e4;">`/codex:setup`</span></strong> | 第一次安裝後先跑 | 看有沒有裝好、能不能用、是不是已登入 |
| <strong><span style="color:#7dd3fc;">`/codex:review`</span></strong> | 想檢查你現在改的程式 | 一般 code review |
| <strong><span style="color:#fbbf24;">`/codex:adversarial-review`</span></strong> | 想故意挑毛病 | 看這個做法有沒有問題、風險或更好的替代方案 |
| <strong><span style="color:#c4b5fd;">`/codex:rescue`</span></strong> | 想把問題丟給 Codex 查 | 例如叫它查為什麼 CI 壞掉 |
| <strong><span style="color:#e2e8f0;">`/codex:status`</span></strong> | 想看任務跑到哪 | 看背景任務現在進度 |
| <strong><span style="color:#e2e8f0;">`/codex:result`</span></strong> | 想看任務結果 | 讀背景任務最後輸出 |
| <strong><span style="color:#e2e8f0;">`/codex:cancel`</span></strong> | 不想讓它繼續跑 | 停掉背景任務 |
| <strong><span style="color:#99f6e4;">`/codebase-review`</span></strong> | 想看整個專案 | 從整體找問題，不只看單一修改 |
| <strong><span style="color:#7dd3fc;">`/code-review:code-review`</span></strong> | 想看某次 PR | 只看這次改動，不掃整個專案 |

## 常見用法

### 一般 review

```bash
/codex:review
```

### 背景 review

```bash
/codex:review --background
/codex:status
/codex:result
```

### 故意挑毛病

```bash
/codex:adversarial-review
```

### 把問題丟給 Codex

```bash
/codex:rescue investigate why the build is failing in CI
```

## 最短版

先安裝外掛，再跑 `/codex:setup`；如果沒登入，就補 `!codex login`。
