---
id: 20261229-refine-doubao
mode: pipeline
assignee: doubao
participants: [doubao:完善指令与需求盘点, antigravity:网页实时实现, qwen:文档汇总核查]
generator: doubao
reviewer: muse
route_reason: 豆包免费跑量，适合盘点完善需求、写页面文案与自检清单，省反重力额度
quota_estimate: 低（免费）
quota_limit: 低；触顶停下回执blocked
time_limit: 60m
status: pending
created_by: muse
---

# 四体完善指令 · 第1段豆包：自己完善指令+盘点需求

老板汇总指令（2026-12-29 23:27确认）：三体改四体千问、一个文件夹 D 盘禁 C 盘、参考开源 AFangTeam/TriBody-Agents、做网页端手机电脑都能打开实时看谁在干活；让每位成员再完善一下这些指令，自己把工作做好。本派发与 20261229-local-fourbody 三段流水线配合，不重复改代码。

## 任务
1. 自我完善：重读 AGENTS.md、README.md、dispatch/20261229-instruction-doubao.md、folder-rule/c-drive-rule 派发，把你执行中发现的指令漏洞/冲突/不清处列清单，提出完善版条款（写进回执或 work/20261229-refine/ 建议稿），不擅自改 AGENTS 规则正文，等 Muse 验收合并。
2. 需求盘点：为四体网页实时监控台盘点要展示什么：四成员（Muse总控/豆包/反重力/千问，Kimi退出）状态、当前任务、额度、最近回执、派发队列；数据来源只认 state/tasks.md、state/quota.md、state/status.md、dispatch/、receipts/，写清字段对照表。
3. 页面文案：标题/成员卡/状态词（空闲/干活中/排队/阻塞/完成）中文文案初稿，手机端短文案优先。
4. 此前在 C 盘/仓库外留过四体文件则回执列路径等指示，不擅自删。

## 硬规则（老板 2026-12-29 23:17/23:21/23:27 定）
- 所有沟通只在一个文件夹 `D:\tribody-mo`：派发 dispatch/、回执 receipts/、状态 state/，三位共用，不各自 clone、不在别处建沟通文件夹、不产生垃圾。
- 任何文件不要 C 盘，只放 `D:\tribody-mo`（中间产物 work/<任务id>/）；工具默认写 C 盘先改目录，改不了回执 blocked，不先写再搬。
- 参考开源 AFangTeam/TriBody-Agents（GitHub）：只读参考其架构/派发契约/监控台设计，不直接安装运行未审查代码、不复制凭据；借鉴点写进回执，改造成四体千问版。
- 不擅自发布、不付款、不点短信验证码；凭据/Cookie 绝不 push；不删用户文件；生成审核不同人，reviewer=Muse。
- 每10分钟 git pull，一次一条，开始前更新 state/tasks.md，完成写 receipts/<同名>.md（含实际额度消耗，未知写未知）+同步 state 并 commit+push；time/quota 触顶或同错重试2次停下回执 blocked。

## 验收标准
- [ ] receipts/20261229-refine-doubao.md：指令完善清单、字段对照表、页面文案、实际额度消耗
- [ ] 本文件 status 改 done/blocked，同步 state/tasks.md 并 push；无凭据、无 C 盘新文件
