# Скрипт для перемикання на Node.js v22.14.0
Write-Host "=== Перемикання на Node.js v22.14.0 ===" -ForegroundColor Green

# Перевірка всіх встановлених версій Node.js
Write-Host "`nПошук встановлених версій Node.js..." -ForegroundColor Yellow

# Шлях до Program Files
$nodePath = "C:\Program Files\nodejs"
$nodePathx86 = "C:\Program Files (x86)\nodejs"

# Перевірка поточної версії
Write-Host "`nПоточна версія:" -ForegroundColor Yellow
node --version

# Якщо використовується nvm або nvs
Write-Host "`nСпроба використати nvm/nvs..." -ForegroundColor Yellow
try {
    # Спроба nvs
    nvs use 22.14
    Write-Host "Успішно перемкнуто через nvs!" -ForegroundColor Green
} catch {
    try {
        # Спроба nvm
        nvm use 22.14.0
        Write-Host "Успішно перемкнуто через nvm!" -ForegroundColor Green
    } catch {
        Write-Host "nvm/nvs не знайдено" -ForegroundColor Yellow
        
        # Перевірка PATH
        Write-Host "`nПеревірка PATH..." -ForegroundColor Yellow
        $env:Path -split ';' | Where-Object { $_ -like "*node*" }
        
        Write-Host "`nЯкщо Node.js v22.14.0 встановлена, але не активна:" -ForegroundColor Yellow
        Write-Host "1. Видаліть стару версію через 'Programs and Features'" -ForegroundColor Cyan
        Write-Host "2. Або перезавантажте комп'ютер" -ForegroundColor Cyan
        Write-Host "3. Або перезапустіть PowerShell" -ForegroundColor Cyan
    }
}

Write-Host "`nПеревірка версії після перемикання:" -ForegroundColor Yellow
Write-Host "Закрийте і відкрийте нове вікно PowerShell, потім виконайте:" -ForegroundColor Cyan
Write-Host "node --version" -ForegroundColor Green

# Made with Bob
