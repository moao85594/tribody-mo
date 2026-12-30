---
id: 20261230-n8n-fullset-install-doubao
mode: pipeline
assignee: doubao
generator: doubao
reviewer: muse
status: blocked
quota_actual: "免费（本地安装尝试+脚本+只读核查+robocopy 备份，未用 Pro/生视频）"
quota_remaining: "免费跑量；本地无计量入口，剩余数字未知"
quota_reset: "未知"
quota_updated_at: "2026-12-30 12:28"
quota_source: "未知（本地无额度计量入口，不编造）"
time_actual: "约 18 分钟（12:10–12:28），未超 time_limit 120m"
---

# 回执：老板拍板「按千问推荐全套办」第1段（n8n 安装 / E盘备份 / 向日葵只读核 / C盘清理审计）

## 结果
- **1) n8n 轻量安装：blocked（未装成，未启动验证）**。engines 语义兼容（n8n 2.49.9/2.50.x 声明 `node >=24.0.0`，系统 Node v26.15.0 满足），但本机无 C++ 编译工具链，且 sqlite3 5.1.7 未发布现代 Node 的 Windows 预编译二进制，源码编译失败，n8n 主包未落地。未降级/重装系统 Node，未装 Docker，未开公网暴露，未代建账号。
- **2) 向日葵：只读核完成，保留自启未改动**（结论见下，待老板本人确认授权范围）。
- **3) C 盘清理审计：清单完成，本单零删除零迁移**（底稿 `work/20261230-n8n-fullset-install-doubao/c-drive-audit.md`）。
- **4) E 盘增量备份：首次全量已跑完，计划任务已建**；上云仅出候选清单，未登录未上传未付费（底稿 `work/20261230-n8n-fullset-install-doubao/cloud-candidates.md`）。

## 验收对照（逐条对应派发验收标准）

### 1) n8n 安装
- [x] 版本号/兼容核对：npm registry 实测 n8n latest `2.50.21`、stable `2.49.9`、beta `2.50.5`，engines 均为 `{"node":">=24.0.0"}`；系统 `C:\Program Files\nodejs\node.exe` v26.15.0、npm 11.21.3，语义满足 engines。
- [ ] n8n 版本号命令输出 / 启动健康检查 / 127.0.0.1:5678 监听证据：**未取得**——安装中止，n8n 主包未落地（`D:\n8n-app\node_modules\n8n\package.json` = False），未启动、无 5678 监听。
- [x] 安装目录指向 D 盘：`D:\n8n-app`（node_modules + `.npm-cache`），npm 缓存经 `npm_config_cache=D:\n8n-app\.npm-cache` 指到 D；`C:\Users\Acer\AppData\Roaming\npm` 不存在（未写 C 盘全局目录）。
- [x] 数据目录预留 `D:\n8n-data`（当前空，0 文件）；`C:\Users\Acer\.n8n` 未被创建（False）。
- [ ] `D:\n8n-data\start-n8n.cmd`：**未创建**——n8n 本体未装成，留待解锁后再落一键启动脚本（含 `N8N_USER_FOLDER=D:\n8n-data`、`N8N_HOST=127.0.0.1`、`N8N_PORT=5678`、`N8N_DIAGNOSTICS_ENABLED=false`）。
- [x] 验证后进程已停：无 n8n 进程在跑（未启动过）。
- [x] 未代建 owner 账号、未设/记录任何密码；未读任何密钥值。
- 安装失败证据：
  - 失败原生模块：`sqlite3@5.1.7`（code 1）、`cpu-features@0.0.10`（code 1）、`@confluentinc/kafka-javascript@1.9.1`（code 1）。
  - sqlite3：`prebuild-install` 找 `sqlite3-v5.1.7-napi-v147-win32-x64.tar.gz` → GitHub release 404；该版本 Windows 预编译仅 `napi-v3`/`napi-v6` 两个旧包；回退 `node-gyp rebuild`。
  - node-gyp 报错：`Could not find any Visual Studio installation to use` / `You need to install the latest version of Visual Studio including the "Desktop development with C++" workload`；本机 vswhere、MSBuild、node 头文件均不存在。
  - 日志：`work/20261230-n8n-fullset-install-doubao/npm-install.log`；npm debug 日志 `D:\n8n-app\.npm-cache\_logs\2026-12-30T04_10_17_108Z-debug-0.log`。
  - 残留：`D:\n8n-app` 部分安装约 1.07GB（7293 文件），未删；解锁后清掉重装即可。

### 2) 向日葵（AweSun）只读核
- [x] 自启保留未改动：HKLM `Run` 项 `AweSun = "C:\Program Files\Oray\AweSun\AweSun.exe" --cmd=autorun`；服务 `AweSunService` Running / Automatic；`SunloginService` Stopped / Manual。
- [x] 进程现状：AweSun ×3、awesun_guard ×1，路径 `C:\Program Files\Oray\AweSun\flutter\AweSun.exe`，与审计一致。
- [x] 未读取/记录/截图设备码、验证码、账号全称、密码。
- [ ] **待老板本人确认**：哪些设备/账号被授权远程控制本机（Agent 不代核授权范围）。

