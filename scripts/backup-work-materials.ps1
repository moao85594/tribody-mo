# 工作素材 E 盘增量备份（只增不删，禁用 /MIR 镜像删除）
# 源：D 盘工作素材；目标：E:\WorkBackup\<源目录名>
# 排除：node_modules / .git / work 中间产物 / 缓存 / __pycache__ / SteamLibrary 等大游戏包
# 日志：E:\WorkBackup\logs\backup-YYYYMMDD-HHMMSS.log
# 本脚本由 20261230-n8n-fullset-install-doubao 派发落地，不含任何凭据。

$ErrorActionPreference = 'Continue'
$destRoot = 'E:\WorkBackup'
$logRoot  = Join-Path $destRoot 'logs'
New-Item -ItemType Directory -Force -Path $destRoot, $logRoot | Out-Null

$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$logFile = Join-Path $logRoot "backup-$stamp.log"

# 源目录与相对排除项（tribody-mo 额外排除 .git、work）
$sources = @(
    @{ Src = 'D:\阿达讲AI';              Dst = Join-Path $destRoot '阿达讲AI';              ExtraXDir = @() },
    @{ Src = 'D:\deal_pipeline';         Dst = Join-Path $destRoot 'deal_pipeline';         ExtraXDir = @() },
    @{ Src = 'D:\damai_android_bot';     Dst = Join-Path $destRoot 'damai_android_bot';     ExtraXDir = @() },
    @{ Src = 'D:\AI_Video_Studio';       Dst = Join-Path $destRoot 'AI_Video_Studio';       ExtraXDir = @() },
    @{ Src = 'D:\tribody-mo';            Dst = Join-Path $destRoot 'tribody-mo';            ExtraXDir = @('.git', 'work') },
    @{ Src = 'D:\n8n-data';              Dst = Join-Path $destRoot 'n8n-data';              ExtraXDir = @('logs') }
)

$baseXDir = @('node_modules', '__pycache__', '.cache', 'cache', 'Cache', 'SteamLibrary', '.tmp', 'tmp', '_tmp', '_cache')
$xf = @('*.log', '*.tmp')

$summary = @()
foreach ($item in $sources) {
    $src = $item.Src
    if (-not (Test-Path $src)) {
        $line = "[SKIP] 源不存在: $src"
        Add-Content -Path $logFile -Value $line
        $summary += $line
        continue
    }
    $xDir = $baseXDir + $item.ExtraXDir
    Write-Host "=== 备份 $src -> $($item.Dst) ==="
    # /E 含空目录；/XO 只拷更新/更旧? 仅较新与缺失（不覆盖已存在的更新副本）；/R:1 /W:1 重试 1 次等 1 秒；无 /MIR /PURGE
    $rc = robocopy $src $item.Dst /E /XO /R:1 /W:1 /XD $xDir /XF $xf /NP /NFL /NDL /TEE /LOG+:$logFile
    $code = $LASTEXITCODE
    $line = "[RESULT] $src -> $($item.Dst) robocopy exit=$code"
    Add-Content -Path $logFile -Value $line
    $summary += $line
}

Add-Content -Path $logFile -Value "`n===== 备份完成 $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') ====="
$summary | ForEach-Object { Write-Host $_ }
Write-Host "日志: $logFile"
