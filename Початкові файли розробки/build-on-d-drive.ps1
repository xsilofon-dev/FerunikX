# Білд Docker образу на диску D:\
# Для економії місця на C:\

Write-Host "🔥 Білд Docker образу на D:\" -ForegroundColor Cyan

# Перевірка Docker
try {
    docker --version | Out-Null
} catch {
    Write-Host "❌ Docker не працює!" -ForegroundColor Red
    Write-Host "Встановіть Ubuntu WSL:" -ForegroundColor Yellow
    Write-Host "  wsl --install -d Ubuntu-22.04" -ForegroundColor White
    exit 1
}

# Створити робочу директорію на D:\
$buildDir = "D:\docker-build\ferunikx"
Write-Host "📁 Створення директорії: $buildDir" -ForegroundColor Yellow

New-Item -ItemType Directory -Force -Path $buildDir | Out-Null

# Копіювати проєкт
Write-Host "📦 Копіювання файлів..." -ForegroundColor Yellow
Copy-Item -Path "C:\Users\XXX\Documents\DDER\*" -Destination $buildDir -Recurse -Force

# Перейти в директорію
Set-Location $buildDir

Write-Host "`n🔨 Запуск білду..." -ForegroundColor Cyan
Write-Host "Це займе 30-60 хвилин`n" -ForegroundColor Yellow

# Білд
docker build -f Dockerfile.web3 -t ferunikx-web3:latest .

if ($LASTEXITCODE -eq 0) {
    Write-Host "`n✅ Образ зібрано успішно!" -ForegroundColor Green
    
    # Експорт образу
    Write-Host "`n💾 Експорт образу..." -ForegroundColor Cyan
    docker save ferunikx-web3:latest | gzip > "D:\ferunikx-web3-image.tar.gz"
    
    $size = (Get-Item "D:\ferunikx-web3-image.tar.gz").Length / 1GB
    Write-Host "✅ Образ збережено: D:\ferunikx-web3-image.tar.gz" -ForegroundColor Green
    Write-Host "   Розмір: $([math]::Round($size, 2)) GB" -ForegroundColor White
} else {
    Write-Host "`n❌ Помилка білду!" -ForegroundColor Red
}

# Made with Bob
