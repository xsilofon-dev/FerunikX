# 🔥 FerunikX - Безсмертний контейнер для Web 3.0

## 📋 Зміст
1. [Що таке FerunikX](#що-таке-ferunikx)
2. [Ключові особливості](#ключові-особливості)
3. [Швидкий старт](#швидкий-старт)
4. [Архітектура системи](#архітектура-системи)
5. [Встановлення](#встановлення)
6. [Використання](#використання)
7. [🌐 Use Case: Хостинг Web 3.0 сайтів](#-use-case-хостинг-web-30-сайтів)
8. [🔧 Встановлення систем в контейнер](#-встановлення-систем-в-контейнер)
9. [💾 Робота з великими образами (200GB+)](#-робота-з-великими-образами-200gb)
10. [🔄 Міграція між платформами](#-міграція-між-платформами)
11. [🔧 Troubleshooting](#-troubleshooting)
12. [📖 Детальна документація](#-детальна-документація)

---

## 🎯 Що таке FerunikX
**FerunikX** (від "Фенікс" + "X" для Web 3.0) — це революційна система контейнеризації, яка забезпечує "цифрову безсмертність" ваших проектів. Вона автоматично зберігає стан, дозволяє мігрувати між будь-якими хмарами (Colab, AWS, локальні сервери) та інтегрується з децентралізованими технологіями Web 3.0.

Основна концепція — **Один контейнер = Все в одному**. Ви отримуєте Ubuntu Server з уже налаштованим стеком для ШІ, Web3 та автоматизації.

---

## ✨ Ключові особливості
- 🔥 **Автоматичне відродження**: Бекапи кожні 30 хвилин та відновлення з точного місця зупинки.
- 🌐 **Web 3.0 інтеграція**: IPFS, Blockchain верифікація, ENS домени та NFT snapshot-и.
- 📦 **Портативність**: Легке перенесення контейнера (300GB) навіть через USB-носії.
- 🔒 **Децентралізація**: Ваші дані живуть у мережі IPFS, не залежно від центральних серверів.
- ⚡ **Автоматизація**: Повний цикл від розробки до деплою одним скриптом.

---

## 🚀 Швидкий старт

### Варіант 1: Docker Compose (локально)
```bash
git clone https://github.com/username/ferunikx.git
cd ferunikx
cp .env.example .env
./quick-start.sh
```

### Варіант 2: Google Colab
Відкрийте `colab-notebook-template.ipynb` та запустіть ініціалізацію. FerunikX автоматично змонтує Drive та відновить ваш попередній стан.

### Варіант 3: Web3 версія
```bash
docker-compose -f docker-compose-web3.yml up -d
```

---

## 🏗️ Архітектура системи

### Діаграма компонентів
```mermaid
graph TB
    A[User] --> B[FerunikX Container]
    B --> C[Persistent Storage]
    B --> D[IPFS]
    B --> E[Blockchain]
    C --> F[Google Drive]
    C --> G[S3]
    C --> H[NFS]
```

### Життєвий цикл контейнера
```mermaid
sequenceDiagram
    participant U as User
    participant C as Container
    participant S as Storage
    participant I as IPFS
    
    U->>C: Start work
    C->>S: Auto backup (30 min)
    C->>I: Upload snapshot
    Note over C: Container dies
    U->>C: Restore
    C->>I: Download snapshot
    C->>U: Continue work
```

---

## 🌐 Use Case: Хостинг Web 3.0 сайтів
FerunikX дозволяє хостити сайти, які неможливо заблокувати.

**Чому це круто:**
- ✅ Сайт живе вічно на IPFS.
- ✅ Власний .eth домен через ENS.
- ✅ Верифікація контенту через блокчейн.

**Швидкий приклад:**
```bash
docker exec phoenix-web3-workspace python3 << EOF
from web3_manager import Web3Manager
web3 = Web3Manager()
result = web3.deploy_website_to_ipfs("./my-site")
web3.register_ens_domain("mysite", result['cid'])
print(f"Live at: https://mysite.eth.limo")
EOF
```

---

## 🔧 Встановлення систем в контейнер
FerunikX — це готова база для будь-яких сервісів. Ви можете встановити всередину:
- 🌐 CMS (WordPress, Ghost)
- 📁 Файлові системи (Nextcloud)
- 💬 Месенджери (Matrix)
- 🎮 Ігрові сервери

**WordPress на Web3:**
```bash
# Встановіть Apache/PHP/MySQL всередині контейнера
# А потім задеплойте статичну копію на IPFS
./system-installer.py install wordpress myblog
```

---

## 💾 Робота з великими образами (300GB)
Контейнер FerunikX оптимізований для роботи з великими моделями ШІ.

**Оптимізація:**
- **Інкрементальні бекапи**: Зберігаються тільки зміни, що економить до 70% місця.
- **Компресія (zstd)**: Швидке стиснення 300GB образу.
- **Chunked upload**: Завантаження на IPFS частинами для стабільності.

---

## 🔄 Міграція між платформами
### Сценарій: Colab → AWS
1. На Colab створіть snapshot: `./docker-snapshot.sh create`.
2. Завантажте на IPFS.
3. На AWS виконайте: `ipfs get QmXXX...` та `./docker-snapshot.sh restore`.

---

## 🔧 Troubleshooting
- **Контейнер не запускається**: Перевірте логи `docker-compose logs` та наявність вільного місця.
- **IPFS не підключається**: Перезапустіть daemon: `pkill ipfs && ipfs daemon &`.
- **Мало місця**: Очистіть Docker cache: `docker system prune -a`.

---

## 📖 Детальна документація
- 📘 [Повний посібник](FERUNIKX-COMPLETE-GUIDE.md) — детальна концепція.
- 📙 [Web3 інтеграція](README-WEB3.md) — IPFS, Blockchain, NFT.
- 📕 [Snapshot система](README-SNAPSHOT.md) — робота зі станами.

---
**🔥 FerunikX — Ваш контейнер тепер безсмертний!**
