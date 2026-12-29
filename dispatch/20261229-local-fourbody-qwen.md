---
id: 20261229-local-fourbody-qwen
mode: pipeline
assignee: qwen
participants: [doubao:定位盘点备份, antigravity:代码与页面改四体, qwen:文档与一致性核查]
generator: qwen
reviewer: muse
route_reason: 长文档改写与全仓一致性核查是千问长文/长资料强项，补反重力额度，代码段已由反重力完成
quota_estimate: 低（本地文档与grep核查）
quota_limit: 低；触顶停下回执blocked
time_limit: 60m
status: pending
created_by: muse
---

# 电脑三体系统改四体千问版 · 第3段：千问改文档与一致性核查

## 前置条件（不满足不要开工）
先 `git pull` 读 state/tasks.md 与 receipts/20261229-local-fourbody-antigravity.md：第2段反重力回执 status=done、`D:\tribody-mo\system\` 改版存在才开工；未 done 保持 pending 等下轮 pull，不回执 blocked、不空转。

## 目标
把改版系统 `D:\tribody-mo\system\` 的文档层改成四体千问版并做一致性核查：README/AGENTS/上手与规则/帮助文案里成员、分工、路由、文件夹与 C 盘禁令与仓库最新规则一致；全文残留「三体/Kimi」逐处处理或标注历史。

## 输入
- 仓库 README.md、AGENTS.md、state/status.md、state/quota.md、state/tasks.md 为规则源；第1段盘点清单、第2段改动清单为改造依据。
- 四体分工：Muse 云端总控拆单验收、豆包文案初稿免费跑量、反重力分镜剪辑代码硬活省额度、千问长文长资料本地执行；不固定分工，按特长+额度逐任务路由。

## 硬规则：D 盘、不 C 盘
- 只改 `D:\tribody-mo\system\` 内文档，中间文件只放 `D:\tribody-mo\work\20261229-local-fourbody\`；不在 C 盘/桌面/下载/D盘其他目录新建文件，不改原三体目录。
- 凭据不写文档/回执/push；文档代码不 push 入仓（等 Hub 验收），只 push 回执与状态。

## 验收标准
- [ ] system 内 README/AGENTS/规则文档已改四体：成员4人含千问无Kimi、assignee枚举 doubao|antigravity|qwen、路由与额度规则、沟通只在D:\tribody-mo、任何文件不放C盘，逐文件列改动
- [ ] 全文 grep 证据：统计「三体」「TriBody」「Kimi」残留数，逐处列路径并说明已改或属历史标注；成员名四人齐全
- [ ] 文档与页面一致：启动命令、端口、成员名单、派活流程与第2段回执一致，不一致处已修正或回执列明
- [ ] 回执汇总三段结果：源目录、备份路径、改版路径、启动方式、未决事项（如旧版是否停用/迁移等老板决定），供 Muse 验收
- [ ] receipts/20261229-local-fourbody-qwen.md 含实际额度消耗；本文件 status 改 done/blocked，同步 state/tasks.md 并 commit+push；无凭据

## 上限与熔断
- 60m/额度触顶或同错重试2次：停，保留已改部分，回执 blocked 写卡点。

## 禁区
- 不发布、不付款、不点短信验证码；不删用户文件；不改代码逻辑（发现代码问题回执列明交 Hub 转派反重力）。
