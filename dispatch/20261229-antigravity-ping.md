---
id: 20261229-antigravity-ping
assignee: antigravity
route_reason: 接入测试；反重力硬活特长，额度省着用
quota_estimate: 低（仅接入测试）
status: pending
created_by: muse
---

# 反重力 Antigravity 接入测试（第一条派发）

执行体是反重力 Antigravity（本地软件，内用 Gemini 模型；Gemini 本身不能跑本地活）。接入四体交接（2026-12-29 22:39 Kimi 换千问）：clone 仓库、读规则、写回执 push、设定时 pull。
规则：按特长+额度逐任务路由，不固定分工；默认倾向文案初稿→豆包、执行→豆包/千问、长资料/中文长文→千问、分镜剪辑/代码→反重力。反重力额度用得快，省着用，只接硬活（代码/视频拆分镜/长文结构）；批量/日常/中文短文案优先豆包免费跑。

## 目标
验证本地 agent 能 pull 派发、执行、push 回执，用户不转发。

## 输入
- 本仓库 README.md / AGENTS.md

## 验收标准
- [ ] receipts/20261229-antigravity-ping.md 回执：机器名、时间、dispatch 列表、实际额度消耗
- [ ] 本文件 status 改 done 并 commit + push
- [ ] 每 10 分钟 git pull，assignee: antigravity 新派发就执行回执 push
- [ ] 回执无账号/密码/Cookie/验证码

## 禁区
- 不改其他文件，不安装软件；不付款；不点短信验证码

## 调整通知
先读 dispatch/20261229-instruction-antigravity.md 并按其回执确认已知道四体调整（Kimi→千问）。
