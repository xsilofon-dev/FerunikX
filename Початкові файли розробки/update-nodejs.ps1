# Скрипт для оновлення Node.js до версії 22.14.0+
Write-Host "=== Оновлення Node.js ===" -ForegroundColor Green

# Перевірка поточної версії
Write-Host "`nПоточна версія Node.js:" -ForegroundColor Yellow
node --version

# Спроба 1: winget (вбудований в Windows 10/11)
Write-Host "`nСпроба оновлення через winget..." -ForegroundColor Yellow
try {
    winget install --id OpenJS.NodeJS.LTS --version 22.14.0 --silent --accept-package-agreements --accept-source-agreements
    Write-Host "Успішно оновлено через winget!" -ForegroundColor Green
} catch {
    Write-Host "winget не спрацював, спробуємо інший спосіб..." -ForegroundColor Yellow
    
    # Спроба 2: Завантаження та встановлення .msi
    Write-Host "`nЗавантаження Node.js v22.14.0..." -ForegroundColor Yellow
    $url = "https://nodejs.org/dist/v22.14.0/node-v22.14.0-x64.msi"
    $output = "$env:TEMP\node-v22.14.0-x64.msi"
    
    try {
        Invoke-WebRequest -Uri $url -OutFile $output
        Write-Host "Завантажено! Запуск інсталятора..." -ForegroundColor Green
        Start-Process msiexec.exe -ArgumentList "/i `"$output`" /quiet /norestart" -Wait
        Write-Host "Встановлення завершено!" -ForegroundColor Green
    } catch {
        Write-Host "Помилка завантаження. Завантажте вручну:" -ForegroundColor Red
        Write-Host $url -ForegroundColor Cyan
    }
}

# Перевірка нової версії
Write-Host "`nПЕРЕЗАПУСТІТЬ PowerShell і перевірити версію:" -ForegroundColor Yellow
Write-Host "node --version" -ForegroundColor Cyan
Write-Host "`nПотім запустити OpenClaw:" -ForegroundColor Green
Write-Host "openclaw" -ForegroundColor Cyan

# Made with Bob
