---
id: 20261230-n8n-readonly-audit-doubao
mode: solo
assignee: doubao
generator: doubao
reviewer: muse
status: done
quota_actual: "免费"
quota_remaining: "免费跑量；本地无计量入口，剩余数字未知"
quota_reset: "未知"
quota_updated_at: "2026-12-30 11:13"
quota_source: "未知（本地无额度查询入口）"
time_actual: "约 10 分钟（time_limit 90m）"
---

# 回执：n8n / Docker / 本地环境只读审计

## 一句话结论
**n8n 现状：「没有需新装」**——本机未安装 n8n、未安装 Docker Desktop，也无本地模型权重；基础运行时（Node v26.15.0 / Python 3.12.10 / FFmpeg 9.1 / Git 2.56.1）已具备。本次全程只读：未清理、未迁移、未删除、未卸载、未安装、未升级、未改任何配置、未启停任何服务；未读取/记录/截图任何密钥、cookie、token、密码、环境变量值。

## 1.1 盘与目录（实测）
- **容量（Get-Volume）**：
  - C: 475.67GB，已用 171.87GB，剩余 303.80GB（标签 Acer）。
  - D: 478.45GB，已用 245.91GB，剩余 232.54GB（标签 新加卷，主工作盘）。
  - E: 475.40GB，已用 185.48GB，剩余 289.92GB（含豆包宿主、抖音、参考克隆等）。
