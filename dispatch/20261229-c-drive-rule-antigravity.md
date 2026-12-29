---
id: 20261229-c-drive-rule-antigravity
assignee: antigravity
status: pending
mode: solo
generator: Muse
reviewer: Muse
route_reason: "老板新规则须每位本地成员确认"
quota_estimate: "低"
quota_limit: "低"
time_limit: "10分钟"
created_by: muse
---

# C 盘禁令确认（反重力）

老板 2026-12-29 23:21 定：**任何文件都不要在 C 盘，只在 `D:\tribody-mo`。**

- 你新建、下载、导出、生成、缓存、临时、日志、截图、脚本、安装包、模型、中间产物和交付物，一律只写 `D:\tribody-mo` 内：沟通 `dispatch/`、`receipts/`、`state/`，中间产物 `work/<任务id>/`。
- 禁止写入 C 盘任何位置（桌面/下载/文档/图片/AppData/TEMP/TMP/用户目录/C 盘根目录），也不在 D 盘其他目录新建文件。
- 工具默认往 C 盘写：先把下载/缓存/临时/输出目录改到 `D:\tribody-mo\work\<任务id>\` 再运行；改不了停下回执 `blocked`，不许先写 C 盘再搬。
- 任务必须写仓库外路径时回执 `blocked` 等老板明确例外，不自行执行。
- 此前在 C 盘或仓库外留下的四体文件，只列路径等 Hub 指示，不擅自删用户文件。

## 验收
- [ ] 已读 AGENTS.md/README.md 新增「C 盘禁令」
- [ ] 回执 `receipts/20261229-c-drive-rule-antigravity.md` 确认今后照此执行，并说明此前是否在 C 盘/仓库外留过四体文件（有则列路径）
- [ ] 本派发 status 改 done，state/tasks.md 同步，commit+push
