---
id: 20261230-qwen-activated-resume-qwen
mode: solo
assignee: qwen
participants: []
generator: qwen
reviewer: muse
route_reason: "老板已手动激活千问，千问是本地长文/长资料/文档核查担当；自报额度与恢复自己队列只能千问本人做。豆包正跑抖音本地发布队列，反重力剩17%低于20%底线暂停中高耗，均不派。"
quota_estimate: "低（自报额度+短回执+一条文档复查补正文，solo一次一条）"
quota_limit: "只做本派发两步；额度不明或低额度先只报额度停下，不硬撑、不充值"
time_limit: "40m"
status: pending
created_by: muse
---

# 千问已手动激活：自报额度并恢复队列

## 老板原意（完整传达，不缩水）
老板 2026-12-30 09:22 说：「千问我已经手动激活了」。背景：千问此前没额度（老板 00:12 报告），阿里云百炼免费额度已领但未接上——豆包唤醒核实结论 C：千问聊天外壳没有自定义 API 入口填不进百炼 Key，内嵌 SDK 理论可走百炼兼容端点但需老板本人建 Key 授权配置，未接入未充值。千问因此停接：`20261230-review-all-tasks-qwen` 因前置未恢复 blocked（已附只读对账，额度恢复后补正文核），`20261229-share-quota-qwen` blocked（缺老板邀请码+授权发布账号），`20261229-local-fourbody-qwen` 与 `20261229-refine-qwen` pending 等反重力第2段前置（反重力剩 17% 低于底线暂停）。现在老板手动激活了千问，Hub 派千问自报当前额度、更新台账、恢复前置已满足的队列，一次一条 solo 省额度，结果反馈老板。

## 目标
1. 千问自报当前额度/激活方式，更新 `state/quota.md` 千问行。
2. 恢复 pending/blocked 队列中前置已满足的任务，solo 一次一条按序执行。
3. 回执给 Muse 验收汇总汇报老板。

## 具体要求

### 第一步：自报额度（先做，短回执）
- 报告当前额度状态：剩余积分/额度数字（平台显示为准，看不到写未知不编造）、重置时间、激活方式类别（如：千问积分恢复/会员/百炼接入/其他，只写类别）。
- **绝不索要、不记录、不写回执任何 Key/凭据值**；激活涉及凭据的只写「老板手动激活」不写内容。
- 同批更新 `state/quota.md` 千问自己那行（剩余/状态、重置、更新时间精确到分钟、备注写本任务 id）+ 更新记录追加一行；不改别人的行。
- 若额度仍为零/激活未生效：回执 blocked 写清平台显示与卡点，停下等老板，不充值、不硬撑跑队列。

### 第二步：恢复队列（额度确认可用后，solo 一次一条）
按序执行前置已满足的，只做一条做完再下一条，省额度短回执：
1. `20261230-review-all-tasks-qwen` 补正文核：此前 blocked 只附只读对账，现额度恢复，补完文档段正文核（队列对账/文档过期/额度实报），更新该派发 status 与回执，同步 tasks.md 该行。
2. `20261229-local-fourbody-qwen`、`20261229-refine-qwen`：前置是反重力第2段（local-fourbody-antigravity / refine-antigravity），反重力 17% 暂停中——**前置未满足不执行**，只在回执确认仍排队等前置，不抢跑不改代码页面。
3. `20261229-share-quota-qwen`：blocked 原因是缺老板邀请码+授权发布账号，与额度无关——**不恢复**，回执注明仍等老板给邀请码/账号，不自行发帖。

### 纪律
- solo 一次一条，不并行、不双会话重复执行（防烧积分）；开始前先 pull 看 tasks.md/quota.md，置 doing 防重复。
- 禁 C 盘一文件夹：中间文件只放 `D:\tribody-mo\work\20261230-qwen-activated-resume-qwen\`，用完清理；沟通只在 dispatch/receipts/state。
- 禁 AI 轮询：脚本 pull+旗标见活才醒，无旗标立刻结束。
- 额度纪律：预留底线不用完，低额度提前标注停接转派；回执 5 个 quota 字段齐全（quota_actual/quota_remaining/quota_reset/quota_updated_at/quota_source），同批更新 quota.md+tasks.md 一次 push。
- 不付款不充值不开自动续费，不点验证码不索密码，凭据不 push 不写回执。

## 阻塞处理
- 额度仍零/激活未生效/要验证码登录：回执 blocked 写清平台显示与卡点，等老板，不硬闯不充值。
- pull 冲突：停下 blocked 不强推不覆盖别人回执。

## 验收标准（可机验）
- [ ] 回执自报额度剩余/重置/激活方式类别，无任何 Key/凭据值
- [ ] quota.md 千问行已更新（剩余/重置/分钟级时间/本任务 id），未改他人行
- [ ] review-all-tasks-qwen 正文核补完或明确 blocked 原因，tasks.md 同步
- [ ] local-fourbody-qwen/refine-qwen 确认仍等反重力前置未抢跑；share-quota-qwen 确认仍等邀请码/账号未发帖
- [ ] solo 一次一条，5 个 quota 字段齐全，禁 C 盘，凭据未 push

## 上限与熔断
- time_limit 40m；同错重试 ≤2 次，超了停下回执 blocked，不空转。
- 额度低/不明先只报额度停下，不为跑队列透支。

## 禁区
- 不记录/不外传任何 Key 凭据值；不充值不付款不开自动续费
- 不点验证码不索密码；不抢跑等前置任务；不自行发帖分享
- 禁 C 盘；凭据不 push 不写回执
