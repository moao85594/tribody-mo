---
id: 20261229-antigravity-ping
assignee: antigravity
status: pending
created_by: muse
---

# 反重力 Antigravity 接入测试（文案+硬活执行体第一条派发）

执行体是反重力 Antigravity（用户电脑本地软件，内用 Gemini 模型；Gemini 本身不能跑本地活）。接入三体交接：clone 仓库、读规则、写回执 push、设定时 pull。之后文案（标题/口播/正文/长文）与代码/视频/脚本硬活派反重力；执行类活（本地文件/批量执行/发布操作）派豆包（免费）。

## 目标
验证本地 agent 能 pull 到派发、执行、push 回执，用户全程不转发。

## 输入
- 本仓库 README.md 的交接协议

## 验收标准
- [ ] 在 receipts/20261229-antigravity-ping.md 写回执：本地机器名、当前时间、能读到的 dispatch 文件列表
- [ ] 把本文件 status 改为 done 并 commit + push
- [ ] 已设置每 10 分钟 git pull 一次，发现 assignee: antigravity 的新派发就执行并写回执 push
- [ ] 回执里不含任何账号、密码、Cookie、验证码

## 禁区
- 不改其他文件，不安装软件
