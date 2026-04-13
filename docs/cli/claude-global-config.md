<h1 align="center">Claude Code 全域設定</h1>

<p align="center">
  <strong><span style="color:#fbbf24;">~/.claude/CLAUDE.md</span></strong>
</p>

<p align="center">
  所有專案共用的 Claude Code 規則，換電腦時複製過去即可。
</p>

## 這是什麼

`~/.claude/CLAUDE.md` 是 Claude Code 的全域指令檔，不管開哪個專案都會先讀這份。
適合放跨專案通用的規則。

## 目前設定

### Git commit 規則

commit 訊息不要加 `Co-Authored-By` 行。

原因：GitHub 會把 `Co-Authored-By` 解析為 contributor，會在 repo 上多顯示一個 Claude 帳號。

## 安裝方式

把下面內容寫入 `~/.claude/CLAUDE.md`：

```markdown
# Global CLAUDE.md

## Git commit 規則

commit 訊息不要加 `Co-Authored-By` 行。
```

## 檔案位置

| 檔案 | 作用範圍 |
| --- | --- |
| `~/.claude/CLAUDE.md` | 全域，所有專案共用 |
| `專案根目錄/CLAUDE.md` | 單一專案 |