- **D 盘一级目录（大小 MB / 最后修改）**：占大头为 `SteamLibrary` 236343.6（游戏）；`阿达讲AI` 3513.4；`DeliveryOptimization` 2061.9；`QianwenApp` 1974.0；`cad2024` 1844.2；`deal_pipeline` 1175.9；`$RECYCLE.BIN` 1132.0；`新建文件夹`（DeepSeek Harness）1123.2；`Software` 795.6；`WeChatDevTools` 781.2；`网易云` 484.4；`飞猪云` 415.4；`damai_android_bot` 185.8；`_tools` 172.5；`AI_Video_Studio` 71.8；`_cache` 44.0；`tribody-mo` 4.2；其余 ≈0。
- **`D:\tribody-mo` 结构**：`dispatch / receipts / state / scripts / assets / work` 齐全，另有 `.gitignore / AGENTS.md / README.md`；非 .git 共 189 文件 3.03MB。`work\` 下 6 个任务目录，最大为 `20261229-local-fourbody`（75 文件 2.4MB，只记录未清理）。
- **重复/散落目录（只列不删）**：DeepSeek Harness 在 `D:\新建文件夹`（1.12GB）；`D:\deepseek`、`D:\CloudMusic` 为空目录；`E:\TriBody-Agents` 为参考克隆（91 文件 2.55MB）；`E:\豆包` 运行数据 3.70GB；`E:\抖音` 桌面端。
- **本该在 D 盘却落到 C 盘的应用数据/缓存（只记录不迁移）**：Roaming\Tencent 15.75GB、Local\Microsoft 8.98GB、kingsoft 4.81GB、Local\Doubao 4.49GB、NVIDIA 3.52GB、Local\Qianwen 3.27GB、Local\Temp 2.65GB、Google 1.90GB、Roaming\douyin 1.15GB、bilibili 1.06GB、OpenAI 残留 694MB；C 家目录 `.cache`：claude 608.6MB、codex-runtimes 1.08GB。
- **本地模型**：未发现 huggingface / torch / models 权重目录。
- **超大文件 Top 10**：全部位于 `D:\SteamLibrary\steamapps\common\`，为《黑神话：悟空》《赛博朋克 2077》游戏 pak/archive（最大 36.02GB，清单见底稿）。

## 1.2 软件（只查版本/路径/自启，不安装不升级）
| 软件 | 状态 | 版本 | 路径 / 盘 | 备注 |
|---|---|---|---|---|
| n8n | 未安装 | — | — | PATH 无、无目录、无全局包、无进程、5678 无监听 |
| Docker Desktop | 未安装 | — | — | 注册表无项、无目录、无进程、无 Docker/WSL 数据卷 |
| Node.js（系统） | 已装 | v26.15.0（npm 11.21.3） | C:\Program Files\nodejs | 全局 node_modules 仅 npm；`Roaming\npm` 不存在 |
| Node.js（运行时捆绑） | Doubao 宿主自带 | v22.23.2 | C 盘 sandbox_runtime | 非系统安装，不计入环境 |
| Python（系统） | 已装 | 3.12.10 | D:\Software\Python312 | py launcher 默认指向此份 |
| Python（运行时捆绑） | Doubao 宿主自带 | 3.13.16 | C 盘 sandbox_runtime | 非系统安装；WindowsApps 有占位别名 |
| FFmpeg | 已装 | 9.1 | D:\Software\ffmpeg\ffmpeg-9.1-full_build\bin | ffmpeg/ffprobe 同在 |
| Git | 已装 | 2.56.1.windows.2 | C:\Program Files\Git\cmd\git.exe | tribody-mo remote = GitHub origin |
| Antigravity | 已装/在跑 | 2.41.1 | C:\Users\Acer\AppData\Local\Programs\antigravity | 反重力客户端 |
| DeepSeek Harness | 已装/在跑 | 0.3.0-rc.4 | D:\新建文件夹 | 目录名非软件名 |
| 千问客户端 | 已装/在跑 | — | D:\QianwenApp | 开机自启（Run 键 `qianwen`） |
| Gemini | 已装/在跑 | 1.29.3 | C:\Users\Acer\AppData\Local\Google\Gemini | launcher 自启 |
| ChatGPT 桌面 | **未安装/未运行** | — | 无 Program Files\OpenAI | 仅 AppData\Local\OpenAI 694MB 残留数据；Run 键无自启项 |
| 其他 | WeChatDevTools D:\WeChatDevTools 781MB；douyin_tray E:\抖音；Muse from Meta 安装包在 D 盘根（进程未检出运行） |

- **开机自启核对**：Run 键与启动文件夹中**无 n8n、无 Docker、无 ChatGPT 桌面**。自启项含 OneDrive、WallpaperEngine、Steam、Weixin、Edge/Chrome auto-launch、GoogleUpdater、Gemini、qianwen/QianwenUpdater；HKLM 有 SecurityHealth、Realtek、Autodesk Access×2、AweSun 向日葵；WOW64 有 Adobe CCXProcess、Autodesk Genuine。

## 1.3 n8n 本身（不存在，逐项记录）
- **数据目录**：`C:\Users\Acer\.n8n`、`D:\.n8n`、`D:\n8n`、`C:\Users\Acer\AppData\Roaming\n8n` 均不存在。
- **数据库**：无 SQLite 文件、无 Postgres 连接配置；库类型/大小未查到。
- **工作流**：0 条；**凭据**：无（条数 0，未打开任何凭据内容）；**加密密钥**：不存在。
- **环境变量**：当前进程无 `N8N_*` / `DB_*` / `DASHSCOPE` / `QWEN_*` / `DOCKER_*`；仅有宿主注入的 `NODE_OPTIONS/NODE_PATH/PYTHON*` 名称（只记名，未读值）。
- **运行/监听**：未运行；5678 端口无监听；未发现公网隧道或端口转发指向本机 n8n。

## 1.4 备份（只看记录，未做恢复演练）
- **tribody-mo**：仅 GitHub 远端 origin（离线 git 副本）；**本地无独立归档副本**；无项目备份计划任务。现有 3 个 Tribody 计划任务均为 git pull 同步（`TribodyGitPull` / `TribodyQwenPull` / `TribodyScriptPull-Antigravity`），不做备份。
- **hayou_tong_mp**：`D:\_cache\hayou_tong_backup`，81 文件 0.7MB，最新 2026-12-23 00:40。
- **大疆 SD 卡**：`E:\0.大疆sd卡备份` 3623 文件 22.84GB（最新 2026-05-28）；`E:\1.大疆第二张sd卡备份` 633 文件 3.77GB（最新 2026-05-03）。
- **E:\豆包**：9223 文件 3.70GB（运行数据/缓存，最新 2026-12-30 00:48）。
- **风险项**：项目文件（阿达讲AI 成片、deal_pipeline、damai_android_bot、hayou_tong_mp）除 git 仓库与零散本地备份外，无定时副本；备份是否可恢复未验证（按规则不当场演练）。若 D 盘故障：GitHub 上的 tribody-mo 可找回；D 盘本地成片、脚本、素材、SD 卡备份副本需另备异地/第二介质。

## 风险标红（只报告，不处置）
1. **远程访问在跑**：`AweSun 向日葵`（Oray）自启且有守护进程 `awesun_guard`，远程可达性需老板本人确认授权范围。
2. **本地代理监听**：`com.vortex.helper` 监听 7897；`douyin.exe` 在 192.168.1.5:58943 监听。
3. **C 盘应用数据堆积**：Tencent 15.75GB、Temp 2.65GB、kingsoft 4.81GB 等，长期可能挤占 C 盘；本次未清理。
4. **D 盘游戏占 236GB**：SteamLibrary 为 D 盘占用大头，与工作文件混在同一盘。
5. **无项目级自动备份**：除 tribody-mo 的 git 远端外，工作素材无定时备份。

## 下一步建议（只建议，不执行，等老板拍板）
- **是否装 n8n**：当前无现存实例可复用，属新装。轻量方案可直接用现有 Node v26 以 npm 安装 n8n；若后续工作流/凭据变多再评估 Postgres。
- **数据落盘**：新装时把 `N8N_USER_FOLDER`（数据目录）指到 D 盘（如 `D:\n8n-data`），避免默认落到 `C:\Users\Acer\.n8n`；工作流、凭据、SQLite 库都随该目录走。
- **预计空间**：n8n 本体 + 运行时约 0.3–0.8GB；SQLite 工作流/凭据量级很小；若改用 Docker 方式，需先装 Docker Desktop，并把 WSL 数据卷迁到 D 盘（默认在 C 盘，重点关注）。
- **备份建议**：对阿达讲AI 成片、deal_pipeline、damai_android_bot、hayou_tong_mp 等目录补定时本地+异地副本；现 GitHub 仅覆盖 tribody-mo。
- **待老板确认项**：向日葵远程是否保留/自启；代理工具用途；C 盘大缓存是否择期清理（另行派发，不在本审计内动）。

## 证据底稿
- `D:\tribody-mo\work\20261230-n8n-readonly-audit-doubao\inventory-readonly.md`（实测数字与路径清单，work 本地未 push）。

## 红线遵守
- 未清理/迁移/删除/卸载/安装/升级/改配置/启停服务；未读任何密钥、cookie、token、密码、环境变量值；未截图凭据；无 C 盘任务文件写入；中间产物仅存本任务 work 目录。
