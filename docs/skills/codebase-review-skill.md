<h1 align="center">Codebase Review Skill</h1>

<p align="center">
  <strong><span style="color:#fb7185;">SKILL</span></strong>
  <span style="color:#cbd5e1;"> / </span>
  <strong><span style="color:#fb7185;">CODE REVIEW</span></strong>
  <span style="color:#cbd5e1;"> / </span>
  <strong><span style="color:#fb7185;">SUBAGENT</span></strong>
</p>

<p align="center">
  全 codebase 等級的 code review skill，用平行 subagent 分區掃描整個專案。
</p>

## 這是什麼

`codebase-review` 是一個 Claude Code skill，讓你用 `/codebase-review` 一鍵啟動整個專案的 code review。

跟一般 PR diff review 不同，這個 skill 是掃整個 codebase，而不是只看改動的部分。它會自動把專案切成多個 slice，用平行 subagent 同時 review，最後彙整成一份完整報告。

## 運作流程

```
1. 理解專案結構 — 讀 package.json、tsconfig 等，辨識框架與目錄
2. 建立 plan   — 切分 scope，決定用 slice-based 還是 aspect-based
3. 派出 subagent — 平行 review，每個 agent 負責自己的區域
4. 漸進寫報告  — 不等全部跑完，邊跑邊寫（如果要求 markdown 報告）
5. 彙整結果    — 去重、排序、產出最終報告
```

## 掃描面向

每個 subagent 在自己負責的區域內，會檢查這些面向：

| 面向 | 看什麼 |
| --- | --- |
| Architecture & Design | Singleton / Factory 一致性、模組邊界、依賴方向 |
| Type Safety | `any`、弱型別、缺少 null check、interface 耦合 |
| Error Handling | silent failure、resource leak、缺少 cleanup |
| Naming & Style | 命名不一致、dead code、過大的 class / function |
| Performance & Security | 迴圈內重複分配、injection / XSS 風險、log 曝露 |

## Finding 分類

報告中每個 finding 會標記嚴重度，排序由高到低：

```
BUG        — 確定的 bug
RISK       — 潛在風險
PERF       — 效能問題
STYLE      — 風格 / 一致性
SUGGESTION — 建議改善
```

## 什麼時候用

- 接手新專案，想快速掃一遍整體品質
- 大功能完成後，想做一次完整 review 而不只是看 diff
- 想產出一份 markdown 報告留底或分享給團隊
- 說「逐檔」、「整包」、「完整報告」會自動切換成 slice-based 逐檔 review

## 補充

- 檔案位置：`~/.agents/skills/codebase-review/SKILL.md`
- 觸發方式：在 Claude Code 中輸入 `/codebase-review`
- 不會自動修 code，只做 review；要修的話要自己另外請 Claude 改
- 會自動跳過 `node_modules`、build output、vendor code 等非核心目錄
- 大型 repo 建議用 slice-based（預設），小專案會自動用 aspect-based
