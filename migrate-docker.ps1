# FerunikX - Docker Data Migration to D:
# Переносить Docker WSL2 data на D: для 360GB контейнера

param(
    [switch]$Force
)

$ErrorActionPreference = "Stop"

$TARGET_DIR = "D:\docker-data"
$WSL_NAME = "docker-desktop-data"

function Show-Menu {
    Clear-Host
    Write-Host "==========================================" -ForegroundColor Cyan
    Write-Host "🔥 Docker Data Migration Tool" -ForegroundColor Cyan
    Write-Host "==========================================" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Поточний стан:" -ForegroundColor Yellow
    Write-Host "  WSL2 distros:"
    wsl --list -v | ForEach-Object { Write-Host "    $_" }
    Write-Host ""
    Write-Host "Диски:"
    Get-WmiObject Win32_LogicalDisk | Where-Object { $_.DriveType -eq 3 } | ForEach-Object {
        $free = [math]::Round($_.FreeSpace / 1GB, 2)
        Write-Host "  $($_.Caption): $free GB вільно"
    }
    Write-Host ""
}

function Start-Migration {
    Show-Menu

    Write-Host "[1] Перевірити WSL2 Docker data" -ForegroundColor Cyan
    Write-Host "[2] Експорт Docker data (резервна копія)" -ForegroundColor Cyan
    Write-Host "[3] Імпорт Docker data на D: (після експорту)" -ForegroundColor Cyan
    Write-Host "[4] Повний перенос (export + import)" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "[Q] Вихід" -ForegroundColor Gray
    Write-Host ""

    $choice = Read-Host "Вибір"

    switch ($choice) {
        "1" { Check-Status }
        "2" { Export-Data }
        "3" { Import-Data }
        "4" { Full-Migration }
        "Q" { exit 0 }
        "q" { exit 0 }
        default { Start-Migration }
    }
}

function Check-Status {
    Show-Menu

    Write-Host "==========================================" -ForegroundColor Green
    Write-Host "[INFO] Перевірка статусу" -ForegroundColor Green
    Write-Host "==========================================" -ForegroundColor Green
    Write-Host ""

    # Check if docker-desktop-data exists
    $check = wsl --list -v 2>&1
    if ($check -match $WSL_NAME) {
        Write-Host "[OK] WSL2 distro '$WSL_NAME' знайдено" -ForegroundColor Green

        # Check export path
        $exportTar = "$env:USERPROFILE\DockerDesktop\$WSL_NAME.tar"
        if (Test-Path $exportTar) {
            $size = [math]::Round((Get-Item $exportTar).Length / 1GB, 2)
            Write-Host "[OK] Експорт вже існує: $exportTar ($size GB)" -ForegroundColor Yellow
        } else {
            Write-Host "[--] Експорт не знайдено" -ForegroundColor Gray
        }
    } else {
        Write-Host "[WARN] WSL2 distro '$WSL_NAME' не знайдено" -ForegroundColor Yellow
    }

    Write-Host ""
    Read-Host "Enter для повернення в меню"
    Start-Migration
}

function Export-Data {
    Show-Menu

    Write-Host "==========================================" -ForegroundColor Yellow
    Write-Host "[STEP 1] Експорт Docker data" -ForegroundColor Yellow
    Write-Host "==========================================" -ForegroundColor Yellow
    Write-Host ""

    # Stop Docker Desktop
    Write-Host "[1] Зупинка Docker Desktop..." -ForegroundColor Cyan
    $dockerDesktop = Get-Process "Docker Desktop" -ErrorAction SilentlyContinue
    if ($dockerDesktop) {
        Stop-Process -Id $dockerDesktop.Id -Force
        Write-Host "[OK] Docker Desktop зупинено" -ForegroundColor Green
    } else {
        Write-Host "[--] Docker Desktop не запущено" -ForegroundColor Gray
    }

    Start-Sleep -Seconds 3

    # Shutdown WSL
    Write-Host "[2] Зупинка WSL2..." -ForegroundColor Cyan
    wsl --shutdown
    Write-Host "[OK] WSL2 зупинено" -ForegroundColor Green

    Start-Sleep -Seconds 2

    # Create destination folder
    Write-Host "[3] Створення теки призначення..." -ForegroundColor Cyan
    $destDir = "$env:USERPROFILE\DockerDesktop"
    if (!(Test-Path $destDir)) {
        New-Item -ItemType Directory -Path $destDir -Force | Out-Null
    }
    Write-Host "[OK] $destDir" -ForegroundColor Green

    # Export
    $exportTar = "$destDir\$WSL_NAME.tar"
    Write-Host "[4] Експорт WSL2 distro..." -ForegroundColor Cyan
    Write-Host "    Це може заняти 10-30 хвилин..." -ForegroundColor Yellow
    Write-Host "    Розмір: ~10-50 GB" -ForegroundColor Yellow
    Write-Host ""

    wsl --export $WSL_NAME $exportTar

    if (Test-Path $exportTar) {
        $size = [math]::Round((Get-Item $exportTar).Length / 1GB, 2)
        Write-Host ""
        Write-Host "[OK] Експорт завершено!" -ForegroundColor Green
        Write-Host "    Файл: $exportTar" -ForegroundColor Green
        Write-Host "    Розмір: $size GB" -ForegroundColor Green
    } else {
        Write-Host "[ERROR] Експорт невдалий!" -ForegroundColor Red
    }

    Write-Host ""
    Write-Host "Docker Desktop можна запустити вручну" -ForegroundColor Cyan
    Read-Host "Enter для повернення в меню"
    Start-Migration
}

