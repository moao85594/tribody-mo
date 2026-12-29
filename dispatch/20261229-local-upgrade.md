---
id: 20261229-local-upgrade
assignee: doubao
route_reason: 本地文件执行活，豆包免费+能碰本地文件；不烧反重力额度
quota_estimate: 免费
status: pending
created_by: muse
---

# 本地已建三体系统（参考 AFangTeam/TriBody-Agents）改四体并双向同步

## 目标
用户澄清（2026-12-29）：电脑上已按开源 **AFangTeam/TriBody-Agents**（已适配 astra 6.3，原指令是发给 antigravity：「帮我在 GitHub上按照AFangTeam/TriBody-Agents 配置三体多 Agent 系统。」）配置了三体系统。本地 agent 参考这个原版、把本地系统改成四体（加 Kimi），并运用/双向同步到用户自己的系统仓库 https://github.com/moao85594/tribody-mo ，完成后写回执 push。

## 参考原版架构原则（以本地已配置版本为准）
改造时保留原版 TriBody-Agents 的架构原则，不要推倒重写；本地已配置版本与下面有出入时，以本地版本为准并在回执列明差异：
- **角色分离**：中枢协调 / 重执行 / 稀缺高判断咨询分开，不让一个 agent 包办派发+执行+验收
- **预算感知路由**：按额度与任务难度选执行者，贵额度只留硬活（对应本仓库：反重力省额度、豆包/Kimi/Muse 免费优先）
- **派发契约**：每条派发写清用户原话/意图与非目标、assignee、route_reason、quota_estimate、可机验验收标准、已验证证据、禁区；单轴派发，一次一条
- **验收分离**：「执行完成」≠「已验证」；回执写结果/证据路径/实际额度消耗，Hub 逐条对照验收标准验收
- **返工熔断**：同一任务返工 3 次停下复盘，不无限重试烧额度
- **上下文卫生与诚实遥测**：派发/回执只带必要上下文；额度、进度、阻塞如实写，未知写未知不编造；同步 `state/quota.md` + `state/tasks.md`
- 原版默认 Hub/Executor/Advisor 岗位在本系统不固定：四体按特长+额度逐任务路由（见下），角色分离原则保留、具体人选灵活

## 输入
- GitHub 仓库（用户自己的系统仓库）：https://github.com/moao85594/tribody-mo （先 clone/pull，读 README.md、AGENTS.md、state/status.md、state/quota.md、state/tasks.md，以仓库最新四体规则为准）
- 本地已建三体系统：已按 AFangTeam/TriBody-Agents 配置，位置由豆包在用户电脑上查找（如桌面/文档/D 盘/用户目录下含三体/TriBody/AGENTS/dispatch 等字样的目录）；找不到回执 `blocked` 并写明找过哪些位置，不要瞎建新目录冒充。先读本地系统的 README/AGENTS/架构文档，确认其原版角色、派发/回执格式、验收与熔断规则，再动手改
- 四体：Muse 中枢、豆包、反重力 Antigravity、Kimi
- 规则：把擅长的事交给擅长的人，不要固定某一个事情；Muse 按特长+额度逐任务路由，派发写 route_reason + quota_estimate，回执写实际额度消耗。默认倾向文案→反重力、执行→豆包、长资料/中文长文→Kimi，可调整
- 额度：反重力有额度且用得很快，省着用，只接硬活（代码/视频拆分镜/长文结构）；批量/日常/中文短文案优先豆包免费跑；超长上下文/中文长文/长资料整理优先 Kimi 补反重力额度
- 特长参考：豆包中文语感/本地文件/免费跑量/生图；反重力长文结构/代码/视频拆分镜/多 Agent 并行（Gemini 本身不能跑本地活，能跑的是反重力）；Kimi 超长上下文/中文长文/长资料整理；Muse 云端常驻/派发验收/定时/浏览器

## 验收标准
- [ ] 回执写明本地三体系统目录的完整路径、原有文件清单（改前备份或 git 记录，能回滚；不删用户文件）
- [ ] 本地系统已改四体：成员含 Kimi，assignee 枚举 doubao|antigravity|kimi，含 Kimi ping/接入说明（本地文件/git 能力待确认，干不了回执 blocked）
- [ ] 本地规则已更新：不固定分工、按特长+额度路由、反重力省额度只接硬活、批量日常走豆包免费、长资料走 Kimi
- [ ] 保留原版架构原则：角色分离、预算感知路由、派发契约、验收分离（完成≠已验证）、返工 3 次熔断、上下文卫生与诚实遥测；回执列明本地原版与本派发描述的差异（以本地已配置版本为准）
- [ ] 与 GitHub 仓库双向同步：本地已 clone/pull 最新版；本地系统改四体的规则/模板同步 push 到 tribody-mo（或回执列明待 Hub 合并的差异），仓库最新四体规则同步回本地系统；两边 README/AGENTS/status/quota/tasks 不冲突，有本地独有内容先保留并在回执列明，不覆盖仓库最新规则
- [ ] 本地系统同步额度/任务状态：含 `state/quota.md`（各 agent 额度/剩余/重置时间）和 `state/tasks.md`（运行中任务：谁在跑什么/进度/开始时间）；每次派发/回执同步更新这两文件，pull 时先看避免重复派发和超额度；本任务开始/完成时也更新这两文件
- [ ] receipts/20261229-local-upgrade.md 回执：改了哪些文件、同步方式（clone/pull 路径）、差异/未决、实际额度消耗；本文件 status 改 done（或 blocked 写原因）并 commit + push
- [ ] 回执无账号/密码/Cookie/验证码等凭据

## 禁区
- 不发布未授权内容；不付款、不点最终付款；不点短信验证码，遇登录/验证拦截停下回执 blocked
- Cookie/账号密码/验证码等凭据不 push 本仓库、不写回执
- 不删用户文件；破坏性改动先备份/报备；不自行改派给反重力烧额度
