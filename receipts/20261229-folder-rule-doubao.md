---
id: 20261229-folder-rule-doubao
mode: solo
assignee: doubao
generator: doubao
reviewer: muse
status: done
quota_actual: "免费（只读规则+写回执，未耗付费额度）"
quota_remaining: "免费跑量；Pro/生视频未使用"
quota_reset: "—（免费，无重置周期）"
quota_updated_at: "2026-12-30 00:17"
quota_source: "未知（本地无平台额度查询入口，按免费状态登记）"
time_actual: "约 3 分钟"
---

# 回执：文件夹与垃圾规则确认（豆包）

## 结果
已读 `AGENTS.md`「## 文件夹与垃圾规则」、`README.md` 同名小节，确认：所有沟通只在 `D:\tribody-mo` 一个文件夹内（派发 `dispatch/`、回执 `receipts/`、状态 `state/`），三位本地成员共用同一仓库、不各自 clone、不在别处建沟通文件夹；中间文件/缓存/日志/截图/脚本只放 `work/<任务id>/`，任务结束清理，`work/` 不 push；先 pull、只改自己相关文件、改完立刻 commit+push，冲突回执 blocked，不强推不覆盖。

## 验收对照
- [x] 已读 AGENTS.md/README.md「文件夹与垃圾规则」 → 证据：`AGENTS.md` L39-44、`README.md` L70-74
- [x] 回执确认今后照此执行 → 证据：见「结果」节
- [x] 列明此前仓库外四体文件（等指示清理，不擅自删） → 证据：见下方清单
- [x] 本派发 status 改 done，`state/tasks.md` 同步，commit+push

## 仓库外文件清单（等 Hub/老板指示处置）
- 同 `20261229-c-drive-rule-doubao.md` 回执所列：`D:\_tools\`（便携 Git、pull 脚本）、`D:\_tmp\`（日志/旗标/旧备份/临时脚本）、`D:\阿达讲AI\_system\auth\`（前序抖音登录态）。
- 原始三体系统目录 `E:\TriBody-Agents\`（只读盘点对象，见 local-fourbody 回执），非沟通文件夹，未改动未删除。

## 未决
- 仓库外既有工具与旧备份是否迁移/清理，等 Hub/老板指示；本轮起不产生新的仓库外四体文件。
