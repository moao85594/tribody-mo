---
id: 20261230-wake-qwen-bailian-doubao
mode: solo
assignee: doubao
generator: doubao
reviewer: muse
status: blocked
quota_actual: "免费（本地只读静态排查，未调任何付费模型/接口）"
quota_remaining: "免费跑量（豆包本地）"
quota_reset: "—（免费，无重置周期）"
quota_updated_at: "2026-12-30 00:58"
quota_source: "本地排查（平台显示值未知，未开窗读余额）"
time_actual: "约 20 分钟内"
---

# 回执：唤醒千问接入百炼免费额度（豆包）

## 结果
**结论 C（入口不确定/需老板提供 Key 后重启验证）。** 千问官方 PC 客户端 v5.4.7.340 已在运行、已登录；**聊天 GUI 外壳无自定义 API Key / 第三方模型服务商入口**（该层等价于结论 B）；内嵌智能体宿主 SDK 代码层支持读 `DASHSCOPE_API_KEY` + `QWEN_AGENT_BASE_URL` 走百炼 OpenAI 兼容端点，但本机无持久化配置项、无 GUI 菜单，接通必须由老板本人创建 Key 并授权配置后重启智能体验证。本轮**未接入、未充值、未碰凭据**。

## 千问唤醒状态
- 进程：`D:\QianwenApp\qianwen.exe`（ProductName Qianwen，版本 5.4.7.340；另存有 5.5.3.357 安装包目录），26 个进程在跑，renderer 命令行带 `account-logged-in=1`，即已登录。
- 智能体定时环：`cron/jobs-state.json` 上次运行 `ok`（2026-12-30 00:50:04），下次 00:54，当前空闲未运行。
- 额度/报错界面原文：**未开窗读取聊天窗口与余额页**（不读对话内容）；台账记录老板 2026-12-30 00:12 报告「千问已经没额度」，本地配置中不含余额数字，故剩余/重置记未知，不编造。

## 接入入口核实（分层记录，实际菜单/配置项名）
### 1. 聊天外壳（qwen-light-apps.asar，消费者聊天 GUI）
- 内置包字符串扫描：未命中「自定义模型 / 第三方模型 / 自定义接入 / OpenAI兼容 / 模型服务商 / 百炼 / 自定义 API」任一菜单文案；`API_KEY` 命中均为内部错误状态串（`invalid_api_key` 等）与请求头过滤名单；`dashscope` 仅出现在内部模型 ID（`qwen-audio-3-realtime-plus:dashscope:...`）；`base_url` 仅录音器 websocket 基址。
- 连接器市场 `qwen-agent\connector-market.json`：条目全是 SaaS 生产力插件（Supabase/Figma/Notion/飞书/企微/同花顺等），授权类型 OAUTH 或 ApiKey，**没有任何「自定义模型服务商 / 自定义 OpenAI 兼容端点」条目**。
- CMS `cms_data\data.json`：「模型」条目均为模型档位描述（旗舰/主力/多模态/文本），无 API 接入菜单；「API」零命中。
- 5.5.3.357 版本包扫描结果与 5.4.7.340 一致。

### 2. 内嵌智能体宿主（cowork-agent-host.asar，四体 qwen 成员运行所依 SDK）
- 代码层读取的环境变量：`DASHSCOPE_API_KEY` / `QWEN_API_KEY`；`QWEN_AGENT_BASE_URL`（缺省 `https://dashscope.aliyuncs.com/compatible-mode/v1`）；另支持 `OPENAI_BASE_URL`/`OPENAI_API_KEY`、`ANTHROPIC_API_KEY`。
- 本机持久化配置 `tghSmaiTze\preferences.json`：仅 `selectedModel` / `modelSelection` / `tier` / `fallbackModels`（当前 `deepseek-v4.1-flash-1017`，fallback `qwen3.8-flash`），**无 apiKey / baseUrl / provider 字段**。
- 用户环境变量 `DASHSCOPE_API_KEY`、`QWEN_AGENT_BASE_URL`、`OPENAI_API_KEY` 均未设置；未发现其他用户级模型配置文件。

