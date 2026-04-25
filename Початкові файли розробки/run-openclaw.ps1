# Скрипт для запуску OpenClaw
Write-Host "=== Запуск OpenClaw ===" -ForegroundColor Green

# Перевірка версії Node.js
Write-Host "`nПеревірка версії Node.js:" -ForegroundColor Yellow
$nodeVersion = node --version
Write-Host "Поточна версія: $nodeVersion" -ForegroundColor Cyan

# Перевірка мінімальної версії
$requiredVersion = "v22.14.0"
if ($nodeVersion -lt $requiredVersion) {
    Write-Host "`nПОПЕРЕДЖЕННЯ: Потрібна версія Node.js >= $requiredVersion" -ForegroundColor Red
    Write-Host "Спочатку запустіть: .\update-nodejs.ps1" -ForegroundColor Yellow
    exit 1
}

# Запуск OpenClaw
Write-Host "`nЗапуск OpenClaw..." -ForegroundColor Green
openclaw

# Made with Bob
