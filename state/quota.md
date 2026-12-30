# 四体额度状态

> 同步规则（2026-12-29 23:31 老板定，实时更新）：每次做完任务 done/blocked（免费也算），同一次 commit+push 里更新本文件自己那行（剩余/状态、重置时间、更新时间精确到分钟、备注写任务id+本次消耗）并在更新记录追加一行；回执同步填 quota_actual/quota_remaining/quota_reset/quota_updated_at/quota_source。pull 时先看本文件，避免超额度派发。未知写「未知」、估算标注，不编造，不写账号凭据。低额度/超限明确标注。

| Agent | 额度类型 | 剩余/状态 | 重置时间 | 更新时间 | 备注 |
|---|---|---|---|---|---|
| Muse（云端中枢） | 免费额度 | 未知 | 未知 | 2026-12-29 | 能干的先干，省反重力 |
| 豆包（本地） | 免费 | 免费跑量；本地无计量入口，剩余数字未知；Pro/生视频未使用 | —（免费，无重置周期；计量套餐重置时间未知） | 2026-12-30 15:18 | 批量/日常/中文短文案优先；`wake-qwen-bailian-doubao` blocked（结论 C，本地只读排查免费）；`auto-work-doubao` done；`review-all-tasks-doubao` done；`export-youtube-x-cookies-doubao` blocked（锁库离线不可导）；`export-youtube-x-close-browser-doubao` blocked（v20 ABE 不可离线解；账号已核：YouTube @adaexplainsai 存在、X @mo0362358878561 已登录）；`publish-ada-video-douyin-doubao` blocked（既有作品被限制自己可见，停发未上传未申诉）；`douyin-readonly-check-doubao` done；`n8n-readonly-audit-doubao` done；`upload-buyer-page-netlify-doubao` blocked；`youtube-x-local-profile-prepare-doubao` blocked；`n8n-fullset-install-doubao` blocked（n8n 安装受阻：原生模块无 Win 预编译+无 VS C++ 工具链；E 盘备份+计划任务、向日葵只读核、C 盘审计清单已完成；未用 Pro/生视频）；`douyin-ai-prefill-doubao` blocked（浏览器前台焦点失败，PC 客户端为个人号 moao 与目标号阿达讲AI不匹配，未上传未预填）；`douyin-comment-active-doubao` blocked（同卡点，未发评论未互动）；生视频/Pro 派发未标注不用 |
| 反重力 Antigravity（本地，内用 Gemini） | 付费，已充值 | **17% 剩余**（已用 83%，`agy usage` 实测）⚠️低额度触底线（已低于 20% 底线） | 2027-01-04T16:12:05Z（北京 2027-01-05 00:12） | 2026-12-30 00:46 | 同批完成 `boss-night-order` + `analyze-rules` + `review-all-tasks`（极低，平台显示）；已低于 20% 硬底线，暂停接 `local-fourbody`/`refine`/自动活，待重置或 Hub 拍板 |
| 千问（本地智能体，2026-12-29 22:39 替代 Kimi） | 积分制付费 | **可用**（老板 2026-12-30 09:22 手动激活，本会话正常执行为证）；具体积分数字未知（客户端无查询入口，不编造）；百炼未接入（wake blocked 结论C） | 未知 | 2026-12-30 12:35 | `20261230-n8n-fullset-review-qwen` done：独立复核豆包全套办执行结果，6项实测全通过无分歧；本次消耗低，未充值 |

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
- 2026-12-30 00:26 Muse：老板报千问已没额度、刚领阿里云百炼免费额度；派豆包唤醒千问核实自定义API入口接入（Key老板本人粘贴、只扣免费额度不充值），千问行标已没额度待接入，待回执对账。
- 2026-12-30 00:10 qwen：`20261229-quota-crosscheck-qwen` done；自报剩余积分未知（本地无平台查询入口，卡点已写明）；豆包台账vs回执`一致`、实物`无法核实`（省额度不开GUI）；Muse台账`过期/不完整`（剩余/重置/分钟级时间全缺）；千问省额度自动化落地：TribodyQwenPull 纯脚本pull+旗标，AI见旗标才执行。
- 2026-12-30 00:17 doubao：12 条队列清完（10 done / 2 blocked：export-cookies、share-quota）；本次消耗免费，剩余免费跑量，重置 —，来源未知（本地无额度查询入口）；未用 Pro/生视频。
- 2026-12-30 00:46 antigravity：`boss-night-order` + `analyze-rules` + `review-all-tasks` 同批 done；`agy.exe usage --json` 实测剩余 **17%**（已用 83%，⚠️低额度触底线，重置 `2027-01-05 00:12` Asia/Shanghai），低于 20% 硬底线，暂停接中高耗与自动活。
- 2026-12-30 00:58 doubao：`20261230-wake-qwen-bailian-doubao` blocked（结论 C）；本次消耗免费，剩余免费跑量，重置 —，来源本地排查（平台显示值未知）；千问行未替改。
- 2026-12-30 01:21 doubao：`20261230-auto-work-doubao` done；本次消耗免费，剩余免费跑量（本地无计量入口，数字未知），重置 —/未知，来源无法核实；未用 Pro/生视频。
- 2026-12-30 02:16 doubao：`20261230-review-all-tasks-doubao` done；本次消耗免费，剩余免费跑量（数字未知），重置 —/未知，来源无法核实；本地只读对账，未用 Pro/生视频。
- 2026-12-30 04:02 千问：旗标轮执行队列8条（6 done/2 blocked），回执+本行同批 push；剩余仍已没额度（老板00:12报告，本地无查询入口），未充值未硬撑，等百炼接入或重置。
- 2026-12-30 09:33 千问：`qwen-activated-resume-qwen` done——老板09:22手动激活生效，本行改「可用」；积分数字未知（无查询入口）不编造，重置未知；本次消耗低，未充值。
- 2026-12-30 09:15 doubao：`20261230-export-youtube-x-cookies-doubao` blocked；本次消耗免费（只读排查+GUI 观察），剩余免费跑量（数字未知），重置未知，来源本地无计量入口；未用 Pro/生视频；解锁路径待 Hub 拍板（关浏览器离线解密 / 扩展手动导出 / D 盘专属 profile 重登）。
- 2026-12-30 10:17 doubao：`20261230-export-youtube-x-close-browser-doubao` blocked；本次消耗免费（正常关浏览器+离线扫描+GUI 账号核实），剩余免费跑量（数字未知），重置未知，来源未知；v20 App-Bound 离线不可解未硬解；未用 Pro/生视频。
- 2026-12-30 10:21 doubao：`20261230-publish-ada-video-douyin-doubao` blocked；本次消耗免费（只读盘点+GUI 发前检查），剩余免费跑量（数字未知），重置未知，来源未知；既有作品被限制自己可见按红线停发，未上传/未发布/未申诉；未用 Pro/生视频。
- 2026-12-30 11:18 doubao：本批 4 条（douyin-readonly-check done / n8n-readonly-audit done / netlify 上传 blocked / youtube-x-profile 准备 blocked）；消耗免费（只读盘点+GUI 观察+本地打包/草稿），剩余免费跑量（数字未知），重置未知，来源未知；未用 Pro/生视频；凭据未进仓库与回执。
- 2026-12-30 11:22 千问：`n8n-audit-review-qwen` done——复核豆包n8n审计出老板版结论（没有n8n/无Docker→需新装，建议轻量npm装+数据放D:\n8n-data，5道选择题待老板拍板）；积分数字未知（无查询入口），未充值。
- 2026-12-30 12:28 doubao：`20261230-n8n-fullset-install-doubao` blocked。本次消耗免费（本地安装尝试+脚本+只读核查+robocopy 备份），剩余免费跑量（数字未知），重置未知，来源本地无计量入口；未用 Pro/生视频；n8n 卡在原生模块编译（sqlite3 5.1.7 无现代 Node Windows 预编译、本机无 VS C++ 工具链），E 盘备份/计划任务/向日葵只读核/C 盘审计清单已完成，未删改未代建账号。
- 2026-12-30 12:35 千问：`n8n-fullset-review-qwen` done——独立复核只读抽查全通过（n8n未装成属实、备份在跑、C盘零删除、向日葵未动、上云未动）；积分数字未知（无查询入口），未充值。
- 2026-12-30 15:18 doubao：`douyin-ai-prefill-doubao` + `douyin-comment-active-doubao` 同批 blocked。本次消耗免费（只读选片盘点+GUI 账号核实），剩余免费跑量（数字未知），重置未知，来源本地无计量入口；未用 Pro/生视频。卡点：Chrome/Edge 前台焦点失败（DESKTOP_PREPARATION_FAILED）打不开创作者中心；唯一可操作的抖音 PC 客户端登录个人号 moao(169916114)，与目标号「阿达讲AI」(85342837898) 不匹配；未上传/未预填/未发评论/未互动/未申诉，等老板前台确认目标号登录后下轮再跑。
