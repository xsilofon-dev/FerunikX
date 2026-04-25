# Скрипт для видалення старої версії Node.js
Write-Host "=== Видалення старої версії Node.js ===" -ForegroundColor Green

Write-Host "`nПоточна версія Node.js:" -ForegroundColor Yellow
node --version

Write-Host "`nВідкриваю Programs and Features..." -ForegroundColor Yellow
Write-Host "Знайдіть 'Node.js' у списку і видаліть стару версію (v20.11.1)" -ForegroundColor Cyan

# Відкриття Programs and Features
Start-Process "appwiz.cpl"

Write-Host "`nПісля видалення старої версії:" -ForegroundColor Yellow
Write-Host "1. Перезавантажте комп'ютер (рекомендовано)" -ForegroundColor Cyan
Write-Host "2. Або просто перезапустіть PowerShell" -ForegroundColor Cyan
Write-Host "3. Перевірте версію: node --version" -ForegroundColor Cyan
Write-Host "4. Запустіть OpenClaw: openclaw" -ForegroundColor Green

# Made with Bob
