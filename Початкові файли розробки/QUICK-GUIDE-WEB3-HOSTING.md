# 🌐 Швидкий гайд: Хостинг сайтів на Web3

## 🚀 Швидкий старт (5 хвилин)

### Крок 1: Запуск IPFS

```bash
# Запуск IPFS daemon
ipfs daemon

# Або через Docker
docker run -d --name ipfs-node \
  -p 4001:4001 -p 5001:5001 -p 8080:8080 \
  ipfs/kubo:latest
```

### Крок 2: Створення прикладу сайту

```bash
# Створити приклад візитки
python deploy-website-web3.py --example

# Результат: створено ./example-website/
```

### Крок 3: Деплой на Web3

```bash
# Задеплоїти сайт
python deploy-website-web3.py ./example-website mysite

# Результат:
# ✅ Сайт доступний на:
#    • https://ipfs.io/ipfs/QmXXX...
#    • https://mysite.eth.limo
```

---

## 📁 Структура вашого сайту

```
my-website/
├── index.html       # Головна сторінка (обов'язково!)
├── style.css        # Стилі
├── script.js        # JavaScript
├── images/          # Зображення
│   ├── logo.png
│   └── photo.jpg
└── pages/           # Додаткові сторінки
    ├── about.html
    └── contact.html
```

---

## 💡 Приклади використання

### 1. Проста візитка

```html
<!-- index.html -->
<!DOCTYPE html>
<html>
<head>
    <title>Моя візитка</title>
</head>
<body>
    <h1>Іван Петренко</h1>
    <p>Web3 Developer</p>
    <p>Email: ivan@example.com</p>
</body>
</html>
```

```bash
# Деплой
python deploy-website-web3.py ./my-card ivan
```

### 2. Портфоліо

```bash
# Створіть папку з вашим портфоліо
mkdir portfolio
cd portfolio

# Додайте файли
# - index.html
# - projects.html
# - contact.html
# - css/style.css
# - images/...

# Деплой
cd ..
python deploy-website-web3.py ./portfolio myportfolio
```

### 3. React/Vue/Angular додаток

```bash
# 1. Білд вашого додатку
cd my-react-app
npm run build

# 2. Деплой
cd ..
python deploy-website-web3.py ./my-react-app/build mydapp
```

### 4. WordPress сайт (статичний експорт)

```bash
# 1. Експорт WordPress сайту
wget --mirror --convert-links http://your-wordpress-site.com

# 2. Деплой
python deploy-website-web3.py ./your-wordpress-site.com mywordpress
```

---

## 🔗 Доступ до вашого сайту

Після деплою ваш сайт доступний через:

### 1. IPFS Gateways (миттєво)
- `https://ipfs.io/ipfs/QmYourCID...`
- `https://cloudflare-ipfs.com/ipfs/QmYourCID...`
- `https://gateway.pinata.cloud/ipfs/QmYourCID...`

### 2. ENS Domains (потребує реєстрації)
- `https://yoursite.eth.limo`
- `https://yoursite.eth.link`

### 3. Власний домен (через DNS)
```
# Додайте TXT запис в DNS:
_dnslink.yourdomain.com TXT "dnslink=/ipfs/QmYourCID..."

# Тепер доступно на:
https://yourdomain.com
```

---

## 📊 Перегляд історії деплоїв

```bash
# Показати всі деплої
python deploy-website-web3.py --list

# Результат:
# 📋 ІСТОРІЯ ДЕПЛОЇВ
# 1. mysite
#    📅 Дата: 2026-04-23T16:30:00
#    📦 CID: QmXXX...
#    🌐 URL: https://mysite.eth.limo
#    📊 Розмір: 2.5 MB
```

---

## 🔐 Безпека та надійність

### 1. Pinning (закріплення контенту)

Щоб ваш сайт був завжди доступний, закріпіть його на pinning сервісах:

