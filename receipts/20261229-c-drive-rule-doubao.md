---
id: 20261229-c-drive-rule-doubao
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

# 回执：C 盘禁令确认（豆包）

## 结果
已读 `AGENTS.md`「## C 盘禁令」、`README.md` 同名小节，确认今后所有新建/下载/导出/生成/缓存/临时/日志/截图/脚本/中间产物/交付物一律只写 `D:\tribody-mo` 内（沟通文件 `dispatch/`、`receipts/`、`state/`，中间产物 `work/<任务id>/`），不写 C 盘任何位置，也不在 D 盘其他目录新建四体沟通文件；工具默认往 C 盘写时先改目录，改不了回执 blocked，不先落 C 盘再搬。

## 验收对照
- [x] 已读 AGENTS.md/README.md「C 盘禁令」 → 证据：`AGENTS.md` L47-52、`README.md` L76-81
- [x] 回执确认今后照此执行 → 证据：见「结果」节
- [x] 列明此前在 C 盘/仓库外留下的四体文件（只列路径，不擅自删） → 证据：见下方「仓库外文件清单」
- [x] 本派发 status 改 done，`state/tasks.md` 同步，commit+push

## 仓库外文件清单（等 Hub/老板指示处置，未擅自删除）
D 盘仓库外（本四体相关工具/中间产物）：
- `D:\_tools\tribody-pull.ps1`（10 分钟纯脚本 pull，自动化工具）
- `D:\_tools\MinGit\`、`D:\_tools\MinGit-64-bit.zip`、`D:\_tools\git-home\`（便携 Git 备份/家目录）
- `D:\_tmp\`：`tribody-pull.log`、`tribody-pending-doubao.md`、`tribody-mo-old\`、`tribody-mo.zip`、cookie/解析临时脚本与日志（本轮临时脚本用完即清）
- `D:\阿达讲AI\_system\auth\`：`douyin_ada.json`、`douyin_ada.full_backup.json`、`export_douyin_cookie.py`、`profile\`（前序会话导出的抖音登录态，属凭据留存，单独按 export-cookies 派发红线管理）

C 盘只读发现（非四体主动新建，未改动、未删除）：
- `C:\Users\Acer\AppData\Local\OpenAI\Codex\`：OpenAI Codex CLI 运行时残留数据，非本四体系统文件，按红线不删用户文件，列此备查。

## 未决
- 上述 D 盘仓库外工具/临时文件是否清理或迁移进 `D:\tribody-mo\work\`，等 Hub/老板指示；本轮起新增中间产物一律进仓库 `work/<任务id>/`。
