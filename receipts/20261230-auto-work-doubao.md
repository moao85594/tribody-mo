---
id: 20261230-auto-work-doubao
mode: solo
assignee: doubao
generator: doubao
reviewer: muse
status: done
quota_actual: "免费（改脚本+更新定时任务+本地只读排查，未用 Pro 模型/生视频）"
quota_remaining: "免费跑量；本地无平台计量入口，剩余数字无法离线核实（未知，不编造）"
quota_reset: "—（免费，无重置周期；若为计量套餐则重置时间未知）"
quota_updated_at: "2026-12-30 01:21"
quota_source: "无法核实（本地无额度查询入口；Preferences/本地订阅库未见已购会员标记，余额数值在服务端不可离线读取）"
time_actual: "约 15 分钟"
---

# 回执：豆包自动干活配置（老板不用盯电脑）

## 结果
自动机制已落地：脚本层零 AI 消耗写旗标，AI 定时任务见旗标才醒、无旗标立刻结束，队列按序自动续跑，防重复/防双会话规则已写进定时任务指令。**平台定时最小间隔为 1 小时，30 分钟不可达，实际按 60 分钟唤醒**（派发备选口径：醒来若扣计量额度则降到 60 分钟，与平台约束一致）。

## 1. 脚本旗标机制（已配置并验证）
- 脚本：`D:\_tools\tribody-pull.ps1`（既有 10 分钟纯脚本 pull，零 AI 消耗）；本轮新增仓库内旗标 `D:\tribody-mo\work\doubao-pending.flag`（id 列表 + 生成时间），与既有 `D:\_tmp\tribody-pending-doubao.md` 同步；无 pending 时两个旗标一并删除。
- 扫描口径：`dispatch/*.md`（排除 `_template.md`），frontmatter 同时命中 `assignee: doubao` 与 `status: pending`。
- 验证：本轮脚本运行 exit 0，旗标写入两条 `20261230-auto-work-doubao.md`、`20261230-review-all-tasks-doubao.md`；`work/` 已在 `.gitignore`，旗标不进仓库。
- 脚本不唤醒 AI、不判断业务、不 push；日志 `D:\_tmp\tribody-pull.log`。

## 2. AI 定时任务（已建/已更新）
- 任务名：「Tribody 轮询待办派发并回执」；运行环境：本地电脑 MOAO；状态 Active。
- 调度：cron `7 * * * *`（每小时第 7 分钟），下次运行 **2026-12-30 02:07:00** Asia/Shanghai。平台不支持 30 分钟间隔，故按 60 分钟。
- 指令已写入：先跑脚本看旗标，**旗标不存在/为空立即结束**（不读派发、不汇总、不写回执、不制造改动）；有旗标才按单轴一条执行；开工先在 `state/tasks.md` 登记 doing；done/blocked 不重跑、blocked 不自动循环重试；push 失败本地保留下轮再推，不循环重试烧额度。
- 本次唤醒即由该定时任务触发；本轮完成配置条后，下一次自动运行（02:07）将从旗标队列取 `20261230-review-all-tasks-doubao`（`wake-qwen-bailian-doubao` 上轮已 blocked 不重跑）。

## 3. 豆包额度实测结论（按老板质疑实查）
- 本地排查：`Preferences` 仅含会员订阅引导链接（`/member/subscription?…need_upgrade…`、`family_member_role=not_in_family`），未见已购会员/Pro 标记；`commerce_subscription_db`/`BudgetDatabase`/`discounts_db`/`discount_infos_db` 本地无有效余额表；`.doubao` 工作区无用量/计量文件。
- **结论：本地无平台额度查询入口，无法离线读出剩余 Token/次数与重置时间；按免费状态登记，剩余/重置记未知，不编造。**
- 卡点：如需实测剩余数字，需老板在豆包客户端「我的/会员/额度」页面查看后报数字，或由平台开放本地用量接口；本侧不使用 Pro/生视频，不充值。

## 4. 自动队列顺序与防重复规则
- 队列：`auto-work-doubao`（本条，配置）→ `wake-qwen-bailian-doubao`（高优先；需老板本人粘 Key 的步骤老板不在电脑前就先做能做的，卡点 blocked 不卡死整队）→ `review-all-tasks-doubao` → 之后新 pending 按优先级/创建时间排队；依赖未满足跳过下一条，一条 blocked 不停整队。
- 防重复：doing 未超 time_limit 不重复执行；done/blocked 不重跑；blocked 等新派发或老板/Hub 解锁；solo 一次一条，不并行多会话抢同一队列。

## 5. 电源睡眠现状（未改动）
- 电源方案：高性能（SCHEME_MIN）；交流/直流「在此时间后睡眠」均为 `0`（永不睡眠）；「关闭显示」均为 `0`（永不关闭）。无需修改，原值即满足定时任务运行前提。
- 提醒：自动运行前提为电脑开机、联网、豆包保持登录；合盖行为未改，老板合盖可能导致任务跑不了，需保持合盖不休眠或不合盖。

## 6. 三条脚本 pull 任务现状（只读核对）
| 任务 | 状态 | 上次运行 | 结果 | 下次运行 | 漏跑 |
|---|---|---|---|---|---|
| TribodyGitPull（豆包） | Ready | 2026-12-30 01:18:18 | 0 | 01:28:28 | 0 |
| TribodyQwenPull（千问） | Ready | 2026-12-30 01:17:17 | 0 | 01:27:27 | 0 |
| TribodyScriptPull-Antigravity | Ready | 2026-12-30 01:17:17 | 0 | 01:27:27 | 0 |

## 验收对照
- [x] 脚本旗标机制已配置并验证：有 pending 写旗标、无 pending 删旗标；证据：`D:\_tools\tribody-pull.ps1`、`work\doubao-pending.flag`（本轮两条）、脚本 exit 0。
- [x] 豆包定时任务已建：见旗标才醒、无旗标立刻结束；任务名/间隔/下次运行见第 2 节；间隔受平台限制为 60 分钟（30 分钟不可达，已注明）。
- [x] 豆包额度实测结论：本地无计量入口，剩余/重置未知，卡点写明；未只写「免费跑量」蒙混。
- [x] 自动队列顺序表 + 防重复规则确认（第 4 节）。
- [x] 电源睡眠现状记录（第 5 节），未改设置。
- [x] 回执 5 个 quota 字段齐；`state/quota.md` 豆包行、`state/tasks.md` 同批更新。

## 未决
- 豆包平台实际剩余额度/重置时间：本地不可实测，待老板在客户端页面查看后回填，或平台开放本地用量接口。
- 30 分钟唤醒间隔：平台定时最小 1 小时，当前按 60 分钟；若后续平台放开更短间隔再调。
- 自动运行前提：电脑开机联网、豆包登录、不合盖导致休眠。

## 额度实时更新
- [x] 已更新 `state/quota.md` 自己行（2026-12-30 01:21，备注含本任务 id + 免费消耗）+ 更新记录追加一行。
- 本次消耗：免费；剩余：免费跑量（数字未知）；重置：—/未知；来源：本地无法核实。
