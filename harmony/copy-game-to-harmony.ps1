# 复制游戏文件到鸿蒙工程 rawfile 目录
# 用法: powershell -ExecutionPolicy Bypass -File copy-game-to-harmony.ps1 <鸿蒙工程路径>
param(
  [Parameter(Mandatory=$true)][string]$HarmonyProject
)

$rawfile = Join-Path $HarmonyProject "entry\src\main\resources\rawfile"
New-Item -ItemType Directory -Path $rawfile -Force | Out-Null

$files = @(
  "..\www\index.html",
  "..\www\toeic-vocabulary-data.js",
  "..\www\toeic-vocabulary-data-2.js",
  "..\www\toeic-vocabulary-data-3.js",
  "..\www\toeic-vocabulary-data-4.js"
)

foreach ($f in $files) {
  if (Test-Path $f) {
    Copy-Item $f $rawfile -Force
    Write-Output "已复制: $f"
  } else {
    Write-Warning "文件不存在: $f"
  }
}

Write-Output "完成! 游戏文件已复制到: $rawfile"
