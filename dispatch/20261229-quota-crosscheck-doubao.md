---
id: 20261229-quota-crosscheck-doubao
assignee: doubao
status: pending
mode: critic
generator: doubao
reviewer: muse
priority: high
route_reason: "老板 23:52 定额度交叉检查；豆包免费跑量，负责核反重力（额度掉一半最关键）"
quota_estimate: "免费"
quota_limit: "免费，不用 Pro/生视频"
time_limit: "15分钟"
created_by: muse
---

# 额度交叉检查（豆包 → 核反重力 + 自报）

老板 2026-12-29 23:52 定：**额度让成员自己交叉检查，查一下额度剩多少**，不能只靠自报。交叉轮换：豆包核反重力、反重力核千问、千问核豆包+Muse。Muse 汇总对账后汇报老板、更新工作台。

## 你要做的（两部分，一次回执）

### A. 自报豆包额度
- 平台显示为准：免费状态、Pro/生视频等耗额度功能剩余次数或限制、重置时间；看不到写「未知」，不编造。
- 回执 frontmatter 带齐 5 字段：`quota_actual`（本次免费写免费）/`quota_remaining`/`quota_reset`/`quota_updated_at`（Asia/Shanghai 精确到分钟）/`quota_source`（平台显示/估算/未知）。

### B. 交叉核反重力额度
- 先对台账：`state/quota.md` 反重力行（约剩一半⚠️低额度，来源是老板 23:38 报告、平台显示待确认）vs `receipts/` 里反重力已有回执的额度字段，查：数字对不对得上、更新时间是否过期、重置时间是否缺失。
- 再核实物：反重力应用若在电脑上已登录且额度/用量页可直接打开，只看额度显示数字（剩余/已用/重置），不读对话内容、不点验证码、不输密码、不改任何设置；要登录/验证码/看不到 → 写「无法核实+卡点」，不硬闯。截图如需留证只存 `D:\tribody-mo\work\20261229-quota-crosscheck-doubao\` 不 push，回执只写数字。
- 结论三选一写明：`一致` / `不一致（台账X vs 实物Y）` / `无法核实（原因）`；不一致时以平台显示为准写清差多少。

## 规则
- 只改 `state/quota.md` 自己（豆包）那行+更新记录追加一行；反重力的行不要替他改，核查结论写回执，Muse 对账后统一改，防冲突。
- 排队：不打断正在 doing 的任务；优先于 analyze-rules/refine/share-quota，export-cookies/close-chatgpt-app 已在做则做完再接本单，一次一条。
- 硬规则：沟通只在 `D:\tribody-mo`、任何文件禁 C 盘、不产生垃圾、不擅自发布付款验证码、凭据不 push、禁 AI 轮询只脚本 pull。脚本 pull 不唤醒 AI，本单靠老板/Hub 触发执行。

## 验收
- [ ] 回执 `receipts/20261229-quota-crosscheck-doubao.md`：自报额度（5 字段齐）+ 反重力交叉结论（一致/不一致/无法核实，带台账值、实物值、来源、核查时间）
- [ ] `state/quota.md` 豆包行已更新（时间精确到分钟）+更新记录追加一行，未改他人行
- [ ] 本派发 status 改 done/blocked，state/tasks.md 同步，commit+push
