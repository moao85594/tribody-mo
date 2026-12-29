---
id: 20261229-quota-realtime-antigravity
assignee: antigravity
status: pending
mode: solo
generator: antigravity
reviewer: muse
route_reason: "老板新规则须每位本地成员确认并首次执行"
quota_estimate: "低"
quota_limit: "低"
time_limit: "10分钟"
created_by: muse
---

# 额度实时更新确认（反重力）

老板 2026-12-29 23:31 定：**每次做完任务，都要把额度实时更新。**

- 每次任务 done 或 blocked（免费也算），同一次 commit+push 里更新，不攒批、不只写回执不更新额度表、不为更新额度单独多跑一轮 AI。
- 回执 frontmatter 必填：`quota_actual` 本次消耗、`quota_remaining` 做完后剩余/状态、`quota_reset` 重置时间、`quota_updated_at` 更新时间（Asia/Shanghai 精确到分钟）、`quota_source` 平台显示/估算/未知。未知写未知、估算标注，不编造。付费额度省着用，剩余/重置尽量写平台显示值，低额度明确标注。
- 同步更新 `state/quota.md` 只改自己那行（剩余/状态、重置、更新时间、备注写任务 id+消耗）+「更新记录」追加一行；不改别人的行，冲突先 pull 合并不强推。
- 低额度/快见底/超 `quota_limit` 在回执和 quota.md 明确标「低额度/超限」。
- 硬规则不变：沟通只在 `D:\tribody-mo`、任何文件禁 C 盘、不产生垃圾、不擅自发布付款验证码、凭据不 push。每 10 分钟 pull，排队在现有 pending 后一次一条。

## 验收
- [ ] 已读 AGENTS.md/README.md/state/quota.md 新增「额度实时更新」
- [ ] 回执 `receipts/20261229-quota-realtime-antigravity.md` 确认今后每次做完照此执行，且本回执本身带齐 5 个 quota 字段（首次示范）
- [ ] `state/quota.md` 自己那行已按新规更新（时间精确到分钟）+更新记录追加一行
- [ ] 本派发 status 改 done，state/tasks.md 同步，commit+push
