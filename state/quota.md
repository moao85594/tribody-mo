# 四体额度状态

> 同步规则（2026-12-29 23:31 老板定，实时更新）：每次做完任务 done/blocked（免费也算），同一次 commit+push 里更新本文件自己那行（剩余/状态、重置时间、更新时间精确到分钟、备注写任务id+本次消耗）并在更新记录追加一行；回执同步填 quota_actual/quota_remaining/quota_reset/quota_updated_at/quota_source。pull 时先看本文件，避免超额度派发。未知写「未知」、估算标注，不编造，不写账号凭据。低额度/超限明确标注。

| Agent | 额度类型 | 剩余/状态 | 重置时间 | 更新时间 | 备注 |
|---|---|---|---|---|---|
| Muse（云端中枢） | 免费额度 | 未知 | 未知 | 2026-12-29 | 能干的先干，省反重力 |
| 豆包（本地） | 免费 | 免费跑量 | — | 2026-12-29 | 批量/日常/中文短文案优先；生视频/Pro 耗额度，派发未标注不用 |
| 反重力 Antigravity（本地，内用 Gemini） | 付费，已充值 | **28% 剩余**（已用 72%，`agy usage` 实测）⚠️低额度（触 20-30% 底线） | 2027-01-04T16:12:05Z（北京 2027-01-05 00:12） | 2026-12-30 00:06 | 完成 `quota-crosscheck-antigravity` + `quota-allocate-antigravity`（极低/低，平台显示）；纯脚本 `\TribodyScriptPull-Antigravity` pull；距底线仅余~8%，硬活按序省用 |
| 千问（本地智能体，2026-12-29 22:39 替代 Kimi） | 积分制付费 | 剩余积分未知；ping+指令确认低消耗 | 未知 | 2026-12-29 23:18 | 中文长文/长资料整理/本地执行，补反重力额度；能力已 ping 确认：本地文件/git/定时可用，不付款不点验证码 |

## 更新记录
- 2026-12-29 Muse 建表：反重力省额度、豆包免费优先、千问 待确认。
- 2026-12-29 22:59 Muse 千问版调整：Kimi 行改千问，额度未知待确认不编造。
- 2026-12-29 23:18 千问回执更新：积分制，剩余未知不编造；本次低消耗未超限。
- 2026-12-29 23:07 doubao 回执：本次接入测试实际消耗「免费」，未用 Pro/生视频；剩余仍为免费跑量。
- 2026-12-29 23:31 Muse：老板定额度实时更新，每次做完任务同批更新回执+本表，新增三份 quota-realtime 确认派发 pending。
- 2026-12-29 23:38 antigravity：`20261229-quota-realtime-antigravity` done；本次消耗：低（估算，未超限）；剩余：未知（付费，省着用）；重置：未知。
- 2026-12-29 23:38 Muse 紧急：老板报告反重力额度掉一半，AI 轮询检查耗额度；已派 stop-ai-poll-antigravity 停 AI cron 改脚本 pull，反重力标低额度、pending 暂停。
- 2026-12-29 23:47 Muse：老板睡前总指令额度不完/按重置时间合理分配/免费必拿；反重力维持低额度约剩一半只接放行硬活，豆包免费先行，千问待报积分重置，三份 boss-night-order 确认派发 pending。
- 2026-12-29 23:52 Muse：老板定额度交叉检查，轮换互核剩余（豆包核反重力、反重力核千问、千问核豆包+Muse），三份 quota-crosscheck 派发 pending，待回执对账。
- 2026-12-29 23:58 antigravity：`20261229-stop-ai-poll-antigravity` done；AI轮询 `task-166` 已停并建纯脚本计划任务 `\TribodyScriptPull-Antigravity`；本次消耗：低（估算，未超限）；剩余：约一半（老板报告）/未知 ⚠️低额度；重置：未知。
- 2026-12-30 00:02 Muse：老板纠正反重力省额度=合理分配继续干活；派 quota-allocate-antigravity 给预算表，pending 按序解除暂停。
- 2026-12-30 00:06 antigravity：`20261229-quota-crosscheck-antigravity` + `20261230-quota-allocate-antigravity` done；`agy.exe usage --json` 实测剩余 **28%**（已用 72%，⚠️低额度，重置 `2027-01-05 00:12` Asia/Shanghai）；千问台账交叉结论：`一致`（均标未知缺重置）。