### 3) C 盘清理审计（零删除零迁移）
- [x] A/B/C 分类齐全：A 可安全清 6 项（Temp/NVIDIA/Google/bilibili/clude cache/codex-runtimes，约 8–9GB）；B 需老板确认 7 项（Tencent/Microsoft/kingsoft/Doubao/Qianwen/douyin/OpenAI 残留）；C 不动（系统/本体/驱动/注册表）。逐项预计回收量+清理方式+风险一句话见底稿。
- [x] 本单未删除、未迁移 C 盘任何文件。
- 底稿：`work/20261230-n8n-fullset-install-doubao/c-drive-audit.md`；数字沿用 11:13 审计实测。

### 4) E 盘备份 + 上云准备
- [x] 脚本：`D:\tribody-mo\scripts\backup-work-materials.ps1`（robocopy `/E /XO /R:1 /W:1`，**未用 /MIR /PURGE**，只增不删；排除 node_modules/.git/work/__pycache__/cache/_tmp/_cache/*.log/*.tmp/SteamLibrary）。
- [x] 首次全量跑完（两轮增量：12:21、12:23），目标 `E:\WorkBackup\`：

| 源目录 | 源文件/MB | 备份文件/MB | robocopy 结果 |
|---|---|---|---|
| D:\阿达讲AI | 37315 / 2905.02 | 37295 / 2904.77 | exit=1（有拷贝；FAILED=0，差额为规则排除的 .log/.tmp） |
| D:\deal_pipeline | 1998 / 1112.21 | 1983 / 1110.70 | exit=1；FAILED=0，差额为排除日志 |
| D:\damai_android_bot | 1497 / 176.93 | 1497 / 176.93 | exit=0；一致 |
| D:\AI_Video_Studio | 1259 / 62.26 | 1259 / 62.26 | exit=0；一致 |
| D:\tribody-mo | 114 / 0.59 | 114 / 0.59 | exit=1；dispatch/receipts/state 在内，.git/work 已排除 |
| D:\n8n-data | 0 / 0 | 0 / 0 | exit=0（空目录预留） |

- 备份侧合计 43848 文件 / 4272.42MB；日志 `E:\WorkBackup\logs\backup-20261230-122106.log`、`backup-20261230-122354.log`。
- [x] 失败项：无 FAILED（robocopy 汇总 FAILED 列全 0）；一处 `_system\_tmp\nsm6CE9.tmp` 临时目录 ERROR 5（占用/拒绝访问），属纯临时文件，不影响成品与素材。
- [x] 计划任务已建：`TribodyWorkBackup`，每日 03:30，`StartWhenAvailable`（关机后开机补跑），State Ready，**下次运行 2026/12/31 03:30:00**，Interactive only（与现有 TribodyGitPull 同模式）。未弹 UAC、未代点管理员确认。
- [x] 上云候选清单 + 已有客户端只读现状：`work/20261230-n8n-fullset-install-doubao/cloud-candidates.md`；仅 OneDrive 进程在跑（`C:\Users\Acer\OneDrive` 存在，未读账号邮箱），未登录其他云盘，未上传任何文件，未开通付费。

## 证据（不写凭据/cookie/Key/token/验证码）
- 安装日志：`work/20261230-n8n-fullset-install-doubao/npm-install.log`；debug 日志 `D:\n8n-app\.npm-cache\_logs\2026-12-30T04_10_17_108Z-debug-0.log`。
- 备份脚本：`D:\tribody-mo\scripts\backup-work-materials.ps1`；备份日志 `E:\WorkBackup\logs\`。
- 底稿：`work/20261230-n8n-fullset-install-doubao/c-drive-audit.md`、`cloud-candidates.md`。
- 说明：`D:\阿达讲AI\_system\auth\` 下为源目录原有浏览器 profile/cookie 本地副本，本轮随素材被复制到 E 盘本地备份；**未进 GitHub 仓库**，回执与台账不记录任何凭据值。

## 未决（卡点与解锁路径）
1. **n8n 安装 blocked（主卡点）**：需老板二选一授权后重跑——
   - 路径 A：安装 Visual Studio Build Tools（勾选「使用 C++ 的桌面开发」工作负载，落 C 盘、需管理员/UAC，老板本人操作），装完清 `D:\n8n-app` 残留后重跑 npm 安装；
   - 路径 B：改用 Docker 部署（本派发明确不装 Docker；若改走 Docker 需老板另派，先装 Docker Desktop）。
   - 不允许擅自降级/重装系统 Node。解锁后步骤：npm 装到 `D:\n8n-app` → 落 `D:\n8n-data\start-n8n.cmd` → 启动健康检查 127.0.0.1:5678 → 核监听回环/数据落 D/无 `.n8n` → 停进程 → 老板本人首次进 127.0.0.1:5678 建 owner 账号密码。
2. **待老板本人确认**（不算 blocked）：向日葵被授权远程控制的设备/账号范围。
3. **待老板拍板**：C 盘真清理排期（先 A 类）；上云选型与上传目录范围；n8n 首次建号由老板本人完成。
4. E 备份可补纳：`D:\hayou_tong_mp`（小程序源码，80 文件 0.59MB，现有 `D:\_cache\hayou_tong_backup` 本地备份）——本轮源清单未含，是否纳入下次备份由老板定。

## 额度实时更新
- [x] 已更新 `state/quota.md` 豆包行 + 更新记录一行；`state/tasks.md` 状态同批更新。
- 本次消耗：免费（本地安装尝试/脚本/只读核查/robocopy，未用 Pro 模型、未生视频）；剩余：免费跑量（数字未知，本地无计量入口）；重置：未知；来源：未知（不编造）。
