---
id: 20261230-export-youtube-x-close-browser-doubao
mode: solo
assignee: doubao
participants: []
generator: doubao
reviewer: muse
route_reason: "本地浏览器/文件操作是豆包特长且免费跑量；反重力剩17%低于20%底线、千问刚手动激活先自报额度恢复队列，均不派。老板2026-12-30 09:33明确授权短暂关浏览器导出，解锁上一条blocked。"
quota_estimate: "免费（豆包免费档，不用Pro/生视频）"
quota_limit: "豆包免费不限；不用Pro模型/生视频，触计量底线停接回执blocked不充值"
time_limit: "45m"
status: blocked
created_by: muse
---

# 老板授权短暂关浏览器：离线导出 YouTube / X cookie

## 老板原意（完整传达，不缩水）
老板 2026-12-30 09:33 明确选择并授权：「授权豆包短暂关浏览器导出」。背景：上一条 `20261230-export-youtube-x-cookies-doubao` 已 blocked 并回执推送（commit 48b24c6）——YouTube 页面侧判断已登录，但 Chrome Default / Edge Default 的 Cookies 库被运行中浏览器独占锁定（普通复制拒访、esentutl -1032、SQLite 只读直开失败），无 CDP 远程调试端口、未装 cookie 导出扩展、Python 无 Playwright，cookie 导不出；X 停在订阅弹窗页、登录态未核实，同样无法导出；频道「阿达讲AI」是否存在、X 账号名未能核实，未建频道未改名；抖音昨晚那份 douyin_ada.json 未触碰未覆盖。豆包回执给了三条解锁路径，老板选了第 1 条：授权短暂关闭 Chrome/Edge 后离线导出。目的不变：导出 youtube_ada.json / x_ada.json 只存 D 盘 private，老板再把文件发给 Muse 导入接入运营。

## 执行要求
1. **关浏览器授权范围**：允许正常关闭 Chrome 和 Edge（正常退出/关闭窗口），关闭后离线复制 cookie 库并用 DPAPI 解密导出。**不强杀进程丢数据**（正常关闭走不通才回执 blocked 说明，不 taskkill 硬杀正在编辑的页面）；**不清登录态、不清缓存历史、不改浏览器设置**；导出完成后**重开浏览器恢复页面**（恢复会话/原标签页），回执说明恢复结果。
2. 导出 `youtube_ada.json`、`x_ada.json` 只存 `D:\tribody-mo\work\20261230-export-youtube-x-close-browser-doubao\private\`。凭据红线：**绝不 push、不写回执内容、不贴任何 cookie 值/片段**，回执只报文件名/条数/域名/大小/账号名 + `git status` 实证未进仓库；JSON 条数>0、域名匹配校验，不打印值。抖音文件不触碰不覆盖不重复导。
3. **X 登录先核账号**：导出/重开后核实 X 是否已登录及账号名；未登录/停订阅弹窗无法确认则该项 blocked 说明，YouTube 照常，不点验证码不索密码不注册。
4. **频道「阿达讲AI」只核实不建不改名**：核实 YouTube 频道是否存在并回执写明；没频道不擅自创建、不改名，等老板拍板。
5. **队列顺序**：与 `20261230-publish-ada-video-douyin-doubao` 同为豆包队列，**一次一条不并行抢浏览器**，顺序按旗标/队列排（先到先做，本条不插队打断正在执行的发布）；关浏览器前确认没有正在进行的发布/上传被打断。
6. 禁 C 盘一文件夹：中间文件只放本任务 work 目录，临时复制的 cookie 库副本导出后删除不留凭据副本；回执 5 个 quota 字段同批更新 `state/quota.md` 豆包行与 `state/tasks.md`，冲突 pull 合并不强推。
7. 阻塞口径：正常关不掉浏览器/DPAPI 解密失败/未登录/验证码 → 该项 blocked 写清原因与已完成部分，其余照常，不强杀不清数据不索密码。
8. **复制好文件发给老板（老板 2026-12-30 补充原话：「让豆包复制好文件发给我」）**：导出完成后把 `youtube_ada.json`、`x_ada.json` 复制好放在 private 目录，在回执里给出老板可直接打开文件夹发送的**完整路径和文件名**（`D:\tribody-mo\work\20261230-export-youtube-x-close-browser-doubao\private\youtube_ada.json` 与 `...\private\x_ada.json`，哪份成功写哪份），并明确提醒老板把这两个文件发给 Muse 导入；凭据仍绝不 push、不写回执值，只给路径。
