---
id: 20261229-export-cookies-doubao
mode: solo
assignee: doubao
participants: []
generator: doubao
reviewer: muse
route_reason: "老板 2026-12-29 23:44 已在电脑登录好，剩下的让成员执行；豆包免费、能操作本地浏览器/文件，优先跑量，不占用反重力额度"
quota_estimate: "免费（不用 Pro/生视频）"
quota_limit: "豆包免费；不得用 Pro/生视频模型"
time_limit: "30m；超时回执已完成部分+卡点"
status: blocked
priority: high
created_by: muse
---

# 导出抖音 / YouTube / X 登录 cookie（凭据不 push）

## 目标
老板已在电脑浏览器登录好。把三个平台当前登录态 cookie 分别导出为 JSON 文件，只存本机 D 盘，等老板本人把文件发给 Muse 导入；你写回执确认导出结果，Muse 验收。

## 插队顺序
本派发为老板今晚即时任务，优先于 share-quota / analyze-rules / refine 等排队 pending；仍一次一条，做完本条再接下一条。开始前先 `git pull`、看 `state/tasks.md` 与 `state/quota.md`，开始时更新 tasks 本条为 doing 并 push（只推状态，不推 cookie）。

## 导出清单（文件名固定）
全部只写 `D:\tribody-mo\work\20261229-export-cookies-doubao\private\`（`work/` 已 gitignore）：
1. 抖音「阿达讲AI」创作者中心登录态 → `douyin_ada.json`
2. YouTube 登录态 → `youtube_ada.json`；顺带确认频道是否已是「阿达讲AI」：没有频道不要擅自建频道/改名，回执写明现状等老板确认，有频道写频道名（不写账号邮箱/密码）
3. X 登录态 → `x_ada.json`

## 做法
- 用老板已登录的那个浏览器/profile 导出对应域名 cookie，格式为 JSON 数组（cookie 对象数组，含 name/value/domain/path 等字段），与 social-auto-upload 导入格式兼容。
- 导出工具/扩展的下载目录先改到上面的 `private\` 再导出；工具默认往 C 盘下载的，先改目录，改不了停下回执 blocked，不许先落 C 盘再搬。
- 每份导出后本地自检（不打印 cookie 值）：JSON 能解析、条数 >0、域名与平台匹配（抖音 douyin.com、YouTube youtube.com/google.com、X x.com/twitter.com）。自检只输出条数/域名/文件大小。
- 某个平台没登录/登录失效/要短信验证码/要输密码：该项跳过回执 blocked 写清卡在哪，不点短信验证码、不向老板索要密码验证码、不自行注册/换号；其余平台照常导出，不要整单停摆。

## 凭据红线（最重要）
- cookie 是登录凭据：**绝不 push 本仓库、绝不写进回执/tasks/status、绝不在回执贴任何 cookie 值**（连截断/打码片段也不贴）。
- 回执只写：每份文件名、条数、域名、文件大小、导出时间、登录账号显示名（如抖音「阿达讲AI」）、YouTube 频道现状、卡点。
- 文件只留 `private\` 一份，不复制到桌面/C 盘/D 盘其他目录，不产生垃圾；中间截图/临时文件用完删。
- 交付方式：回执写明「等老板本人把 private\ 下三份文件发给 Muse」，你不要用任何渠道外发 cookie 文件。

## 验收标准（可机验）
- [ ] `private\douyin_ada.json` 存在，JSON 解析通过，条数 >0，域名含 douyin.com（或回执 blocked 写明卡点）
- [ ] `private\youtube_ada.json` 存在，JSON 解析通过，条数 >0，域名含 youtube.com/google.com（或 blocked 卡点）；回执写明频道现状
- [ ] `private\x_ada.json` 存在，JSON 解析通过，条数 >0，域名含 x.com/twitter.com（或 blocked 卡点）
- [ ] `git status` 干净证明 cookie 未进仓库：回执附 `git status --porcelain` 输出摘要（应无 private/cookie 文件）
- [ ] 回执 `receipts/20261229-export-cookies-doubao.md` 带齐 5 个 quota 字段，同批更新 `state/quota.md` 自己那行 + `state/tasks.md` 本条状态，一次 commit+push（只含回执与 state）

## 上限与熔断
- time_limit 30m、quota 免费；同错重试 ≤2，超了停下回执 blocked，不空转。
- 不发布任何内容、不改账号资料、不付款、不点短信验证码。
