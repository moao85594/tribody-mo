---
id: 20261230-review-all-tasks-doubao
mode: pipeline
assignee: doubao
participants: [doubao:全量复查主表, antigravity:极简核硬活段, qwen:额度恢复后核长文文档段]
generator: doubao
reviewer: muse
route_reason: "老板2026-12-30 00:40定：把Muse那些任务交给四体系统再复查一遍。豆包免费跑量先做全量主表；反重力只剩28%只极简核硬活，千问没额度待百炼接入后核文档，不烧额度凑人数。"
quota_estimate: "免费（豆包不用Pro/生视频）"
quota_limit: "豆包免费；不触发反重力/千问额外AI轮询"
time_limit: "30m"
priority: high
status: pending
created_by: muse
---

# 全量任务待办复查（豆包主表）

## 目标
把 Muse 手上全部任务与四体仓库队列逐条复查一遍，给老板一张可信总表：每条现在到底 done/doing/blocked/pending、证据在哪、卡谁、下一步谁做、额度够不够。不重复执行已 done，不把 pending 写成已完成。

## 先 pull 对账（防旧账）
1. 先 `git pull`，以远端最新为准（已知基线 f38b79b：豆包12条10 done/2 blocked）。读 `state/tasks.md`、`state/quota.md`、`state/status.md`、dispatch/receipts 目录清单。
2. 逐条核 dispatch status 与 receipts 是否对得上、tasks.md 状态是否一致；不一致列「账实不符」并写哪边证据更硬，不擅自改别人回执。

## 复查范围（全部，逐条给结论）
A. 四体仓库队列：全部 dispatch（done/blocked/pending/doing/cancelled 分开计数），重点未完：
- blocked：export-cookies（抖音77条已导private未进仓，YouTube/X卡登录）、share-quota-doubao（无专属链接/可用账号未发）
- pending：wake-qwen-bailian-doubao、antigravity的analyze-rules/boss-night-order/local-fourbody第2段/refine第2段、qwen的analyze/boss-night/c-drive/folder/local-fourbody第3段/quota-realtime/refine/share-quota（注意qwen 7条曾置doing、crosscheck已done，核实际回执防双会话重复）
- 自动执行机制：豆包/千问/反重力脚本pull是否正常、下次运行、AI是否会被唤醒、旗标机制；豆包额度实查（老板问「好像不是零免费」：查平台显示/消耗记录，写实测值或无法核实卡点，不许只写免费跑量蒙混）
B. Muse 云端任务（豆包只核本地可核部分，云端项标「待Muse自查」不编造）：
- 自媒体：头条/知乎/小红书（警告后每天1篇随机、12-30 video-001）/抖音（cookie已导待老板发文件导入）/YouTube/X（待登录导出）/邀请码每天≤1
- RelaySIM：买家页、小荷包二维码2027-01-04 16:03过期、无线索无订单、闲鱼等开店
- 个人美国SIM TangTalk ¥311暂停未付款；ChatGPT桌面已关只留网页（核进程/自启实物）；n8n只读审计；电脑不关机电源设置；本地三体改四体（E:\TriBody-Agents已定位备份，核第2/3段前置）
- 定时：工作台07:00/自媒体07:35/简报08:11/午12:15/晚19:40/云盘1小时/四体回执30分钟（标待Muse自查）
C. 额度总账：Muse未知预留20%、豆包实查、反重力28%重置2027-01-05 00:12、千问没额度百炼已领待接入；每条未完任务标预估消耗与建议执行者（免费先行、硬活才反重力）。

## 回执要求
- `receipts/20261230-review-all-tasks-doubao.md` 一张总表：任务/状态/证据路径或commit/卡点/下一步/负责人/预估额度；顶部汇总计数与最优先3条。
- 明确回答：豆包能否自动执行（脚本pull≠AI自动干活，触发方式写清）、豆包额度实测、抖音/YouTube/X接入到哪一步。
- frontmatter带5个quota字段；同批更新quota.md自己行、tasks.md本条；一次commit+push。短表不写长文。

## 验收
- [ ] dispatch/receipts/tasks三账计数对齐，账实不符逐条列出
- [ ] 上述A/B/C每条有状态+证据/卡点+下一步，无遗漏无编造
- [ ] 豆包额度实测值或无法核实卡点明确；自动执行机制结论明确
- [ ] 回执5 quota字段齐，quota/tasks同批push

## 禁区
不重复执行done任务；不发布不付款不点验证码；cookie/Key等凭据不读不push不写回执；只在D:\tribody-mo、禁C盘、work中间文件清理；禁AI轮询。
