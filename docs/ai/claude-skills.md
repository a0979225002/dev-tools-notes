<h1 align="center">Claude Code Skills 安裝與使用</h1>

<p align="center">
  <strong><span style="color:#99f6e4;">搜尋</span></strong>
  <span style="color:#cbd5e1;"> / </span>
  <strong><span style="color:#7dd3fc;">安裝</span></strong>
  <span style="color:#cbd5e1;"> / </span>
  <strong><span style="color:#fbbf24;">管理</span></strong>
</p>

<p align="center">
  Claude Code 的 skill 生態系使用筆記。
</p>

## 這是什麼

Skill 是 Claude Code 的擴充模組，讓 Claude 在特定領域有更專業的能力，例如寫文件、做前端設計、code review 等。

可以在這裡瀏覽所有可用的 skill：

- https://skills.sh

搜尋特定類型的 skill：

- https://skills.sh/?q=documentation

## 常用指令

```bash
# 搜尋 skill
npx skills find [關鍵字]

# 安裝 skill（專案內）
npx skills add <owner/repo@skill> -y

# 安裝 skill（全域）
npx skills add <owner/repo@skill> -g -y

# 安裝指定 skill 到指定 agent
npx skills add <owner/repo> --skill <skill名> --agent <agent名>

# 預覽 repo 裡有哪些 skill（不安裝）
npx skills add <owner/repo> -l

# 查看已安裝的 skill（專案）
npx skills list

# 查看已安裝的 skill（全域）
npx skills ls -g

# 以 JSON 格式輸出
npx skills ls --json

# 移除 skill（互動式）
npx skills remove

# 移除指定 skill
npx skills remove <skill名>

# 移除全域 skill
npx skills rm --global <skill名>

# 更新所有 skill
npx skills update

# 更新單一 skill
npx skills update <skill名>

# 只更新全域 skill
npx skills update -g

# 建立自己的 skill
npx skills init <skill名>
```

## 在 Claude Code 裡用

也可以直接在 Claude Code 對話中請 Claude 幫你找：

```
/find-skills documentation
```

## 本專案使用的 skill

| Skill | 用途 |
| --- | --- |
| `documentation-writer` | 以 Diátaxis 教學框架撰寫文件 |

## 安裝方式差異

- **全域安裝**（`-g`）：裝在 `~/.claude/skills/`，所有專案共用
- **專案安裝**：裝在專案的 `.claude/skills/`，只有這個專案能用，適合團隊共享

## 補充

- Skill 的品質參考安裝數，建議選 1K+ installs 的
- 官方來源（`anthropics`、`vercel-labs`）比較可靠
- 如果找不到想要的 skill，可以用 `npx skills init` 自己建一個
