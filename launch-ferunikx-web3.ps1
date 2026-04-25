# 🔥 FerunikX - Повний запуск Web3 інфраструктури
Write-Host "=================================" -ForegroundColor Cyan
Write-Host "🔥 FerunikX - Запуск Web3 контейнера" -ForegroundColor Green
Write-Host "=================================" -ForegroundColor Cyan

# 1. Перевірка Docker
if (!(Get-Process docker -ErrorAction SilentlyContinue)) {
    Write-Host "❌ Docker Desktop не запущено. Будь ласка, запустіть Docker!" -ForegroundColor Red
    exit
}

# 2. Створення директорій (Layer 1-6)
Write-Host "`n📁 Створення структури директорій (300GB ліміт)..." -ForegroundColor Yellow
$dirs = "data", "models", "backups", "config", "logs", "notebooks", "blockchain", "ipfs-storage", "smart-contracts", "nft-assets"
foreach ($dir in $dirs) {
    if (!(Test-Path $dir)) {
        New-Item -ItemType Directory -Path $dir | Out-Null
        Write-Host "  ✅ Створено: $dir" -ForegroundColor Gray
    }
}

# 3. Перевірка .env
if (!(Test-Path .env)) {
    Write-Host "`n⚠️ Файл .env не знайдено. Створення з шаблону..." -ForegroundColor Yellow
    Copy-Item .env.example .env
    Write-Host "  ✅ .env створено. Будь ласка, вкажіть свої ключі!" -ForegroundColor Cyan
}

# 4. Запуск Docker Compose
Write-Host "`n🚀 Запуск контейнерів через Docker Compose..." -ForegroundColor Green
docker-compose -f docker-compose-web3.yml up -d

# 5. Фінальний статус
if ($LASTEXITCODE -eq 0) {
    Write-Host "`n✨ FerunikX успішно запущено!" -ForegroundColor Green
    Write-Host "🌐 Jupyter Lab:  http://localhost:8888" -ForegroundColor Cyan
    Write-Host "📦 IPFS Gateway: http://localhost:8080" -ForegroundColor Cyan
    Write-Host "⛓️ Ganache Node: http://localhost:8545" -ForegroundColor Cyan
    Write-Host "`n🤖 OpenClaw Assistant активовано та готовий до роботи!" -ForegroundColor Green
} else {
    Write-Host "`n❌ Помилка при запуску контейнерів. Перевірте логи: docker-compose logs" -ForegroundColor Red
}

Write-Host "`n🔥 Приємної роботи з FerunikX!" -ForegroundColor Cyan
