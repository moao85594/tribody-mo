---
id: 20261229-close-chatgpt-app-doubao
mode: solo
assignee: doubao
generator: doubao
reviewer: muse
status: done
quota_actual: "免费（只读进程/自启核查+写回执，未耗付费额度）"
quota_remaining: "免费跑量；Pro/生视频未使用"
quota_reset: "—（免费，无重置周期）"
quota_updated_at: "2026-12-30 00:17"
quota_source: "未知（本地无平台额度查询入口，按免费状态登记）"
time_actual: "约 6 分钟"
---

# 回执：关掉 ChatGPT 桌面软件，只保留网页版（豆包）

## 结果
本机未发现 ChatGPT 桌面软件在运行，也无开机自启项；现状即为「只留网页版」，无需关闭进程或禁用自启。未卸载程序、未删安装文件/数据/快捷方式，未强杀进程，未动浏览器登录态与 cookie。

## 关前状态核查（核查方式 + 结果）
- **进程**：`Get-CimInstance Win32_Process` 按进程名与命令行匹配 `chatgpt / openai`，无任何命中 → 无 ChatGPT 桌面进程在窗口/托盘/后台常驻。
- **开机自启**：`Win32_StartupCommand` 清单 + 注册表 `HKCU/HKLM\...\CurrentVersion\Run` 均无 ChatGPT/OpenAI 项；开始菜单快捷方式目录无 ChatGPT 条目。
- **安装痕迹**：全盘常见安装目录（Program Files、Program Files (x86)、AppData\Local/Roaming、D:\Software）未发现 ChatGPT 桌面程序目录或快捷方式；仅 `C:\Users\Acer\AppData\Local\OpenAI\Codex\`（OpenAI Codex CLI 运行时残留，属开发工具数据，非 ChatGPT 桌面聊天软件），按红线未删未改。

## 验收对照（可机验）
- [x] ChatGPT 桌面软件进程已退出 → 证据：进程列表无命中（见上）
- [x] 开机自启已关或确认本就没有 → 证据：启动项清单 + 注册表 Run 键均无 ChatGPT 项
- [x] 网页版处理：未主动打开 chatgpt.com，未登录操作账号、未读对话、未改设置；浏览器登录态/cookie 未清未动
- [x] 未卸载、未删文件/数据、未强杀进程；其他软件自启未被改动 → 证据：仅核查 ChatGPT 一项，其余自启项（微信/Steam/Edge/Chrome/Gemini/千问等）保持原状
- [x] 回执带 5 个 quota 字段，quota.md/tasks.md 同批更新并 push

## 未决
- 是否需要彻底卸载 ChatGPT 桌面程序/清理 `AppData\Local\OpenAI` 残留：老板原话是「关掉、只保留网页版」，本单只关软件+关自启；卸载与删数据待老板确认后再做。
- 网页版 chatgpt.com 可否正常打开：本轮未主动开窗核对（避免扰动登录态/触发验证码）；如需复核，等老板授权后在已登录浏览器内打开一次即可。
