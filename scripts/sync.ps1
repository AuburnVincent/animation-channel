param(
  [string]$Message = "",
  [switch]$UpdateEngine,
  [switch]$SyncStudio
)

$ErrorActionPreference = "Stop"
$PluginRoot = Split-Path -Parent $PSScriptRoot
$EngineRoot = "E:\VibeCoding\Antigravity\explainer-video"

if ($UpdateEngine) {
  Write-Host ">> 正在更新上游引擎 explainer-video ($EngineRoot)..." -ForegroundColor Cyan
  if (-not (Test-Path (Join-Path $EngineRoot ".git"))) {
    throw "未找到引擎 Git 仓库: $EngineRoot"
  }
  $beforeRev = git -C $EngineRoot rev-parse HEAD
  git -C $EngineRoot pull --rebase --autostash origin main
  $afterRev = git -C $EngineRoot rev-parse HEAD
  if ($beforeRev -ne $afterRev) {
    Write-Host ">> 引擎已更新: $beforeRev -> $afterRev" -ForegroundColor Green
    $pkgChanged = git -C $EngineRoot diff --name-only $beforeRev $afterRev | Select-String "package(-lock)?\.json"
    if ($pkgChanged) {
      Write-Host ">> 检测到依赖变更，正在执行 npm install..." -ForegroundColor Yellow
      Push-Location $EngineRoot
      try { npm install } finally { Pop-Location }
    }
  } else {
    Write-Host ">> 上游引擎已是最新版本。" -ForegroundColor Green
  }
}

if ($SyncStudio) {
  $srcHtml = Join-Path $PluginRoot "studio\studio-app.html"
  $dstHtml = Join-Path $EngineRoot "core\mcp\studio-app.html"
  if (Test-Path $srcHtml) {
    Copy-Item -Path $srcHtml -Destination $dstHtml -Force
    Write-Host ">> 已同步 studio-app.html 到引擎目录。" -ForegroundColor Green
  }
}

Write-Host ">> 正在检查动画频道插件仓库变更 ($PluginRoot)..." -ForegroundColor Cyan
if (-not (Test-Path (Join-Path $PluginRoot ".git"))) {
  throw "动画频道插件目录尚未初始化 Git 仓库: $PluginRoot"
}

$status = git -C $PluginRoot status --porcelain
if ($status) {
  if (-not $Message) {
    $ts = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $Message = "chore(animation-channel): sync updates ($ts)"
  }
  git -C $PluginRoot add -A
  git -C $PluginRoot commit -m $Message
  Write-Host ">> 已提交本地变更: $Message" -ForegroundColor Green
} else {
  Write-Host ">> 插件目录无未提交变更。" -ForegroundColor Gray
}

$remotes = git -C $PluginRoot remote
if (-not ($remotes -contains "origin")) {
  Write-Host ">> 尚未配置远程仓库 origin。请先执行: git -C `"$PluginRoot`" remote add origin <你的GitHub仓库URL>" -ForegroundColor Yellow
  exit 0
}
$remoteUrl = (git -C $PluginRoot remote get-url origin).Trim()

$branch = (git -C $PluginRoot rev-parse --abbrev-ref HEAD).Trim()
Write-Host ">> 正在推送到 GitHub ($remoteUrl [$branch])..." -ForegroundColor Cyan
git -C $PluginRoot push -u origin $branch
Write-Host ">> 同步完成！" -ForegroundColor Green
