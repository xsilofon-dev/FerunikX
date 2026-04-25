# Виправлення Docker VHDX
Write-Host "🔧 Виправлення Docker Desktop..." -ForegroundColor Cyan

# Зупинка Docker
Write-Host "⏸️ Зупинка Docker Desktop..." -ForegroundColor Yellow
Stop-Process -Name "Docker Desktop" -Force -ErrorAction SilentlyContinue
Start-Sleep -Seconds 5

# Зупинка WSL
Write-Host "⏸️ Зупинка WSL..." -ForegroundColor Yellow
wsl --shutdown
Start-Sleep -Seconds 3

# Оптимізація VHDX
$vhdxPath = "D:\docker-data\disk\docker_data.vhdx"

if (Test-Path $vhdxPath) {
    Write-Host "📦 Оптимізація VHDX..." -ForegroundColor Yellow
    
    # Компактування
    Optimize-VHD -Path $vhdxPath -Mode Full
    
    Write-Host "✅ VHDX оптимізовано" -ForegroundColor Green
} else {
    Write-Host "⚠️ VHDX не знайдено: $vhdxPath" -ForegroundColor Yellow
}

# Запуск Docker
Write-Host "🚀 Запуск Docker Desktop..." -ForegroundColor Cyan
Start-Process "C:\Program Files\Docker\Docker\Docker Desktop.exe"

Write-Host "⏳ Очікування (30 сек)..." -ForegroundColor Yellow
Start-Sleep -Seconds 30

# Перевірка
docker version
if ($LASTEXITCODE -eq 0) {
    Write-Host "`n✅ Docker працює!" -ForegroundColor Green
    Write-Host "`n💡 Тепер білдьте образ:" -ForegroundColor Cyan
    Write-Host "   .\build-web3-image.ps1" -ForegroundColor White
} else {
    Write-Host "`n❌ Docker не запустився" -ForegroundColor Red
    Write-Host "`n📌 Альтернатива - без Docker:" -ForegroundColor Yellow
    Write-Host "   .\install-ipfs-windows.ps1" -ForegroundColor White
}

# Made with Bob
