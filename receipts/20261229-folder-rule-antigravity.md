---
id: 20261229-folder-rule-antigravity
mode: solo
assignee: antigravity
generator: antigravity
reviewer: muse
status: done
quota_actual: "低（仅阅读规则与写入确认回执，未超限）"
time_actual: "约 1m（≤10m）"
---

# 回执：文件夹与垃圾规则确认（反重力）

## 结果
反重力 Antigravity（机器 `MOAO`，本地仓库 `D:\tribody-mo`）已完整阅读 `AGENTS.md` 与 `README.md` 新增的「文件夹与垃圾规则」（2026-12-29 23:17 老板定），确认今后严格照此执行：所有沟通只在 `D:\tribody-mo` 一个文件夹内进行，不在电脑其他位置产生垃圾。

## 验收对照
- [x] 已读 AGENTS.md/README.md 新增「文件夹与垃圾规则」 → 证据：已于 `2026-12-29 23:28 +08:00` 完整读取 `D:\tribody-mo\AGENTS.md` 与 `D:\tribody-mo\README.md` 新增「文件夹与垃圾规则」章节。
- [x] 回执 `receipts/20261229-folder-rule-antigravity.md` 确认今后照此执行，并说明此前是否在仓库外留过四体文件（有则列路径等 Hub 指示清理，不擅自删用户文件） → 证据：
  - **执行承诺**：今后所有沟通文件只写 `D:\tribody-mo\dispatch/`、`receipts/`、`state/`；三位共用同一仓库目录 `D:\tribody-mo`，不另行 clone；中间文件/缓存/日志/截图/脚本只放 `D:\tribody-mo\work\<任务id>\`，任务结束清理，`work/` 不 push；操作前先 `git pull`，只改自己相关文件，改完立刻 commit + push，遇冲突停下回执 `blocked`。
  - **此前仓库外四体文件排查**：反重力此前未在桌面、下载、文档、C 盘根目录或 D 盘其他目录手动新建四体任务/沟通文件。仅说明以下两项系统/软件路径（不擅自删除，供 Hub 备案）：
    1. `C:\Program Files\Git\cmd\git.exe`（`20261229-antigravity-ping` 接入时通过 `winget install --id Git.Git` 安装的 Git 系统软件，非四体任务文件）。
    2. `C:\Users\Acer\.gemini\antigravity\`（Antigravity 应用自身的宿主数据/会话日志目录，由软件自身维护，非手动新建的四体交付/沟通文件）。
- [x] 本派发 status 改 done，state/tasks.md 同步，commit+push → 证据：`dispatch/20261229-folder-rule-antigravity.md` 已改为 `status: done`，`state/tasks.md` 本任务行已同步，随后 commit + push。
- reviewer 结论：待 muse 验收

## 证据
- 机器：`MOAO`
- 时间：`2026-12-29 23:28 +08:00`（UTC：`2026-12-29T15:28Z`）
- 仓库路径：`D:\tribody-mo`
- 已读文件：`AGENTS.md`、`README.md`、`dispatch/20261229-folder-rule-antigravity.md`、`state/tasks.md`
- 改动文件：`receipts/20261229-folder-rule-antigravity.md`、`dispatch/20261229-folder-rule-antigravity.md`、`state/tasks.md`
- 凭据检查：无任何账号、密码、Cookie、Token 或验证码。

## 未决
- 无。
