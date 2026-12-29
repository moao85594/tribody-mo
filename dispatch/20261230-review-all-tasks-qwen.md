---
id: 20261230-review-all-tasks-qwen
mode: pipeline
assignee: qwen
participants: [doubao:全量主表, qwen:额度恢复后核文档段]
generator: qwen
reviewer: muse
route_reason: "四体复查文档/长文段归千问；千问已没额度、百炼免费待接入，本条排在wake-qwen-bailian恢复之后，不烧付费积分。"
quota_estimate: "低（只用百炼免费额度或重置后额度）"
quota_limit: "只许免费额度；无免费额度blocked等老板，不充值"
time_limit: "20m"
priority: normal
status: blocked
created_by: muse
---

# 全量复查·文档段核（千问，额度恢复后）

老板2026-12-30定四体复查全部任务。前置：wake-qwen-bailian接入成功或额度重置；未恢复回执blocked不硬撑不充值。
只核你的段（豆包主表 dispatch/20261230-review-all-tasks-doubao.md）：
1. 你的队列逐条对账（folder/c-drive/analyze/boss-night/quota-realtime/refine/share-quota/local-fourbody第3段）：done/doing/pending以回执为准，防双会话重复执行，doing无回执的写卡点。
2. 文档一致性：README/AGENTS/state三账有无过期说法（如自动执行、额度未知），列清单不擅自大改。
3. 额度实报：来源（百炼免费/积分）、剩余、重置/到期；自动执行旗标机制是否正常。
回执 receipts/20261230-review-all-tasks-qwen.md 短表，5个quota字段齐，同批更新quota/tasks后push。禁AI轮询、禁C盘、凭据不push、不发布不付款不点验证码。
验收：队列逐条对账+文档过期清单+额度实报，push完成。
