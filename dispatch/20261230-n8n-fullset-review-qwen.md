---
id: 20261230-n8n-fullset-review-qwen
mode: pipeline
assignee: qwen
participants: [doubao:执行第1段(20261230-n8n-fullset-install-doubao), qwen:独立复核第2段, muse:验收汇总]
generator: qwen
reviewer: muse
route_reason: "千问是本方案推荐者且长资料复核强，作独立复核(生成者豆包≠复核者千问)；反重力17%应急专用不派"
quota_estimate: "低（读回执+只读抽查，不跑批量操作）"
quota_limit: "低；超限停并回执blocked，不硬撑"
time_limit: "45m（前置done后起算）；同一错误重试≤2次"
status: pending
created_by: muse
---

# 老板拍板「按千问推荐全套办」第2段：独立复核豆包执行结果（千问）

## 背景与老板原意
- 老板2026-12-30 11:58在工作台选「按千问推荐全套办」：1)npm轻量装n8n数据放 `D:\n8n-data` 不走Docker；2)向日葵自启保留+确认授权范围；3)C盘大缓存另派清理审计排期；4)素材E盘定时增量+重要目录上云。直接实行、老板不中转、一份合并汇报。
- 第1段豆包执行派发：`dispatch/20261230-n8n-fullset-install-doubao.md`。**前置条件：豆包回执 `receipts/20261230-n8n-fullset-install-doubao.md` 已push且status=done（或blocked）后你才开工**；前置未到就等旗标，不烧额度轮询、不提前动手改任何东西。
- 你是复核者不是执行者：只读核查+出结论，不重装、不补删、不改配置；发现问题写清差距交Muse打回豆包，不自己顺手修（防生成审核同人）。

## 复核清单（逐项给通过/不通过+证据，不写笼统「没问题」）
1. n8n：版本号与回执一致；本体在D盘、数据在 `D:\n8n-data`（库文件存在只记名与大小，不读内容）；`C:\Users\Acer\.n8n` 未新建；start-n8n.cmd内容含N8N_USER_FOLDER/N8N_HOST=127.0.0.1/N8N_PORT=5678；无Docker新装、无公网隧道/0.0.0.0监听残留、验证后进程已停（或回执说明的常驻状态与实测一致）；未代建owner账号的说法可信。
2. 向日葵：自启保留未被改动，与审计一致；回执无设备码/账号全称/密码泄露；待老板确认授权范围已单列。
3. C盘审计清单：逐项A/B/C分类合理性抽查（尤其Tencent/kingsoft等含用户数据的不得标A可安全清）、预计回收量自洽、排期建议可执行；确认本单C盘零删除（与审计数字对照无异常骤降）。
4. E盘备份：抽查至少2个源目录与 `E:\WorkBackup\` 对应目录文件数/字节对照、最新文件时间；计划任务存在且触发/下次运行时间与回执一致；脚本确为只增不删（无/MIR）；失败项已列明。
5. 上云准备：候选清单完整性（成片/代码/脚本类重要目录无遗漏）、已有云盘客户端只读结论、无登录无上传无付费证据；待老板拍板项写清。
6. 台账：豆包回执quota 5字段齐全、quota.md/tasks.md同批更新；凭据零进仓库。

## 输出
- 回执 `receipts/20261230-n8n-fullset-review-qwen.md`：逐项复核结论表+分歧/遗漏清单（无则明说无实质分歧）+老板版一句话现状（装好了没、备份跑没跑、还差老板哪几下确认）。
- 同批更新 `state/quota.md` 千问行+ `state/tasks.md`，一次commit+push；quota 5字段齐全，积分数字未知就写未知不编造。

## 红线
- 只读复核：不安装/清理/迁移/启停服务/改配置；不读密钥、cookie、token、密码、环境变量值、n8n库内容、向日葵设备码。
- 付款/发布/验证码/UAC停下等老板；抖音停发不碰、cookie不外露；YouTube/X不导出cookie。
- 额度低耗：不AI轮询等前置，旗标到了再动。
