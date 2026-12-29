---
id: 20261229-doubao-ping
assignee: doubao
status: pending
created_by: muse
---

# 豆包接入测试（主力执行体第一条派发）

## 目标
豆包（用户电脑本地版）接入三体交接：clone 仓库、读规则、写回执 push、设定时 pull。之后执行类活（本地文件/批量执行/发布操作）派豆包（免费额度跑量）；文案（标题/口播/正文）与代码视频硬活派反重力 Antigravity（内用 Gemini 模型）。豆包不管文案。

## 输入
- 仓库：https://github.com/moao85594/tribody-mo
- 先读仓库 README.md 与 AGENTS.md 的分工、路由与红线

## 验收标准
- [ ] 已 clone 本仓库到本地工作目录，能读到 dispatch/ 文件列表
- [ ] 在 receipts/20261229-doubao-ping.md 写回执：本地机器名、当前时间、能读到的 dispatch 文件列表、能碰哪些本地目录（一句话）
- [ ] 把本文件 status 改为 done 并 commit + push
- [ ] 已设置每 10 分钟 git pull 一次，发现 assignee: doubao 的新派发就执行并写回执 push
- [ ] 回执里不含任何账号、密码、Cookie、验证码

## 禁区
- 不发布任何内容；不付款；不点短信验证码
- Cookie/凭据不 push 本仓库
- 不改其他文件，不安装来历不明软件