#### Pinata (безкоштовно до 1GB)
```bash
# Зареєструйтесь на pinata.cloud
# Отримайте API ключі

# Закріпіть ваш CID
curl -X POST "https://api.pinata.cloud/pinning/pinByHash" \
  -H "pinata_api_key: YOUR_KEY" \
  -H "pinata_secret_api_key: YOUR_SECRET" \
  -H "Content-Type: application/json" \
  -d '{"hashToPin": "QmYourCID..."}'
```

#### Web3.Storage (безкоштовно)
```bash
# Зареєструйтесь на web3.storage
# Використовуйте їх CLI або API
```

### 2. Резервні копії

```bash
# Збережіть CID вашого сайту
echo "QmYourCID..." > site-cid.txt

# Завжди можна відновити з IPFS
ipfs get QmYourCID... -o ./restored-site
```

---

## 🎨 Шаблони сайтів

### Візитка
```bash
python deploy-website-web3.py --example
# Створює готову візитку в ./example-website/
```

### Лендінг
```html
<!-- Мінімальний лендінг -->
<!DOCTYPE html>
<html>
<head>
    <title>Мій продукт</title>
    <style>
        body { font-family: Arial; text-align: center; padding: 50px; }
        .hero { font-size: 3em; margin: 50px 0; }
        .cta { background: #007bff; color: white; padding: 20px 40px; 
               border: none; font-size: 1.2em; cursor: pointer; }
    </style>
</head>
<body>
    <div class="hero">🚀 Мій крутий продукт</div>
    <p>Опис продукту...</p>
    <button class="cta">Купити зараз</button>
</body>
</html>
```

---

## 🛠️ Troubleshooting

### Проблема: IPFS не підключається
```bash
# Перевірте статус
ipfs id

# Якщо не працює, перезапустіть
ipfs shutdown
ipfs daemon
```

### Проблема: Сайт не відкривається
```bash
# Перевірте CID
ipfs cat QmYourCID.../index.html

# Спробуйте інший gateway
https://dweb.link/ipfs/QmYourCID...
```

### Проблема: Повільне завантаження
```bash
# Закріпіть на кількох pinning сервісах
# Використовуйте CDN gateway (Cloudflare)
```

---

## 💰 Вартість

### IPFS (безкоштовно)
- ✅ Завантаження: безкоштовно
- ✅ Зберігання: безкоштовно (якщо ви запускаєте ноду)
- ✅ Bandwidth: безкоштовно

### Pinning сервіси
- **Pinata**: безкоштовно до 1GB
- **Web3.Storage**: безкоштовно
- **Filebase**: $5.99/місяць за 1TB

### ENS домени
- Реєстрація: ~$5-50/рік (залежить від назви)
- Gas fees: ~$10-50 (одноразово)

---

## 📚 Додаткові ресурси

### Документація
- [IPFS Docs](https://docs.ipfs.tech/)
- [ENS Docs](https://docs.ens.domains/)
- [Web3.Storage](https://web3.storage/docs/)

### Інструменти
- [Fleek](https://fleek.co/) - CI/CD для Web3
- [Spheron](https://spheron.network/) - Хостинг платформа
- [IPFS Desktop](https://docs.ipfs.tech/install/ipfs-desktop/) - GUI для IPFS

### Приклади
- [IPFS Examples](https://github.com/ipfs-examples)
- [ENS Examples](https://github.com/ensdomains/ens-app-v3)

---

## 🎯 Наступні кроки

1. ✅ Створіть свій перший сайт
2. ✅ Задеплойте на IPFS
3. ✅ Закріпіть на Pinata
4. ⬜ Зареєструйте ENS домен
5. ⬜ Налаштуйте власний домен
6. ⬜ Додайте CI/CD автоматизацію

---

## 💬 Підтримка

Якщо виникли питання:
1. Перевірте [Troubleshooting](#troubleshooting)
2. Подивіться [документацію IPFS](https://docs.ipfs.tech/)
3. Запитайте в [IPFS Discord](https://discord.gg/ipfs)

---

**Створено за допомогою FerunikX Web3 Stack** 🔥

*Децентралізоване майбутнє вже тут!*