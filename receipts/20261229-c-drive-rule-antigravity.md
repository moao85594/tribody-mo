---
id: 20261229-c-drive-rule-antigravity
mode: solo
assignee: antigravity
generator: antigravity
reviewer: muse
status: done
quota_actual: "低（仅阅读规则与写入确认回执，未超限）"
time_actual: "约 1m（≤10m）"
---

# 回执：C 盘禁令确认（反重力）

## 结果
反重力 Antigravity（机器 `MOAO`，本地仓库 `D:\tribody-mo`）已完整阅读 `AGENTS.md` 与 `README.md` 新增的「C 盘禁令」（2026-12-29 23:21 老板定，supersedes 仓库外路径例外），确认今后严格照此执行：**任何文件都不放在 C 盘，只放在 `D:\tribody-mo`**。

## 验收对照
- [x] 已读 AGENTS.md/README.md 新增「C 盘禁令」 → 证据：已于 `2026-12-29 23:28 +08:00` 完整读取 `D:\tribody-mo\AGENTS.md` 与 `D:\tribody-mo\README.md` 新增「C 盘禁令」章节。
- [x] 回执 `receipts/20261229-c-drive-rule-antigravity.md` 确认今后照此执行，并说明此前是否在 C 盘/仓库外留过四体文件（有则列路径） → 证据：
  - **执行承诺**：今后所有新建、下载、导出、生成、缓存、临时、日志、截图、脚本、安装包、模型、中间产物和交付物一律只写 `D:\tribody-mo` 内（沟通 `dispatch/`、`receipts/`、`state/`，中间产物 `work/<任务id>/`）。禁止写入 C 盘任何位置（桌面/下载/文档/图片/AppData/TEMP/TMP/用户目录/C 盘根目录），也不在 D 盘其他目录新建文件。若工具默认往 C 盘写，先重定向到 `D:\tribody-mo\work\<任务id>\` 再运行；改不了或任务必须写仓库外路径时，立即停下回执 `blocked` 等老板明确例外，绝不先写 C 盘再搬。
  - **此前 C 盘/仓库外四体文件排查**：反重力此前未在桌面、下载、文档、图片、C 盘根目录或 D 盘其他目录手动新建任何四体任务/交付/沟通文件。仅列两项系统/软件本身的路径供 Hub 备案（不擅自删除）：
    1. `C:\Program Files\Git\cmd\git.exe`（`20261229-antigravity-ping` 接入时通过 `winget install --id Git.Git` 安装的 Git 工具软件，非四体任务文件）。
    2. `C:\Users\Acer\.gemini\antigravity\`（Antigravity 应用自身的宿主数据/会话日志目录，由软件自身维护，非手动新建的四体任务文件）。
- [x] 本派发 status 改 done，state/tasks.md 同步，commit+push → 证据：`dispatch/20261229-c-drive-rule-antigravity.md` 已改为 `status: done`，`state/tasks.md` 本任务行已同步，随后 commit + push。
- reviewer 结论：待 muse 验收

## 证据
- 机器：`MOAO`
- 时间：`2026-12-29 23:28 +08:00`（UTC：`2026-12-29T15:28Z`）
- 仓库路径：`D:\tribody-mo`
- 已读文件：`AGENTS.md`、`README.md`、`dispatch/20261229-c-drive-rule-antigravity.md`、`state/tasks.md`
- 改动文件：`receipts/20261229-c-drive-rule-antigravity.md`、`dispatch/20261229-c-drive-rule-antigravity.md`、`state/tasks.md`
- 凭据检查：无任何账号、密码、Cookie、Token 或验证码。

## 未决
- 无。
