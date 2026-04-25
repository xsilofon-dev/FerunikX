# Встановлення IPFS на Windows
$ErrorActionPreference = "Stop"

Write-Host "📦 Встановлення IPFS Kubo..." -ForegroundColor Cyan

# Версія
$version = "v0.24.0"
$arch = "windows-amd64"
$filename = "kubo_${version}_${arch}.zip"
$url = "https://dist.ipfs.tech/kubo/$version/$filename"

# Завантаження
Write-Host "⬇️ Завантаження $filename..." -ForegroundColor Yellow
$tempDir = "$env:TEMP\ipfs-install"
New-Item -ItemType Directory -Force -Path $tempDir | Out-Null
$zipPath = "$tempDir\$filename"

Invoke-WebRequest -Uri $url -OutFile $zipPath

# Розпакування
Write-Host "📂 Розпакування..." -ForegroundColor Yellow
Expand-Archive -Path $zipPath -DestinationPath $tempDir -Force

# Встановлення
$installDir = "$env:ProgramFiles\IPFS"
Write-Host "📁 Встановлення в $installDir..." -ForegroundColor Yellow

if (Test-Path $installDir) {
    Remove-Item -Path $installDir -Recurse -Force
}

New-Item -ItemType Directory -Force -Path $installDir | Out-Null
Copy-Item -Path "$tempDir\kubo\*" -Destination $installDir -Recurse -Force

# Додавання в PATH
$currentPath = [Environment]::GetEnvironmentVariable("Path", "Machine")
if ($currentPath -notlike "*$installDir*") {
    Write-Host "🔧 Додавання в PATH..." -ForegroundColor Yellow
    [Environment]::SetEnvironmentVariable(
        "Path",
        "$currentPath;$installDir",
        "Machine"
    )
    $env:Path = "$env:Path;$installDir"
}

# Очищення
Remove-Item -Path $tempDir -Recurse -Force

# Перевірка
Write-Host "`n✅ IPFS встановлено!" -ForegroundColor Green
& "$installDir\ipfs.exe" version

Write-Host "`n📝 Ініціалізація..." -ForegroundColor Yellow
& "$installDir\ipfs.exe" init

Write-Host "`n🚀 Запуск:" -ForegroundColor Cyan
Write-Host "   ipfs daemon" -ForegroundColor White
Write-Host "`n💡 Перезапустіть PowerShell для оновлення PATH" -ForegroundColor Yellow

# Made with Bob
