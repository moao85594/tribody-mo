# 三体-Mo 版（云端交接）

- **Hub = Muse（云端）**：拆任务、写派发、验收回执、运营 RelaySIM/自媒体
- **Executor = Gemini / Antigravity（用户电脑本地）**：写代码、改文件、跑脚本
- **Advisor = 豆包（用户电脑本地）**：中文标题、口播稿、文案润色

用户不转发消息。三方只通过本仓库交接。

## 交接协议
1. Hub 把任务写到 `dispatch/YYYYMMDD-HHMM-<slug>.md` 并 push
2. 本地 agent 定时/手动 `git pull`，读 `dispatch/` 里 `status: pending` 且 `assignee` 是自己的任务
3. 执行后把回执写到 `receipts/<同名>.md`（结果 / 证据 / 未决），把派发文件 `status` 改为 `done` 或 `blocked`，commit + push
4. Hub pull 回执验收；不合格在原派发文件追加 `## 返工` 并把 status 改回 `pending`

## 红线
- 不碰付款、不点最终付款
- 不外泄账号密码、Cookie、验证码；回执里不写任何凭据
- 遇短信验证 / 登录拦截 / 验证码：停下，回执写 `blocked` + 卡在哪，不硬闯
- 不删用户文件；破坏性操作先在回执里报备等 Hub 确认

## 文件
- `dispatch/_template.md` 派发模板
- `receipts/_template.md` 回执模板
- `state/status.md` 三方当前状态（Hub 维护）
