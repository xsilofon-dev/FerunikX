# FerunikX - Швидкий запуск контейнера
# Автоматично створює директорії та запускає Docker контейнер

Write-Host "🔥 FerunikX - Запуск контейнера" -ForegroundColor Cyan
Write-Host "=================================" -ForegroundColor Cyan
Write-Host ""

# Перевірка Docker
Write-Host "📋 Перевірка Docker..." -ForegroundColor Yellow
try {
    $dockerVersion = docker --version
    Write-Host "✅ Docker встановлено: $dockerVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Docker не знайдено! Встановіть Docker Desktop." -ForegroundColor Red
    Write-Host "Завантажити: https://www.docker.com/products/docker-desktop" -ForegroundColor Yellow
    exit 1
}

# Створення необхідних директорій
Write-Host ""
Write-Host "📁 Створення директорій..." -ForegroundColor Yellow

$directories = @(
    "data",
    "models", 
    "backups",
    "config",
    "notebooks",
    "logs",
    "blockchain",
    "ipfs-storage",
    "smart-contracts",
    "nft-assets"
)

foreach ($dir in $directories) {
    if (-not (Test-Path $dir)) {
        New-Item -ItemType Directory -Path $dir -Force | Out-Null
        Write-Host "  ✅ Створено: $dir" -ForegroundColor Green
    } else {
        Write-Host "  ⏭️  Існує: $dir" -ForegroundColor Gray
    }
}

# Перевірка .env файлу
Write-Host ""
Write-Host "🔧 Перевірка конфігурації..." -ForegroundColor Yellow
if (-not (Test-Path ".env")) {
    Write-Host "  ⚠️  Файл .env не знайдено!" -ForegroundColor Yellow
    Write-Host "  📝 Створюю .env з прикладу..." -ForegroundColor Yellow
    Copy-Item ".env.example" ".env"
    Write-Host "  ✅ Файл .env створено" -ForegroundColor Green
    Write-Host "  ⚠️  Відредагуйте .env перед запуском!" -ForegroundColor Yellow
} else {
    Write-Host "  ✅ Файл .env знайдено" -ForegroundColor Green
}

# Вибір версії
Write-Host ""
Write-Host "🎯 Оберіть версію для запуску:" -ForegroundColor Cyan
Write-Host "  1. Базова версія (Dockerfile)" -ForegroundColor White
Write-Host "  2. Web3 версія (Dockerfile.web3) - з IPFS, Blockchain, NFT" -ForegroundColor White
Write-Host ""
$choice = Read-Host "Введіть номер (1 або 2)"

if ($choice -eq "2") {
    Write-Host ""
    Write-Host "🌐 Запуск Web3 версії..." -ForegroundColor Cyan
    $composeFile = "docker-compose-web3.yml"
} else {
    Write-Host ""
    Write-Host "📦 Запуск базової версії..." -ForegroundColor Cyan
    $composeFile = "docker-compose.yml"
}

# Зупинка старих контейнерів
Write-Host ""
Write-Host "🛑 Зупинка старих контейнерів..." -ForegroundColor Yellow
docker-compose -f $composeFile down 2>$null

# Побудова образу
Write-Host ""
Write-Host "🔨 Побудова Docker образу..." -ForegroundColor Yellow
Write-Host "⏳ Це може зайняти 5-15 хвилин при першому запуску..." -ForegroundColor Gray
docker-compose -f $composeFile build

if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "❌ Помилка при побудові образу!" -ForegroundColor Red
    exit 1
}

# Запуск контейнера
Write-Host ""
Write-Host "🚀 Запуск контейнера..." -ForegroundColor Yellow
docker-compose -f $composeFile up -d

if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "❌ Помилка при запуску контейнера!" -ForegroundColor Red
    exit 1
}

# Очікування запуску
Write-Host ""
Write-Host "⏳ Очікування запуску сервісів..." -ForegroundColor Yellow
Start-Sleep -Seconds 5

# Перевірка статусу
Write-Host ""
Write-Host "📊 Статус контейнерів:" -ForegroundColor Cyan
docker-compose -f $composeFile ps

# Інформація про доступ
Write-Host ""
Write-Host "✅ FerunikX успішно запущено!" -ForegroundColor Green
Write-Host ""
Write-Host "🌐 Доступ до сервісів:" -ForegroundColor Cyan
Write-Host "  📓 Jupyter Lab:  http://localhost:8888" -ForegroundColor White
Write-Host "     Token: ferunikx2026" -ForegroundColor Gray

if ($choice -eq "2") {
    Write-Host "  🌐 IPFS Gateway: http://localhost:8080" -ForegroundColor White
    Write-Host "  🔗 IPFS API:     http://localhost:5001" -ForegroundColor White
    Write-Host "  ⛓️  Ganache:      http://localhost:8545" -ForegroundColor White
}

Write-Host "  📊 TensorBoard:  http://localhost:6007" -ForegroundColor White
Write-Host ""
Write-Host "📝 Корисні команди:" -ForegroundColor Cyan
Write-Host "  Переглянути логи:    docker-compose -f $composeFile logs -f" -ForegroundColor Gray
Write-Host "  Зупинити:            docker-compose -f $composeFile down" -ForegroundColor Gray
Write-Host "  Перезапустити:       docker-compose -f $composeFile restart" -ForegroundColor Gray
Write-Host "  Зайти в контейнер:   docker exec -it phoenix-web3-workspace bash" -ForegroundColor Gray
Write-Host ""
Write-Host "🔥 Готово! Контейнер працює!" -ForegroundColor Green

# Made with Bob
