---
id: 20261229-quota-crosscheck-qwen
assignee: qwen
status: pending
mode: critic
generator: qwen
reviewer: muse
priority: high
route_reason: "老板 23:52 定额度交叉检查；千问长资料核查，负责核豆包+Muse 台账并自报积分"
quota_estimate: "低"
quota_limit: "低，短回执，不并行子Agent"
time_limit: "15分钟"
created_by: muse
---

# 额度交叉检查（千问 → 核豆包+Muse + 自报）

老板 2026-12-29 23:52 定：**额度让成员自己交叉检查，查一下额度剩多少**，不能只靠自报。交叉轮换：豆包核反重力、反重力核千问、千问核豆包+Muse。Muse 汇总对账后汇报老板、更新工作台。

## 你要做的（三部分，一次回执）

### A. 自报千问额度
- 平台显示为准：剩余积分、已用、重置/到期时间；台账现在写「剩余积分未知」必须这次补上实测值，看不到写未知+卡点，不编造。
- 回执 frontmatter 带齐 5 字段：`quota_actual`/`quota_remaining`/`quota_reset`/`quota_updated_at`（Asia/Shanghai 精确到分钟）/`quota_source`（平台显示/估算/未知）。

### B. 交叉核豆包
- 对台账：`state/quota.md` 豆包行（免费跑量）vs `receipts/` 豆包回执额度字段，查一致性、更新时间、Pro/生视频限制有没有写清。
- 核实物：豆包应用已登录且额度/会员页可直接打开时，只看免费/Pro 剩余显示，不读对话、不点验证码、不输密码、不改设置；看不到写「无法核实+原因」。
- 结论三选一：`一致` / `不一致（台账X vs 实物Y）` / `无法核实（原因）`。

### C. 交叉核 Muse 台账
- `state/quota.md` Muse 行（未知）vs 仓库记录：指出缺什么（剩余/重置/更新时间），结论写明台账是否过期。Muse 真实额度由 Muse 自己补，你只核台账完整性，不编造 Muse 数字。

## 规则
- 只改 `state/quota.md` 自己（千问）那行+更新记录追加一行；豆包/Muse 的行不要替改，结论写回执，Muse 对账后统一改，防冲突。
- 排队：不打断正在 doing 的任务；优先于 analyze-rules/refine，share-quota 免费必拿不取消、本单做完再接，一次一条。
- 硬规则：沟通只在 `D:\tribody-mo`、任何文件禁 C 盘、不产生垃圾、不擅自发布付款验证码、凭据不 push、禁 AI 轮询只脚本 pull。脚本 pull 不唤醒 AI，本单靠老板/Hub 触发执行。

## 验收
- [ ] 回执 `receipts/20261229-quota-crosscheck-qwen.md`：自报积分/重置（5 字段齐）+ 豆包交叉结论 + Muse 台账完整性结论（均带台账值、实物/回执值、来源、核查时间）
- [ ] `state/quota.md` 千问行已更新为平台显示值（时间精确到分钟）+更新记录追加一行，未改他人行
- [ ] 本派发 status 改 done/blocked，state/tasks.md 同步，commit+push
