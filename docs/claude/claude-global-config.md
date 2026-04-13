<h1 align="center">CLAUDE.md 全域持久指令</h1>

<p align="center">
  <strong><span style="color:#c4b5fd;">persistent instructions</span></strong>
</p>

<p align="center">
  所有專案共用的 Claude Code 持久指令，換電腦時複製過去即可。
</p>

## 這是什麼

`CLAUDE.md` 是 Claude Code 的持久指令（persistent instructions），Claude 每次開啟對話時都會讀取。

分為兩層：

| 檔案 | 作用範圍 |
| --- | --- |
| `~/.claude/CLAUDE.md` | 全域，所有專案共用 |
| `專案根目錄/CLAUDE.md` | 單一專案 |

## 目前的全域指令

完整內容放在 [`configs/claude/CLAUDE.md`](../../configs/claude/CLAUDE.md)。

## 安裝方式

把 `configs/claude/CLAUDE.md` 複製到 `~/.claude/` 即可：

```bash
cp configs/claude/CLAUDE.md ~/.claude/CLAUDE.md
```

## 什麼時候用

- 換新電腦時，clone 這個 repo 然後跑上面那行
- 想調整全域規則時，改 `configs/claude/CLAUDE.md` 再重新複製過去
