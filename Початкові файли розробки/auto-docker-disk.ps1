# FerunikX - Auto Configure Docker Disk Location
# Автоматично переносить Docker data на D:

$ErrorActionPreference = "Stop"

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "Docker Disk Location Configurator" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

$TARGET_PATH = "D:\docker-data\disk"
$REGISTRY_PATHS = @(
    "HKCU:\Software\Docker\Settings",
    "HKCU:\Software\Docker\DockerDesktop",
    "HKCU:\Software\Microsoft\Windows\CurrentVersion\Docker",
    "HKLM:\Software\Docker\DockerDesktop"
)

function Find-DockerRegistryKey {
    Write-Host "[1/4] Пошук налаштувань Docker в реєстрі..." -ForegroundColor Yellow

    foreach ($path in $REGISTRY_PATHS) {
        if (Test-Path $path) {
            Write-Host "  Знайдено: $path" -ForegroundColor Green
            Get-ItemProperty -Path $path -ErrorAction SilentlyContinue | ForEach-Object {
                $_.PSObject.Properties | Where-Object { $_.Name -match "disk|path|location" } | ForEach-Object {
                    Write-Host "    $($_.Name) = $($_.Value)" -ForegroundColor Gray
                }
            }
            return $path
        }
    }

    Write-Host "  Налаштування не знайдено в стандартних шляхах" -ForegroundColor Gray
    return $null
}

function Set-DockerDiskLocation {
    param([string]$RegistryPath)

    Write-Host "[2/4] Створення резервної копії..." -ForegroundColor Yellow
    $backupPath = "$env:USERPROFILE\DockerDesktop\docker-settings-backup.reg"
    if (Test-Path $RegistryPath) {
        reg export "$RegistryPath" "$backupPath" /y | Out-Null
        Write-Host "  Збережено: $backupPath" -ForegroundColor Green
    }
    Write-Host ""

    Write-Host "[3/4] Налаштування Docker disk location..." -ForegroundColor Yellow

    # Docker Desktop stores the disk location in a JSON settings file
    $settingsPath = "$env:APPDATA\Docker\settings.json"

    if (Test-Path $settingsPath) {
        Write-Host "  Знайдено settings.json: $settingsPath" -ForegroundColor Green
        $settings = Get-Content $settingsPath -Raw | ConvertFrom-Json
        Write-Host "  Поточний dataFolder: $($settings.dataFolder)" -ForegroundColor Gray
        $settings.dataFolder = $TARGET_PATH
        $settings | ConvertTo-Json | Set-Content $settingsPath
        Write-Host "  Встановлено: $TARGET_PATH" -ForegroundColor Green
        return $true
    }

    # Alternative: check WSL config
    Write-Host "  settings.json не знайдено, шукаю WSL конфіг..." -ForegroundColor Yellow

    # Check if Docker is configured via WSL .wslconfig
    $wslConfig = "$env:USERPROFILE\.wslconfig"
    if (Test-Path $wslConfig) {
        Write-Host "  Знайдено .wslconfig" -ForegroundColor Green
        $content = Get-Content $wslConfig -Raw
        if ($content -match "diskPath=(.+)") {
            Write-Host "    Поточний diskPath: $($matches[1])" -ForegroundColor Gray
        }
    }

    Write-Host ""
    Write-Host "[4/4] Ручне налаштування..." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "==========================================" -ForegroundColor Cyan
    Write-Host "ПОТРІБНО ЗРОБИТИ ВРУЧНУ:" -ForegroundColor Yellow
    Write-Host "==========================================" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "1. Відкрийте Docker Desktop" -ForegroundColor White
    Write-Host "2. Клікніть на іконку 🐳 → Settings (⚙️)" -ForegroundColor White
    Write-Host "3. Resources → Advanced" -ForegroundColor White
    Write-Host "4. Disk image location → Browse" -ForegroundColor White
    Write-Host "5. Виберіть: D:\docker-data\disk" -ForegroundColor White
    Write-Host "6. Apply & Restart" -ForegroundColor White
    Write-Host ""

    return $false
}

function Start-DockerWithNewLocation {
    Write-Host "Відкриття Docker Desktop..." -ForegroundColor Cyan
    Start-Process "C:\Program Files\Docker\Docker\Docker Desktop.exe"
    Write-Host "Docker Desktop запущено" -ForegroundColor Green
    Write-Host "Зробіть кроки 1-6 вище, потім повідомте!" -ForegroundColor Yellow
}

# Main
$registryPath = Find-DockerRegistryKey
$configured = Set-DockerDiskLocation -RegistryPath $registryPath

if (-not $configured) {
    Start-DockerWithNewLocation
}

Write-Host ""
Write-Host "==========================================" -ForegroundColor Green
Write-Host "ГОТОВО! Після налаштування скажіть 'да'" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Green