## 结论判定
- **聊天 GUI 外壳 = B**：无自定义 API 入口，只能用自带积分/会员，填不进百炼 Token。
- **内嵌智能体宿主 = C**：SDK 理论可走百炼 OpenAI 兼容端点，但属于**环境变量/SDK 配置级**，无设置菜单、本机未持久化；是否接通需老板本人在百炼控制台创建通用 API Key → 老板授权后写环境变量/SDK 配置 → 重启千问智能体 → 极小测试确认扣的是免费额度。本轮不具备验证条件，不硬填、不装插件、不改注册表/配置绕路。

## 验收对照（逐条对应派发「验收标准」）
- [x] 千问已唤醒：回执写客户端形态（官方通义千问 PC 客户端 v5.4.7.340，WebView2/quark 壳，已登录、智能体环空闲）+ 额度状态（老板 00:12 报已没额度；界面余额未开窗读取，记未知）。证据：进程列表、`jobs-state.json`、本回执扫描记录。
- [x] 接入入口结论明确：**C**，附分层实际菜单/配置项名；聊天外壳无入口、内嵌 SDK 为环境变量级未验证；附替代方案等老板拍板；未硬填、未装插件。
- [x] A 时的额度/测试项：本轮未接入（非 A），未核百炼免费额度模型/剩余/到期，未做极小测试，未产生扣减数字；Key 未被豆包看/存/传，未进仓库回执。
- [x] 未充值、未开自动续费/超额付费；未索要密码、未点短信验证码；未强杀进程、未删用户文件。
- [x] 未触发千问跑队列：派发第 6 步「接入后触发 `20261229-quota-crosscheck-qwen`」未执行；该回执台账已记 done（`receipts/20261229-quota-crosscheck-qwen.md`），未重复触发，未一口气跑完整队列。
- [x] 回执带 5 个 quota 字段；`state/quota.md` 豆包行与 `state/tasks.md` 本任务同批更新。

## 替代方案（等老板拍板，豆包不自行安装/配置）
1. **走内嵌智能体 SDK 环境变量接百炼**：老板在百炼控制台创建**通用 API Key**（免费额度只认通用 Key；Token Plan 专属 Key 不走免费额度），老板授权后在宿主配置 `DASHSCOPE_API_KEY` + `QWEN_AGENT_BASE_URL=https://dashscope.aliyuncs.com/compatible-mode/v1` + 模型名（选 flash/plus 便宜档，不选 max 旗舰烧额度），重启千问智能体后极小测一条「OK」，核对扣减来自免费额度。Key 只老板本人粘贴，不进仓库/回执/聊天。
2. **换第三方 OpenAI 兼容客户端**：Chatbox / Cline / Qwen Code 等（选型等老板确认，不自行安装），填百炼 Key + Base URL `https://dashscope.aliyuncs.com/compatible-mode/v1` + 模型名。
3. **千问会员/积分充值**：官方价格数字本轮未查到，记未知；是否充值等老板确认。
4. **等千问额度重置**：重置时间未知；期间活转豆包免费跑量。

## 未决
- 是否授权走方案 1（内嵌 SDK 环境变量接百炼）；如走，需老板本人创建通用 API Key 并授权写配置、重启智能体。
- 百炼免费额度可用模型/剩余 Token/到期日：需老板登录控制台查看，本轮未核。
- 千问积分重置时间：未知，待千问额度恢复后自报。

## 证据
- 安装/包路径：`D:\QianwenApp\qianwen.exe`、`D:\QianwenApp\5.4.7.340\Resources\quantum_apps\`、`D:\QianwenApp\5.5.3.357\Resources\quantum_apps\`
- 用户数据：`C:\Users\Acer\AppData\Local\Qianwen\User Data\qwen-agent\tghSmaiTze\preferences.json`、`state\cron\jobs-state.json`（只读排查，未改）
- 官方资料：百炼 Key/Base URL 面向第三方工具自定义模型设置（OpenAI 兼容 `compatible-mode/v1`），消费者版千问客户端不在其列。

## 额度实时更新
- [x] 已更新 `state/quota.md` 豆包行（2026-12-30 00:58，备注含本任务 id + 免费消耗）+ 更新记录追加一行；千问行由千问本人更新，豆包未替改。
- 本次消耗：免费；剩余：免费跑量；重置：—；来源：本地排查，平台显示值未知。
