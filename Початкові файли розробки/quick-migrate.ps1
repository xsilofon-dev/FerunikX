# FerunikX - Quick Docker Migration
# Автоматичний перенос Docker data на D:

$ErrorActionPreference = "Stop"

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "Docker Data Migration to D:" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# Check disk space
Write-Host "[1/5] Перевірка місця..."
$freeD = [math]::Round((Get-WmiObject Win32_LogicalDisk | Where-Object {$_.Caption -eq "D:"}).FreeSpace / 1GB, 2)
Write-Host "  D: $freeD GB вільно" -ForegroundColor Gray
if ($freeD -lt 50) {
    Write-Host "  ПОПЕРЕДЖЕННЯ: Може знадобитись більше 50GB" -ForegroundColor Yellow
}
Write-Host ""

# Stop Docker Desktop
Write-Host "[2/5] Зупинка Docker Desktop..."
$dockerProc = Get-Process "Docker Desktop" -ErrorAction SilentlyContinue
if ($dockerProc) {
    Stop-Process -Id $dockerProc.Id -Force
    Write-Host "  Docker Desktop зупинено" -ForegroundColor Green
} else {
    Write-Host "  Не запущено" -ForegroundColor Gray
}

Write-Host "  Зачекайте 5 секунд..." -ForegroundColor Yellow
Start-Sleep -Seconds 5

# Shutdown WSL
Write-Host "[3/5] Зупинка WSL2..."
wsl --shutdown
Write-Host "  WSL2 зупинено" -ForegroundColor Green
Start-Sleep -Seconds 2

# Export
$exportTar = "$env:USERPROFILE\DockerDesktop\docker-desktop-data.tar"
Write-Host "[4/5] Експорт Docker data..." -ForegroundColor Yellow
Write-Host "  Це може заняти 10-30 хвилин..." -ForegroundColor Yellow
Write-Host "  export tar: $exportTar" -ForegroundColor Gray
Write-Host ""

wsl --export docker-desktop-data $exportTar

if (Test-Path $exportTar) {
    $exportSize = [math]::Round((Get-Item $exportTar).Length / 1GB, 2)
    Write-Host "  Експорт завершено: $exportSize GB" -ForegroundColor Green
} else {
    Write-Host "  ПОМИЛКА: Експорт не створив файл!" -ForegroundColor Red
    exit 1
}

# Unregister old
Write-Host "[5/5] Перенесення на D:..."
Write-Host "  Видалення старого distro..." -ForegroundColor Cyan
wsl --unregister docker-desktop-data 2>$null

# Create target dir
$targetDir = "D:\docker-data"
if (!(Test-Path $targetDir)) {
    New-Item -ItemType Directory -Path $targetDir -Force | Out-Null
}
Write-Host "  Імпорт на D:..." -ForegroundColor Cyan

wsl --import docker-desktop-data $targetDir $exportTar

# Cleanup
Write-Host "  Видалення тимчасового файлу..." -ForegroundColor Cyan
Remove-Item $exportTar -Force -ErrorAction SilentlyContinue

Write-Host ""
Write-Host "==========================================" -ForegroundColor Green
Write-Host "МІГРАЦІЯ ЗАВЕРШЕНА!" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Тепер запустіть Docker Desktop!" -ForegroundColor Cyan
Write-Host "Docker буде використовувати D:\docker-data" -ForegroundColor Green
Write-Host ""
