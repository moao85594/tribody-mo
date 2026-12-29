---
id: 20261229-export-cookies-doubao
mode: solo
assignee: doubao
generator: doubao
reviewer: muse
status: blocked
quota_actual: "免费（只读会话+本地格式转换，未耗付费额度）"
quota_remaining: "免费跑量；Pro/生视频未使用"
quota_reset: "—（免费，无重置周期）"
quota_updated_at: "2026-12-30 00:17"
quota_source: "未知（本地无平台额度查询入口，按免费状态登记）"
time_actual: "约 10 分钟"
---

# 回执：导出抖音 / YouTube / X 登录 cookie（凭据不 push）

## 结果（拆分结论，不整单停摆）
- **抖音：已导出** ✅
- **YouTube：blocked**（登录态存在但浏览器加密，离线不可解密导出）
- **X：blocked**（未确认登录；部分 cookie 库被运行中浏览器锁定未能核对）

所有产物只存 `D:\tribody-mo\work\20261229-export-cookies-doubao\private\`（`work/` 已 gitignore，不 push）；回执未贴任何 cookie 值/截断片段。

## 验收对照（逐条）
### 1. 抖音 `douyin_ada.json`
- [x] 文件存在，JSON 解析通过，条数 >0，域名含 douyin.com
- 证据：`private\douyin_ada.json`；条数 **77**；域名 `[.bytedance.com, .creator.douyin.com, .douyin.com, creator.douyin.com, summon.bytedance.com, www.douyin.com]`；大小 **22,699 字节**；关键登录态 cookie（sessionid/sessionid_ss/sid_tt/uid_tt/uid_tt_ss）存在；登录账号显示名：「阿达讲AI」（不写邮箱/密码）。
- 来源：前序会话已在 Playwright 持久 profile 内扫码登录并保存 storage_state；本轮将其转为 cookie 对象数组（social-auto-upload 兼容格式），未重新登录。

### 2. YouTube `youtube_ada.json` — blocked
- [ ] 文件存在/解析通过/域名含 youtube.com
- 卡点：Chrome `Profile 1` 中可见 `youtube.com` 登录态 cookie 名（SID/HSID/SSID/APISID/SAPISID/SSID/__Secure-1PAPISID/__Secure-1PSID/__Secure-3PAPISID/__Secure-3PSID），说明该 profile 有 YouTube/Google 会话；但 cookie 值由浏览器 DPAPI/App-Bound 加密，离线解密不可行，也不强行破解。
- 未关闭用户正在运行的 Chrome/Edge，未清任何登录态/cookie；未点短信验证码、未索要密码。
- 频道现状：未在登录态页面内核对，未擅自建频道/改名；需保持浏览器登录态时用导出扩展或 Playwright 复用 profile 再导一次。
- 待办：Hub 安排在 Chrome Profile 1 保持登录的状态下用导出方式重新导出。

### 3. X `x_ada.json` — blocked
- [ ] 文件存在/解析通过/域名含 x.com/twitter.com
- 卡点：可访问的 Chrome Profile 1 与 Playwright 持久 profile 中均**无** x.com/twitter.com cookie；Chrome Default、Edge Default 的 cookie 库被运行中浏览器锁定，未能只读核对（未强解锁定）。未确认已登录，未自行注册/换号。
- 待办：老板在 X 网页版登录后，再跑本单导出。

## 凭据红线核查
- `git status` 摘要：`work/` 下 private 目录已被 `.gitignore` 忽略；仓库内无 cookie/凭据文件，回执不含任何 cookie 值。
- 文件仅留 `private\` 一份，未复制到桌面/C 盘/D 盘其他目录；交付方式：等老板本人把 private 下文件发给 Muse，豆包未用任何渠道外发。

## 未决
- YouTube：待 Chrome Profile 1 保持登录态下用浏览器扩展/Playwright 复用 profile 导出；频道名届时页面内确认。
- X：待网页版登录后导出；如仍有 Default/Edge 锁定库需核对，可先关闭对应浏览器再只读读取。
- 中间临时脚本（`D:\_tmp\check_cookie_*.py`、`convert_douyin_cookie.py`）本轮用完即清，不落仓库。
