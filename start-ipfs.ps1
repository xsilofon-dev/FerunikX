# Запуск IPFS daemon
$ipfsPath = "C:\Program Files\IPFS\ipfs.exe"

if (-not (Test-Path $ipfsPath)) {
    Write-Host "❌ IPFS не знайдено. Встановіть:" -ForegroundColor Red
    Write-Host "   .\install-ipfs-windows.ps1" -ForegroundColor Yellow
    exit 1
}

Write-Host "🚀 Запуск IPFS daemon..." -ForegroundColor Cyan
& $ipfsPath daemon

# Made with Bob
