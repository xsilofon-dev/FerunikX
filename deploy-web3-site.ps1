# FerunikX - Швидкий деплой сайтів на Web3
# PowerShell скрипт для Windows

param(
    [Parameter(Position=0)]
    [string]$SitePath,
    
    [Parameter(Position=1)]
    [string]$SiteName,
    
    [switch]$Example,
    [switch]$List,
    [switch]$Help
)

$ErrorActionPreference = "Stop"

function Show-Banner {
    Write-Host ""
    Write-Host "=" -NoNewline -ForegroundColor Cyan
    Write-Host ("="*68) -ForegroundColor Cyan
    Write-Host "🌐 FerunikX - Деплой сайтів на Web3" -ForegroundColor Green
    Write-Host "=" -NoNewline -ForegroundColor Cyan
    Write-Host ("="*68) -ForegroundColor Cyan
    Write-Host ""
}

function Show-Help {
    Show-Banner
    Write-Host "Використання:" -ForegroundColor Yellow
    Write-Host "  .\deploy-web3-site.ps1 <шлях_до_сайту> [назва]"
    Write-Host ""
    Write-Host "Приклади:" -ForegroundColor Yellow
    Write-Host "  .\deploy-web3-site.ps1 .\my-website"
    Write-Host "  .\deploy-web3-site.ps1 .\my-website mysite"
    Write-Host "  .\deploy-web3-site.ps1 -Example"
    Write-Host "  .\deploy-web3-site.ps1 -List"
    Write-Host ""
    Write-Host "Опції:" -ForegroundColor Yellow
    Write-Host "  -Example    Створити приклад сайту-візитки"
    Write-Host "  -List       Показати історію деплоїв"
    Write-Host "  -Help       Показати цю довідку"
    Write-Host ""
    Write-Host "=" -NoNewline -ForegroundColor Cyan
    Write-Host ("="*68) -ForegroundColor Cyan
    Write-Host ""
}

function Test-IPFSRunning {
    try {
        $response = Invoke-WebRequest -Uri "http://localhost:5001/api/v0/id" -Method POST -TimeoutSec 2
        return $true
    } catch {
        return $false
    }
}

function Start-IPFSDaemon {
    Write-Host "🔄 Запуск IPFS daemon..." -ForegroundColor Yellow
    
    # Перевірка чи встановлено IPFS
    $ipfsPath = Get-Command ipfs -ErrorAction SilentlyContinue
    
    if (-not $ipfsPath) {
        Write-Host "❌ IPFS не встановлено!" -ForegroundColor Red
        Write-Host ""
        Write-Host "Встановіть IPFS:" -ForegroundColor Yellow
        Write-Host "1. Завантажте з https://dist.ipfs.tech/#kubo"
        Write-Host "2. Або через Chocolatey: choco install ipfs"
        Write-Host "3. Або через Docker: docker run -d -p 5001:5001 ipfs/kubo"
        Write-Host ""
        exit 1
    }
    
    # Запуск daemon в фоні
    Start-Process -FilePath "ipfs" -ArgumentList "daemon" -WindowStyle Hidden
    
    # Очікування запуску
    $maxAttempts = 10
    $attempt = 0
    
    while ($attempt -lt $maxAttempts) {
        Start-Sleep -Seconds 1
        if (Test-IPFSRunning) {
            Write-Host "✅ IPFS daemon запущено!" -ForegroundColor Green
            return $true
        }
        $attempt++
    }
    
    Write-Host "⚠️ Не вдалося запустити IPFS daemon" -ForegroundColor Yellow
    return $false
}

function Deploy-Website {
    param(
        [string]$Path,
        [string]$Name
    )
    
    Show-Banner
    
    # Перевірка IPFS
    if (-not (Test-IPFSRunning)) {
        Write-Host "⚠️ IPFS daemon не запущено" -ForegroundColor Yellow
        $response = Read-Host "Запустити IPFS daemon? (Y/n)"
        
        if ($response -ne "n" -and $response -ne "N") {
            if (-not (Start-IPFSDaemon)) {
                Write-Host "❌ Не вдалося запустити IPFS. Запустіть вручну: ipfs daemon" -ForegroundColor Red
                exit 1
            }
        } else {
            Write-Host "❌ IPFS потрібен для деплою. Запустіть: ipfs daemon" -ForegroundColor Red
            exit 1
        }
    }
    
    # Виклик Python скрипта
    Write-Host "🚀 Запуск деплою..." -ForegroundColor Cyan
    Write-Host ""
    
    if ($Name) {
        python deploy-website-web3.py $Path $Name
    } else {
        python deploy-website-web3.py $Path
    }
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "✅ Деплой завершено успішно!" -ForegroundColor Green
    } else {
        Write-Host ""
        Write-Host "❌ Помилка деплою" -ForegroundColor Red
    }
}

function Create-Example {
    Show-Banner
    Write-Host "📝 Створення прикладу сайту..." -ForegroundColor Cyan
    Write-Host ""
    
    python deploy-website-web3.py --example
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "✅ Приклад створено!" -ForegroundColor Green
        Write-Host ""
        Write-Host "💡 Тепер задеплойте його:" -ForegroundColor Yellow
        Write-Host "   .\deploy-web3-site.ps1 .\example-website mysite"
        Write-Host ""
    }
}

function Show-Deployments {
    Show-Banner
    python deploy-website-web3.py --list
}

# Головна логіка
if ($Help) {
    Show-Help
    exit 0
}

if ($Example) {
    Create-Example
    exit 0
}

if ($List) {
    Show-Deployments
    exit 0
}

if (-not $SitePath) {
    Show-Help
    exit 0
}

Deploy-Website -Path $SitePath -Name $SiteName

# Made with Bob
