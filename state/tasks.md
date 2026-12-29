# 四体运行中任务

> 同步规则：每次派发/回执时更新本文件；pull 时先看本文件，避免重复派发/重复执行。任务开始写一行（谁/什么/进度/开始时间），完成/阻塞改状态并写回执路径，旧任务保留最近记录不删。

| 任务 id | 执行者 | 任务 | 进度 | 开始时间 | 状态 |
|---|---|---|---|---|---|
| 20261229-doubao-ping | doubao | 豆包接入测试 | 待本地 clone | 2026-12-29 | pending |
| 20261229-antigravity-ping | antigravity | 反重力接入测试 | 待本地 clone | 2026-12-29 | pending |
| 20261229-kimi-ping | kimi | Kimi 接入测试（已作废） | Kimi 退出四体 | 2026-12-29 | cancelled |
| 20261229-qwen-ping | qwen | 千问接入测试 | 执行中：已 clone/读三件套，写回执 | 2026-12-29 23:03 | doing |
| 20261229-local-upgrade | doubao | 本地已建三体改四体千问版并与 GitHub 同步 | 待本地执行 | 2026-12-29 | pending |
| 20261229-instruction-doubao | doubao | 豆包专属指令确认四体调整 | 待 pull 回执 | 2026-12-29 | pending |
| 20261229-instruction-antigravity | antigravity | 反重力专属指令确认四体调整 | 待 pull 回执 | 2026-12-29 | pending |
| 20261229-instruction-qwen | qwen | 千问专属指令确认四体调整 | 执行中：已读新规则，写确认回执 | 2026-12-29 23:15 | doing |

## 更新记录
- 2026-12-29 Muse 建表，登记 4 条 pending 派发。
- 2026-12-29 22:59 Muse 千问版调整：kimi-ping cancelled，新增 qwen-ping 与三份专属指令 pending。
