<h1 align="center">port-whisperer 連接埠工具</h1>

<p align="center">
  <strong><span style="color:#7dd3fc;">連接埠</span></strong>
  <span style="color:#cbd5e1;"> / </span>
  <strong><span style="color:#fbbf24;">程序</span></strong>
  <span style="color:#cbd5e1;"> / </span>
  <strong><span style="color:#99f6e4;">清理</span></strong>
</p>

<p align="center">
  用來看哪個程式正在佔用哪個 port。
</p>

## 這是什麼

`port-whisperer` 是一個 CLI 工具，用來看目前有哪些程式正在監聽 port。

它適合拿來查：

- 哪個 dev server 卡住了 `3000`
- 哪個 Docker container 正在用 `5432`
- 哪個本機 process 沒有關乾淨

## 安裝

### 全域安裝

```bash
npm install -g port-whisperer
```

### 不安裝直接跑

```bash
npx port-whisperer
```

## 常用指令

```bash
ports
ports --all
ports 3000
whoisonport 3000
ports kill 3000
ports ps
ports clean
ports watch
```

## 指令怎麼看

| 指令 | 這行拿來做什麼 |
| --- | --- |
| `ports` | 看目前常見的 dev server、資料庫、Docker port |
| `ports --all` | 連系統服務也一起看 |
| `ports 3000` | 查 `3000` 是哪個程式在用 |
| `whoisonport 3000` | 直接查某個 port |
| `ports kill 3000` | 把佔用 `3000` 的程式關掉 |
| `ports kill 42872` | 直接用 PID 關程式 |
| `ports kill -f 3000` | 強制關掉程式 |
| `ports ps` | 看目前所有 dev process，不只看綁 port 的 |
| `ports clean` | 清掉卡住或孤兒的 dev process |
| `ports watch` | 持續監看 port 變化 |

## 什麼時候用

- `localhost:3000` 開不起來，但你不知道誰卡住
- 本機開太多服務，不確定哪個還活著
- 想快速清掉失控的 dev process

## 平台

- macOS：支援
- Linux：規劃中
- Windows：目前不支援

## 補充

- 主要指令入口是 `ports`
- 查單一 port 時，也可以用 `whoisonport`
- 如果你本來就在 Claude Code 裡，也可以直接叫 Claude 幫你執行 `npm install -g port-whisperer`
