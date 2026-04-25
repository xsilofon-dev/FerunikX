# FerunikX - Docker Data Transfer Script
# Переносить Docker data на D: для підтримки 360GB контейнерів

param(
    [string]$TargetDrive = "D",
    [switch]$CheckOnly,
    [switch]$Force
)

$ErrorActionPreference = "Stop"

$RED = '`e[0;31m'
$GREEN = '`e[0;32m'
$YELLOW = '`e[1;33m'
$BLUE = '`e[0;34m'
$NC = '`e[0m'

function Write-Step($message) {
    Write-Host "$BLUE[STEP]$NC $message" -ForegroundColor Cyan
}

function Write-Success($message) {
    Write-Host "$GREEN[OK]$NC $message" -ForegroundColor Green
}

function Write-Warning($message) {
    Write-Host "$YELLOW[WARN]$NC $message" -ForegroundColor Yellow
}

function Write-Err($message) {
    Write-Host "$RED[ERROR]$NC $message" -ForegroundColor Red
}

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "🔥 FerunikX - Docker Data Transfer Tool" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# Check Docker installation
Write-Step "Перевірка Docker..."
$dockerPath = "C:\Program Files\Docker\Docker\Docker Desktop.exe"
if (Test-Path $dockerPath) {
    Write-Success "Docker Desktop встановлено"
} else {
    Write-Err "Docker Desktop не знайдено!"
    exit 1
}

# Check current disk space
Write-Step "Перевірка місця на дисках..."
$disks = Get-WmiObject Win32_LogicalDisk | Where-Object { $_.DriveType -eq 3 }
foreach ($disk in $disks) {
    $freeGB = [math]::Round($disk.FreeSpace / 1GB, 2)
    $totalGB = [math]::Round($disk.Size / 1GB, 2)
    Write-Host "  $($disk.Caption): $freeGB GB вільно з $totalGB GB"
}

Write-Host ""

# Get current Docker data location
Write-Step "Поточне розташування Docker data..."
$dockerRoot = docker system info --format "{{.DockerRootDir}}" 2>$null
if ($dockerRoot) {
    Write-Success "Docker Root: $dockerRoot"

    # Check if already on target drive
    if ($dockerRoot -match "^${TargetDrive}:") {
        Write-Warning "Docker вже на диску ${TargetDrive}:"
        Write-Host "  $dockerRoot"
        if (-not $Force) {
            Write-Host "  Використайте -Force для повторного налаштування" -ForegroundColor Yellow
            exit 0
        }
    }
} else {
    Write-Warning "Не вдалося отримати Docker Root Directory"
    $dockerRoot = "$env:ProgramData\Docker"
}

Write-Host ""

# Calculate required space
Write-Step "Розрахунок необхідного місця..."
$containerSizeGB = 360
$requiredGB = $containerSizeGB + 50  # +50GB for Docker overhead
Write-Host "  Необхідно для контейнера: $containerSizeGB GB"
Write-Host "  З урахуванням overhead: $requiredGB GB"

$targetDisk = $disks | Where-Object { $_.Caption -eq "${TargetDrive}:" }
if ($targetDisk) {
    $freeGB = [math]::Round($targetDisk.FreeSpace / 1GB, 2)
    Write-Host "  Вільно на ${TargetDrive}: $freeGB GB"

    if ($freeGB -lt $requiredGB) {
        Write-Err "Недостатньо місця! Потрібно мінімум $requiredGB GB"
        exit 1
    }
    Write-Success "Достатньо місця"
} else {
    Write-Err "Диск ${TargetDrive}: не знайдено!"
    exit 1
}

Write-Host ""

if ($CheckOnly) {
    Write-Host "==========================================" -ForegroundColor Cyan
    Write-Host "[CHECK] Режим перевірки" -ForegroundColor Cyan
    Write-Host "==========================================" -ForegroundColor Cyan
    exit 0
}

# Show current configuration
Write-Step "Поточна конфігурація Docker Desktop..."
$configPath = "$env:APPDATA\Docker\settings.json"
if (Test-Path $configPath) {
    $settings = Get-Content $configPath -Raw | ConvertFrom-Json
    Write-Host "  currentDrive: $($settings.currentDrive)"
    Write-Host "  dataFolder: $($settings.dataFolder)"
}

Write-Host ""
Write-Host "==========================================" -ForegroundColor Yellow
Write-Host "[ACTION] Для перенесення Docker data на ${TargetDrive}:" -ForegroundColor Yellow
Write-Host "==========================================" -ForegroundColor Yellow
Write-Host ""
Write-Host "1. Відкрийте Docker Desktop" -ForegroundColor Cyan
Write-Host "2. Settings (іконка шестірні) → Resources" -ForegroundColor Cyan
Write-Host "3. Advanced → Disk image location" -ForegroundColor Cyan
Write-Host "4. Browse → виберіть D:\docker-data" -ForegroundColor Cyan
Write-Host "5. Apply & Restart" -ForegroundColor Cyan
Write-Host ""
Write-Host "АБО запустіть цей скрипт з правами адміна:" -ForegroundColor Yellow
Write-Host "  .\transfer-docker.ps1 -TargetDrive D -Force" -ForegroundColor Gray
Write-Host ""

# Alternative: Check WSL2 data
Write-Step "Перевірка WSL2 Docker data..."
$wslList = wsl --list -v 2>$null
if ($wslList -match "docker-desktop-data") {
    Write-Success "Знайдено docker-desktop-data WSL2 дистрибутив"

    # Get WSL2 data location
    $wslExportPath = "$env:USERPROFILE\DockerDesktop"
    $wslTar = "$env:TEMP\docker-desktop-data.tar"

    Write-Host ""
    Write-Host "WSL2 Docker data можна перенести так:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "  # Експорт (збереже копію):" -ForegroundColor Cyan
    Write-Host "  wsl --export docker-desktop-data $wslTar" -ForegroundColor Gray
    Write-Host ""
    Write-Host "  # Імпорт на новий диск:" -ForegroundColor Cyan
    Write-Host "  wsl --unregister docker-desktop-data" -ForegroundColor Gray
    Write-Host "  wsl --import docker-desktop-data D:\WSL\docker-data $wslTar" -ForegroundColor Gray
    Write-Host ""
} else {
    Write-Warning "WSL2 docker-desktop-data не знайдено"
}

Write-Host ""
Write-Host "==========================================" -ForegroundColor Green
Write-Success "Перевірка завершена!"
Write-Host "==========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Після перенесення Docker на D: створимо контейнер:" -ForegroundColor Cyan
Write-Host "  docker-compose up -d" -ForegroundColor Gray
Write-Host ""
