---
id: 20261230-review-all-tasks-antigravity
mode: pipeline
assignee: antigravity
participants: [doubao:全量主表, antigravity:极简核硬活段]
generator: antigravity
reviewer: muse
route_reason: "四体复查硬活段只有反重力能核（local-fourbody/refine代码页面段、额度预算）；实测只剩28%触底线，极简短回执、可与现有pending同批，不单独烧一轮。"
quota_estimate: "极低（短回执≤800字，不跑代码不并行子Agent）"
quota_limit: "极低；超限停下blocked转豆包"
time_limit: "15m"
priority: normal
status: pending
created_by: muse
---

# 全量复查·硬活段极简核（反重力）

老板2026-12-30定四体复查全部任务。你只核硬活段，不重做全表（豆包主表 dispatch/20261230-review-all-tasks-doubao.md）：
1. 你的pending四条（analyze-rules/boss-night-order/local-fourbody第2段/refine第2段）逐条：前置是否满足、预估消耗、建议顺序/可否转豆包千问；local-fourbody第1段豆包已定位备份是否够你开工。
2. 额度：28%剩余到2027-01-05重置的摊分是否还成立，本次消耗后剩余实测。
3. 自动执行：脚本pull正常否、AI轮询确已停、触发方式。
回执 receipts/20261230-review-all-tasks-antigravity.md ≤800字，5个quota字段齐，同批更新quota/tasks后push；可与boss-night+analyze合并同批做。禁AI轮询、禁C盘、凭据不push、不发布不付款。
验收：四条pending逐条结论+额度实测+触发方式，短回执push。
