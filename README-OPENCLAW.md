# Інструкція з встановлення OpenClaw

## Поточний статус
- ✅ Node.js v22.12.0 встановлено
- ⚠️ Потрібна версія: Node.js >= v22.14.0
- ✅ OpenClaw встановлено глобально через npm

## Крок 1: Оновлення Node.js

### Варіант А: Використання скрипта (НАЙПРОСТІШИЙ!)
Відкрийте PowerShell **від імені адміністратора** в цій папці і виконайте:
```powershell
.\update-nodejs.ps1
```
Скрипт автоматично спробує:
1. winget (вбудований в Windows)
2. Завантаження .msi файлу
3. Автоматичне встановлення

### Варіант Б: Через winget (якщо є Windows 10/11)
```powershell
winget install --id OpenJS.NodeJS.LTS --version 22.14.0
```

### Варіант В: Завантаження вручну (100% працює!)
1. Відкрийте браузер
2. Перейдіть: https://nodejs.org/dist/v22.14.0/node-v22.14.0-x64.msi
3. Збережіть файл
4. Двічі клацніть на файлі
5. Натисніть "Next" → "Next" → "Install"
6. Перезапустіть PowerShell

## Крок 2: Перевірка версії
```powershell
node --version
```
Має показати: v22.14.0 або вище

## Крок 3: Запуск OpenClaw

### Варіант А: Використання скрипта
```powershell
.\run-openclaw.ps1
```

### Варіант Б: Вручну
```powershell
openclaw
```

## Діагностика
Якщо виникають проблеми:
```powershell
openclaw doctor
```

## Важливо!
- Після оновлення Node.js обов'язково перезапустіть PowerShell
- Всі команди виконуйте від імені адміністратора
- Якщо Chocolatey не працює, використовуйте варіант В (завантаження .msi)

## Підтримка
OpenClaw GitHub: https://github.com/pjasicek/OpenClaw
Node.js: https://nodejs.org/