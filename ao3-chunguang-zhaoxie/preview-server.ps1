# 春光乍泄本地预览 — 必须在「本机」运行，Cloud Agent 里的 127.0.0.1 对你电脑不可见。
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

$python = $null
foreach ($cmd in @("py", "python", "python3")) {
  if (Get-Command $cmd -ErrorAction SilentlyContinue) {
    $python = $cmd
    break
  }
}
if (-not $python) {
  Write-Host "未找到 Python。请安装 Python 3 后重试: https://www.python.org/downloads/"
  exit 1
}

Write-Host ""
Write-Host "春光乍泄预览（工作目录: $PSScriptRoot）"
Write-Host "  导航:    http://127.0.0.1:8765/preview/index.html"
Write-Host "  首页:    http://127.0.0.1:8765/preview/home.html"
Write-Host "  Fandoms: http://127.0.0.1:8765/preview/fandoms.html"
Write-Host ""
Write-Host "按 Ctrl+C 停止服务。"
Write-Host ""

& $python -m http.server 8765 --bind 127.0.0.1