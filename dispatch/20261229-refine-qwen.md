---
id: 20261229-refine-qwen
mode: pipeline
assignee: qwen
participants: [doubao:完善指令与需求盘点, antigravity:网页实时实现, qwen:文档汇总核查]
generator: qwen
reviewer: muse
route_reason: 千问长文长资料，适合汇总三人完善条款、改文档与一致性核查，补反重力额度
quota_estimate: 低-中
quota_limit: 低-中；触顶停下回执blocked
time_limit: 90m
status: pending
created_by: muse
---

# 四体完善指令 · 第3段千问：文档完善汇总与核查

老板汇总指令（2026-12-29 23:27确认）：三体改四体千问、一个文件夹 D 盘禁 C 盘、参考开源、网页手机电脑实时看谁干活；成员完善指令自己做好。

## 前置
git pull 看 refine 第1/2段回执；未 done 先做文档核查部分，不空转。

## 任务
1. 自我完善：重读你的 instruction/folder-rule/c-drive-rule，列漏洞与完善条款。
2. 汇总三人完善条款成一份《四体指令完善版》建议稿（work/20261229-refine/ 或回执附件说明），冲突处标注等 Muse 拍板，不擅自改 AGENTS/README 正文，Muse 验收后再合并。
3. 文档一致性：grep 全仓「三体/TriBody/Kimi/C盘/仓库外」残留逐处分类（历史说明保留标注/须改），README/AGENTS/模板/state 与四体千问、一个文件夹、禁C盘、网页实时口径一致；使用说明写清手机电脑打开网页、看状态、派活、回执流程。
4. 核查网页验收证据与字段对照是否对齐，问题清单写回执。

## 硬规则（老板 2026-12-29 23:17/23:21/23:27 定）
- 所有沟通只在一个文件夹 `D:\tribody-mo`：派发 dispatch/、回执 receipts/、状态 state/，三位共用，不各自 clone、不在别处建沟通文件夹、不产生垃圾。
- 任何文件不要 C 盘，只放 `D:\tribody-mo`（中间产物 work/<任务id>/）；工具默认写 C 盘先改目录，改不了回执 blocked，不先写再搬。
- 参考开源 AFangTeam/TriBody-Agents（GitHub）：只读参考其架构/派发契约/监控台设计，不直接安装运行未审查代码、不复制凭据；借鉴点写进回执，改造成四体千问版。
- 不擅自发布、不付款、不点短信验证码；凭据/Cookie 绝不 push；不删用户文件；生成审核不同人，reviewer=Muse。
- 每10分钟 git pull，一次一条，开始前更新 state/tasks.md，完成写 receipts/<同名>.md（含实际额度消耗，未知写未知）+同步 state 并 commit+push；time/quota 触顶或同错重试2次停下回执 blocked。

## 验收标准
- [ ] receipts/20261229-refine-qwen.md：完善版汇总、残留清单、使用说明要点、实际额度
- [ ] status 与 state/tasks.md 同步 push；无凭据无C盘文件
