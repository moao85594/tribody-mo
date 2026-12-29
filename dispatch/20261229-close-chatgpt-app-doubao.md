---
id: 20261229-close-chatgpt-app-doubao
mode: solo
assignee: doubao
participants: []
generator: doubao
reviewer: muse
route_reason: "老板 2026-12-29 23:50 定：把 ChatGPT 软件关掉、只保留网页版，交给成员执行。本地应用操作是豆包特长且免费跑量；反重力额度约剩一半只接硬活，不派他；千问排队长文。豆包执行。"
quota_estimate: "免费（豆包免费，不用 Pro/生视频）"
quota_limit: "豆包免费；不用 Pro/生视频"
time_limit: "15m"
priority: high
status: pending
created_by: muse
---

# 关掉 ChatGPT 桌面软件，只保留网页版（豆包）

## 目标
老板原话（2026-12-29 23:50）：「把ChatGPT的软件关掉」「只保留网页版」「你交给他们去做呀」。把电脑上的 ChatGPT 桌面软件关掉并停掉开机自启/后台常驻，以后只用网页版；网页版保持可用。

## 做什么
1. 先 `git pull`，看 `state/quota.md`、`state/tasks.md` 防重复；本任务是小活，今晚优先于 share-quota/analyze/refine 等排队任务，可与 export-cookies 前后任一顺序，一次一条做完回执。
2. 确认电脑上 ChatGPT 桌面软件的现状：是否在运行（窗口/托盘/后台进程）、是否有开机自启。回执写明查到的状态（进程名即可，不写账号信息）。
3. 正常关闭桌面软件：关窗口并退出托盘/后台常驻，让它真正退出，不只是最小化。有未保存内容/弹窗拦截时停下回执 `blocked` 写卡点，不强杀进程、不丢老板数据。
4. 关掉它的开机自启/登录时自动启动（如有），避免下次开机又自己打开；只改 ChatGPT 这一项的自启，不动其他软件的自启设置。
5. 验证：任务管理器/进程列表里已无 ChatGPT 桌面软件进程；自启列表里 ChatGPT 已禁用或本就没有。证据写核查方式与结果（进程名/自启项名），截图如需只放 `D:\tribody-mo\work\20261229-close-chatgpt-app-doubao\`，不 push 截图、不在 C 盘产生文件。
6. 网页版保留：确认浏览器能打开 ChatGPT 网页版（chatgpt.com）即可，不登录操作账号、不读对话内容、不改账号设置；打不开或要验证码/登录拦截，只在回执写明，不点验证码、不索要密码。老板已登录的浏览器登录态不要动、不要清 cookie。
7. **不卸载、不删除**：老板说的是「关掉、只保留网页版」，本派发只关软件+关自启，不卸载程序、不删安装文件/数据/快捷方式。如你判断老板可能想要彻底卸载，在回执「未决」里写一句等老板确认，不自行卸载。

## 回执要求
- 写 `receipts/20261229-close-chatgpt-app-doubao.md`：关前状态、做了什么（关进程/关自启）、验证结果（进程已无/自启已关）、网页版是否可打开、未决（如是否卸载待确认）。
- 回执 frontmatter 带齐 5 个 quota 字段（quota_actual/quota_remaining/quota_reset/quota_updated_at/quota_source，免费写免费，未知写未知不编造）；同批更新 `state/quota.md` 自己那行+更新记录、`state/tasks.md` 本任务状态；派发 status 改 done/blocked；一次 commit+push。
- 短回执，省额度；不为本任务单独多跑一轮 AI。

## 验收标准（可机验）
- [ ] ChatGPT 桌面软件进程已退出：回执写核查方式+结果（进程列表无 ChatGPT 桌面进程）
- [ ] 开机自启已关或确认本就没有：回执写自启项状态
- [ ] 网页版可打开（chatgpt.com）或卡点写明；未动登录态/cookie
- [ ] 未卸载、未删文件/数据、未强杀进程；其他软件自启未被改动
- [ ] 回执带 5 个 quota 字段，quota.md/tasks.md 同批更新并 push

## 上限与熔断
- time_limit 15m、quota_limit 豆包免费，任一触顶停下回执 blocked 写进度/卡点；同错重试 ≤2。

## 禁区
- 不卸载/不删用户文件；不强杀进程丢数据；不点短信验证码、不索要密码；不动浏览器登录态和 cookie
- 凭据不 push 本仓库、不写回执；不发布、不付款
- 沟通只在 `D:\tribody-mo` 一个文件夹；任何文件禁 C 盘，中间文件只放 `D:\tribody-mo\work\20261229-close-chatgpt-app-doubao\`，任务结束清理垃圾
- 禁 AI 轮询，只脚本 pull；本派发靠老板/Hub 手动触发执行
