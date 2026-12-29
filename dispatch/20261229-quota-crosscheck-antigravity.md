---
id: 20261229-quota-crosscheck-antigravity
assignee: antigravity
status: pending
mode: critic
generator: antigravity
reviewer: muse
priority: high
route_reason: "老板 23:52 定额度交叉检查；反重力约剩一半低额度，本单极简短回执、只核台账不跑重活"
quota_estimate: "极低"
quota_limit: "极低，短回执≤800字，不并行子Agent、不跑代码"
time_limit: "10分钟"
created_by: muse
---

# 额度交叉检查（反重力 → 自报 + 核千问台账）

老板 2026-12-29 23:52 定：**额度让成员自己交叉检查，查一下额度剩多少**。交叉轮换：豆包核反重力、反重力核千问、千问核豆包+Muse。Muse 汇总对账汇报老板。

**前置：先做完 `20261229-stop-ai-poll-antigravity`（停 AI 轮询改脚本 pull）再接本单；其他 pending 继续暂停。** 本单是老板点名的额度核查，属放行小活，做完立刻停，不顺手接别的。

## 你要做的（两部分，一次短回执）

### A. 自报反重力额度（最重要）
- 平台显示为准：剩余多少（百分比/次数/额度值照平台原样写）、已用、重置时间；老板 23:38 报告「约剩一半」是否属实，写明实测值。
- 回执 frontmatter 带齐 5 字段：`quota_actual`/`quota_remaining`/`quota_reset`/`quota_updated_at`（Asia/Shanghai 精确到分钟）/`quota_source`（平台显示/估算/未知）。看不到写未知不编造；低额度明确标注。

### B. 交叉核千问台账（只看仓库，不打开千问应用，省额度）
- 对 `state/quota.md` 千问行（剩余积分未知、更新 23:18）vs `receipts/` 千问回执额度字段：对不对得上、是否过期、重置时间缺不缺。
- 结论三选一：`一致` / `不一致（台账X vs 回执Y）` / `无法核实（原因）`。千问实物积分由千问自报+豆包轮换核，你不重复打开应用烧额度。

## 规则
- 只改 `state/quota.md` 自己（反重力）那行+更新记录追加一行；千问行不要替他改，结论写回执 Muse 对账。
- 硬规则：沟通只在 `D:\tribody-mo`、任何文件禁 C 盘、不产生垃圾、不擅自发布付款验证码、凭据不 push、禁 AI 轮询只脚本 pull。

## 验收
- [ ] 回执 `receipts/20261229-quota-crosscheck-antigravity.md` ≤800字：自报剩余/重置（5 字段齐，注明约剩一半是否属实）+ 千问台账交叉结论
- [ ] `state/quota.md` 反重力行已更新为平台显示值（时间精确到分钟）+更新记录追加一行，未改他人行
- [ ] 本派发 status 改 done/blocked，state/tasks.md 同步，commit+push 后停