function Import-Data {
    Show-Menu

    Write-Host "==========================================" -ForegroundColor Yellow
    Write-Host "[STEP 2] Імпорт Docker data на D:" -ForegroundColor Yellow
    Write-Host "==========================================" -ForegroundColor Yellow
    Write-Host ""

    $exportTar = "$env:USERPROFILE\DockerDesktop\$WSL_NAME.tar"

    if (!(Test-Path $exportTar)) {
        Write-Host "[ERROR] Файл експорту не знайдено: $exportTar" -ForegroundColor Red
        Write-Host "Спочатку виконайте [2] Експорт!" -ForegroundColor Yellow
        Read-Host "Enter для повернення в меню"
        Start-Migration
    }

    # Unregister old
    Write-Host "[1] Видалення старого WSL2 distro..." -ForegroundColor Cyan
    wsl --unregister $WSL_NAME 2>$null
    Write-Host "[OK] Старий distro видалено" -ForegroundColor Green

    # Create target dir
    Write-Host "[2] Створення теки на D:..." -ForegroundColor Cyan
    if (!(Test-Path $TARGET_DIR)) {
        New-Item -ItemType Directory -Path $TARGET_DIR -Force | Out-Null
    }
    Write-Host "[OK] $TARGET_DIR" -ForegroundColor Green

    # Import
    Write-Host "[3] Імпорт WSL2 distro на D:..." -ForegroundColor Cyan
    Write-Host "    Це може заняти 5-15 хвилин..." -ForegroundColor Yellow
    Write-Host ""

    wsl --import $WSL_NAME $TARGET_DIR $exportTar

    Write-Host ""
    Write-Host "[OK] Імпорт завершено!" -ForegroundColor Green
    Write-Host "    WSL2 distro тепер на D:$TARGET_DIR" -ForegroundColor Green

    # Cleanup export tar
    Write-Host "[4] Видалення тимчасової копії..." -ForegroundColor Cyan
    Remove-Item $exportTar -Force 2>$null
    Write-Host "[OK] $exportTar видалено" -ForegroundColor Green

    Write-Host ""
    Write-Host "Тепер запустіть Docker Desktop!" -ForegroundColor Cyan
    Write-Host "Docker data буде використовувати D: диск" -ForegroundColor Green

    Read-Host "Enter для повернення в меню"
    Start-Migration
}

function Full-Migration {
    Show-Menu

    Write-Host "==========================================" -ForegroundColor Yellow
    Write-Host "[FULL] Повний перенос Docker data" -ForegroundColor Yellow
    Write-Host "==========================================" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Це об'єднає експорт та імпорт автоматично." -ForegroundColor Cyan
    Write-Host ""
    $confirm = Read-Host "Продовжити? (yes/no)"
    if ($confirm -ne "yes") {
        Start-Migration
    }

    Export-Data
    Import-Data

    Write-Host ""
    Write-Host "==========================================" -ForegroundColor Green
    Write-Host "[OK] Міграція завершена!" -ForegroundColor Green
    Write-Host "==========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Запустіть Docker Desktop!" -ForegroundColor Cyan
    Read-Host "Enter для повернення в меню"
    Start-Migration
}

# Start
if ($Force) {
    Full-Migration
} else {
    Start-Migration
}
