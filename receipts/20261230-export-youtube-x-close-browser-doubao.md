---
id: 20261230-export-youtube-x-close-browser-doubao
mode: solo
assignee: doubao
generator: doubao
reviewer: muse
status: blocked
quota_actual: "免费"
quota_remaining: "免费跑量；本地无计量入口，剩余数字未知"
quota_reset: "未知"
quota_updated_at: "2026-12-30 10:17"
quota_source: "未知（本地无额度查询入口）"
time_actual: "约 25 分钟（time_limit 45m）"
---

# 回执：老板授权短暂关浏览器离线导出 YouTube / X cookie

## 结果
浏览器按授权正常关闭、离线复制 cookie 库后，**目标域 cookie 全部为 Chrome/Edge App-Bound 加密（v20），离线 DPAPI 不可解密**，`youtube_ada.json` / `x_ada.json` 未能生成（条数 0）；账号侧核实完成：YouTube 已登录、频道「阿达讲AI · Ada AI」存在，X 已登录。本条 blocked，未硬解、未动登录态/缓存/设置。

## 验收对照（逐条对应派发）
- [x] 正常关闭 Chrome/Edge、不强杀丢数据 → 证据：先 `CloseMainWindow` 关窗口，残留后台进程经浏览器内部退出（Chrome `chrome://quit`、Edge 菜单「关闭 Microsoft Edge」）后全部退出；未用 `taskkill`/强杀；未清登录态、缓存、历史，未改浏览器设置。
- [x] 离线复制 cookie 库 → 证据：退出后库文件解锁，复制到本任务 work 临时目录离线扫描；扫描量 Chrome Default 423、Chrome Profile 1 65、Edge Default 961。
- [ ] DPAPI 解密导出 `youtube_ada.json` / `x_ada.json` → **未达成（卡点）**：目标域 cookie 前缀全部 `v20`（App-Bound），无 `v10` 目标 cookie；旧 DPAPI `encrypted_key` 仅能解 v10，v20 主钥离线不可解。
- [x] X 先核账号 → 证据：X 已登录，账号 **@mo0362358878561**（x.com/home 时间线正常加载）。
- [x] YouTube 频道「阿达讲AI」只核实不建不改名 → 证据：YouTube 已登录 Google 账号「岙」；频道 **「阿达讲AI · Ada AI」@adaexplainsai** 存在，链接 https://www.youtube.com/@adaexplainsai ；未创建频道、未改名。
- [x] 凭据不 push / 不写回执值 → 证据：`git status` 干净，`work/` 已在 `.gitignore`；回执未贴任何 cookie 值/片段；临时库副本与空 JSON 已删除。
- [x] 导出后重开浏览器恢复页面 → 证据：Chrome、Edge 均已重开；启动为新标签页，原 11 个标签页未自动恢复（未改启动设置），已手动重开 YouTube、X、抖音创作者中心；其余原标签页待老板手动恢复。

## 证据（可机验路径 / 输出摘要，不含凭据）
- 目标域 cookie 前缀统计（仅计数与域名，不含值）：Chrome Default 中 `.google.com` 24、`.youtube.com` 28、`accounts.google.com` 7、`.x.com` 10、`.twitter.com` 6 等，前缀全部 `v20`；Profile 1 / Edge Default 目标域同为 `v20`。
- Local State `os_crypt` 同时存在 `app_bound_encrypted_key`（`APPB` 前缀）与旧 `encrypted_key`（`DPAPI` 前缀）。
- 目标 private 目录：`D:\tribody-mo\work\20261230-export-youtube-x-close-browser-doubao\private\`（当前为空，未生成 JSON；成功文件路径格式应为 `...\private\youtube_ada.json`、`...\private\x_ada.json`，本轮无）。
- 备查（本条未触碰、未覆盖）：抖音既有 cookie `D:\tribody-mo\work\20261229-export-cookies-doubao\private\douyin_ada.json`；创作者中心账号「阿达讲AI」抖音号 85342837898。

## 未决（卡点与解锁路径，交 Muse / Hub 拍板）
- **卡点**：Chrome 159 / Edge 的 cookie 为 v20 App-Bound Encryption。v20 主钥先经 SYSTEM DPAPI 保护，由浏览器 Elevation Service COM 按进程隔离身份校验解密；同用户非浏览器进程调用被拒。其余离线路径（调试器附加读内存、注入浏览器进程、SYSTEM 解密）均超出本次授权红线，**未尝试、未硬解**。
- **解锁路径（按优先）**：
  1. 在 Chrome/Edge 安装 cookie 导出类扩展，由老板在已登录页面手动导出到 private 目录；
  2. 新建 D 盘专属 profile 重新登录，若生成 v10 cookie 再由豆包离线解密；
  3. 老板本人在浏览器内确认会话后再定。
- 待办：解锁后重跑本条，`youtube_ada.json` / `x_ada.json` 导出成功后请老板把两个文件发给 Muse 导入；凭据仍不进仓库、不写回执。

## 额度实时更新（必填，与回执同批 push）
- [x] 已更新 `state/quota.md` 豆包行 + 更新记录追加一行。
- 本次消耗：免费；剩余：免费跑量（数字未知）；重置：未知；来源：本地无计量入口，未知不编造。未用 Pro 模型 / 生视频。
