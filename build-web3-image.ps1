# Білд Docker образу з Web3 хостингом
# FerunikX Web3 Stack

param(
    [string]$Tag = "ferunikx-web3:latest",
    [switch]$NoBuildCache,
    [switch]$Push
)

Write-Host ""
Write-Host "=" -NoNewline -ForegroundColor Cyan
Write-Host ("="*68) -ForegroundColor Cyan
Write-Host "🔥 FerunikX - Білд Web3 Docker образу" -ForegroundColor Green
Write-Host "=" -NoNewline -ForegroundColor Cyan
Write-Host ("="*68) -ForegroundColor Cyan
Write-Host ""

# Перевірка Docker
try {
    docker --version | Out-Null
} catch {
    Write-Host "❌ Docker не встановлено!" -ForegroundColor Red
    exit 1
}

Write-Host "📦 Тег образу: $Tag" -ForegroundColor Yellow
Write-Host ""

# Білд команда
$buildArgs = @("build", "-f", "Dockerfile.web3", "-t", $Tag)

if ($NoBuildCache) {
    $buildArgs += "--no-cache"
    Write-Host "⚠️ Білд без кешу (повільніше)" -ForegroundColor Yellow
}

$buildArgs += "."

Write-Host "🔨 Початок білду..." -ForegroundColor Cyan
Write-Host ""

# Виконання білду
& docker $buildArgs

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "✅ Образ успішно зібрано!" -ForegroundColor Green
    Write-Host ""
    
    # Інформація про образ
    Write-Host "📊 Інформація про образ:" -ForegroundColor Yellow
    docker images $Tag
    
    Write-Host ""
    Write-Host "🚀 Запуск:" -ForegroundColor Yellow
    Write-Host "   docker-compose -f docker-compose-web3.yml up -d"
    Write-Host ""
    Write-Host "   або"
    Write-Host ""
    Write-Host "   docker run -d -p 8888:8888 -p 5001:5001 -p 8080:8080 $Tag"
    Write-Host ""
    
    if ($Push) {
        Write-Host "📤 Push образу..." -ForegroundColor Cyan
        docker push $Tag
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host "✅ Образ відправлено в registry!" -ForegroundColor Green
        } else {
            Write-Host "❌ Помилка push" -ForegroundColor Red
        }
    }
} else {
    Write-Host ""
    Write-Host "❌ Помилка білду!" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "=" -NoNewline -ForegroundColor Cyan
Write-Host ("="*68) -ForegroundColor Cyan
Write-Host ""

# Made with Bob
