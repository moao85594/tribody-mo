---
id: 20261229-stop-ai-poll-antigravity
mode: solo
assignee: antigravity
participants: []
generator: antigravity
reviewer: muse
route_reason: "紧急：老板 2026-12-29 23:38 报告反重力额度已掉一半。截图显示反重力用 AI cron（TriBody-Mo Poll Checker / New Dispatch Handler）每 10 分钟醒来检查派发，AI 检查本身耗额度。本派发插队第一，先于一切 antigravity pending 执行"
quota_estimate: "低（最后一次 AI 轮询触发，短回执、单人、不并行子 Agent、不读无关文件）"
quota_limit: "低；超限立即停并回执 blocked"
time_limit: "20m"
status: pending
created_by: muse
priority: urgent
---

# 【紧急·插队第一】停 AI 轮询，改脚本 pull 省额度

## 背景（老板原话要点）
- 老板问「反重力 10 分钟检查一次耗额度吗」「他做的这些动作耗额度吗」，随后报告「现在他的额度已经掉一半了」。
- 结论：`git pull` 本身不耗 AI 额度；**AI 每 10 分钟醒来读派发/判断/汇总才耗额度**。豆包已是脚本 pull（计划任务 TribodyGitPull），反重力必须改成同款脚本方式。

## 目标
反重力从此**不再用 AI 轮询**：停掉所有 AI 定时检查，改 Windows 计划任务跑纯脚本 `git pull`（不唤醒 AI、不读派发、不自动执行），有新派发时等老板/Hub 手动触发再醒来执行，额度只花在真正干活上。

## 执行步骤（一次做完，控制消耗）
1. **立刻停 AI 轮询**：禁用/删除反重力内所有定时 AI 检查，包括但不限于 `TriBody-Mo Poll Checker`、`TriBody-Mo New Dispatch Handler`、cron every 10 minutes 类触发器。停完在回执列出停掉的名称。
2. **建纯脚本 pull**：脚本只放 `D:\tribody-mo\work\20261229-stop-ai-poll-antigravity\pull.ps1`（禁 C 盘），内容只做：切到 `D:\tribody-mo` → `git pull --ff-only` → 把时间+结果追加写同目录 `pull.log` → 退出。脚本不得调用任何 AI/模型、不得读 dispatch 内容做判断、不得自动执行任务、不得 push。
3. **建 Windows 计划任务**：如 `TribodyScriptPull-Antigravity`，每 10 分钟运行上述脚本（电脑不关联网即可）。注意与豆包已有 TribodyGitPull 共用同一仓库：脚本 pull 失败/冲突只记日志退出，不强推、不覆盖，下一轮再试。
4. **验证一次**：手动运行脚本一次，确认 exit 0、日志有记录、全程无 AI 调用；回执写计划任务名、脚本路径、下次运行时间。
5. **暂停其他 antigravity pending**：`20261229-local-fourbody-antigravity`、`20261229-refine-antigravity`、`20261229-analyze-rules-antigravity`、`20261229-quota-realtime-antigravity` 等在 Hub 重新确认额度并重新派发/放行前，**不自动接、不预读**。本派发做完即停，不顺手做下一条。
6. **回执+额度同批 push**：写 `receipts/20261229-stop-ai-poll-antigravity.md`（短回执），frontmatter 必填 quota_actual/quota_remaining/quota_reset/quota_updated_at/quota_source；quota_remaining 以平台显示为准（老板报告约剩一半，平台看不到写「约一半（老板报告）/未知」不编造），标「低额度」。同步更新 `state/quota.md` 自己那行 + 更新记录一行，`state/tasks.md` 本任务改 done 写回执路径。一次 commit+push 后停，不再醒来检查。

## 验收标准（可机验）
- [ ] 回执列明已停用的 AI 定时检查名称（Poll Checker / New Dispatch Handler / cron 等），且声明无 AI 轮询残留
- [ ] 脚本存在：`D:\tribody-mo\work\20261229-stop-ai-poll-antigravity\pull.ps1`，内容只有 git pull+日志，无 AI 调用
- [ ] Windows 计划任务已建（回执写任务名+每 10 分钟+下次运行时间），手动验证 exit 0、pull.log 有记录
- [ ] 回执带齐 5 个 quota 字段并标低额度；state/quota.md 反重力行已更新；state/tasks.md 本任务 done
- [ ] 声明其他 antigravity pending 已暂停、等 Hub 放行，不自动接

## 上限与熔断
- time_limit 20m、quota_limit 低，任一触顶停下回执 blocked（进度/已耗/卡点）。
- 同一错误重试 ≤2 次；不并行子 Agent；不读与本任务无关的文件。

## 禁区
- 不再新建任何 AI 定时轮询/检查；脚本 pull 不得唤醒 AI
- 任何文件禁 C 盘，只写 D:\tribody-mo；不产生垃圾
- 不发布、不付款、不点验证码；凭据不 push、不写回执
- 不顺手执行其他 pending 派发
