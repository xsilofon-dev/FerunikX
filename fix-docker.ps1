# Виправлення Docker Desktop
Write-Host "🔧 Діагностика Docker..." -ForegroundColor Cyan

# Перевірка Docker Desktop
$dockerDesktop = Get-Process "Docker Desktop" -ErrorAction SilentlyContinue

if (-not $dockerDesktop) {
    Write-Host "❌ Docker Desktop не запущено" -ForegroundColor Red
    Write-Host "📌 Запустіть Docker Desktop і спробуйте знову" -ForegroundColor Yellow
    exit 1
}

Write-Host "✅ Docker Desktop запущено" -ForegroundColor Green

# Перезапуск Docker
Write-Host "`n🔄 Перезапуск Docker..." -ForegroundColor Yellow
Stop-Process -Name "Docker Desktop" -Force -ErrorAction SilentlyContinue
Start-Sleep -Seconds 3
Start-Process "C:\Program Files\Docker\Docker\Docker Desktop.exe"

Write-Host "⏳ Очікування запуску (30 сек)..." -ForegroundColor Yellow
Start-Sleep -Seconds 30

# Перевірка
docker version
if ($LASTEXITCODE -eq 0) {
    Write-Host "`n✅ Docker працює!" -ForegroundColor Green
    Write-Host "`n💡 Тепер запустіть:" -ForegroundColor Cyan
    Write-Host "   .\build-web3-image.ps1" -ForegroundColor White
} else {
    Write-Host "`n❌ Docker все ще не працює" -ForegroundColor Red
    Write-Host "`n📌 Спробуйте:" -ForegroundColor Yellow
    Write-Host "   1. Перезавантажте комп'ютер" -ForegroundColor White
    Write-Host "   2. Переінсталюйте Docker Desktop" -ForegroundColor White
    Write-Host "   3. Перевірте WSL2: wsl --update" -ForegroundColor White
}

# Made with Bob
