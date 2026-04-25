# 🔥 FerunikX - Безсмертний контейнер для Web 3.0

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Docker](https://img.shields.io/badge/Docker-Ready-blue.svg)](https://www.docker.com/)
[![Web3](https://img.shields.io/badge/Web3-Enabled-green.svg)](https://web3.foundation/)
[![IPFS](https://img.shields.io/badge/IPFS-Integrated-orange.svg)](https://ipfs.io/)

> *"Як Фенікс відроджується з попелу, так і FerunikX відроджується з snapshot'у"*

**FerunikX** - революційна платформа "безсмертних контейнерів", яка поєднує Docker, Web 3.0 та AI для створення самовідновлюваних, портативних та децентралізованих робочих середовищ.

[🚀 Quick Start](#-quick-start) | [📖 Documentation](#-documentation) | [🌐 Web3 Features](#-web3-features) | [🤝 Contributing](#-contributing)

---

## ✨ Ключові особливості

- 🔥 **Автоматичне відродження** - Бекапи кожні 30 хвилин та відновлення з точного місця зупинки
- 🌐 **Web 3.0 інтеграція** - IPFS, Blockchain верифікація, ENS домени та NFT snapshot-и
- 📦 **Портативність** - Легке перенесення між Colab ↔ AWS ↔ GCP ↔ Локально
- 🔒 **Децентралізація** - Дані живуть у мережі IPFS, не залежно від центральних серверів
- ⚡ **Автоматизація** - Повний цикл від розробки до деплою одним скриптом
- 💾 **Інкрементальне зберігання** - Економія до 58% місця завдяки шаровій архітектурі
- 🤖 **AI інтеграція** - OpenClaw Assistant для інтелектуальної допомоги

---

## 🚀 Quick Start

### Варіант 1: Docker Compose (Рекомендовано)

```bash
# Клонувати репозиторій
git clone https://github.com/xsilofon-dev/FerunikX.git
cd FerunikX

# Налаштувати середовище
cp .env.example .env

# Запустити
./quick-start.sh
```

### Варіант 2: Google Colab

1. Відкрийте `colab-notebook-template.ipynb` у Google Colab
2. Запустіть всі комірки
3. FerunikX автоматично відновить ваш попередній стан

### Варіант 3: Web3 версія

```bash
docker-compose -f docker-compose-web3.yml up -d
```

**Доступ до сервісів:**
- 🔬 Jupyter Lab: http://localhost:8888 (token: `ferunikx2026`)
- 🌐 IPFS Gateway: http://localhost:8080
- 📊 TensorBoard: http://localhost:6007

---

## 📖 Documentation

### Основна документація
- [📘 README-FERUNIKX.md](README-FERUNIKX.md) - Повний огляд проекту
- [📙 FERUNIKX-COMPLETE-GUIDE.md](FERUNIKX-COMPLETE-GUIDE.md) - Детальний посібник (686 рядків)
- [📕 QUICK-START.md](QUICK-START.md) - Швидкий старт

### Web3 та технології
- [🌐 README-WEB3.md](README-WEB3.md) - Web3 інтеграція (754 рядки!)
- [💾 README-SNAPSHOT.md](README-SNAPSHOT.md) - Snapshot система
- [🔧 README-OPENCLAW.md](README-OPENCLAW.md) - AI Assistant

### Додаткові гайди
- [📋 FERUNIKX-PROJECT-PLAN.md](FERUNIKX-PROJECT-PLAN.md) - Повний план проекту
- [📤 GITHUB-PUBLICATION-PLAN.md](GITHUB-PUBLICATION-PLAN.md) - План публікації

---

## 🏗️ Архітектура

```
┌─────────────────────────────────────────────────────────────┐
│                    FERUNIKX ARCHITECTURE                     │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  🔥 Базовий образ (5GB)                                      │
│  ├─ Ubuntu 22.04                                            │
│  ├─ Python 3.10 + Jupyter                                   │
│  ├─ IPFS Kubo                                               │
│  └─ Web3 бібліотеки                                         │
│                                                              │
│  📦 Інкрементальні шари                                      │
│  ├─ Layer A: Дані сесії A (50GB)                           │
│  ├─ Layer B: Дані сесії B (30GB)                           │
│  └─ Layer C: Дані сесії C (20GB)                           │
│                                                              │
│  🌐 Web3 Stack (30GB)                                        │
│  ├─ IPFS Storage (15GB)                                     │
│  ├─ Ethereum Node (10GB)                                    │
│  └─ Smart Contracts (5GB)                                   │
│                                                              │
│  🤖 AI Stack (40-200GB)                                      │
│  ├─ OpenClaw Assistant (40GB)                               │
│  ├─ LLaMA моделі (50-100GB)                                 │
│  └─ Stable Diffusion (10GB)                                 │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

---

## 🌐 Web3 Features

### IPFS інтеграція
```python
from web3_manager import Web3Manager

web3 = Web3Manager()

# Завантаження на IPFS
result = web3.upload_to_ipfs("./my-file.pdf")
print(f"CID: {result['cid']}")
print(f"Gateway: {result['gateway_url']}")
```

### Blockchain верифікація
```python
# Збереження хешу в blockchain
tx_hash = web3.save_state_hash_to_blockchain(
    snapshot_hash,
    {"filename": "ferunikx_latest.tar.gz"}
)
```

### NFT створення
```python
# Mint NFT для snapshot
token_id = web3.mint_snapshot_nft(
    recipient="0xYourAddress",
    metadata_uri=f"ipfs://{metadata_cid}"
)
```

### ENS домени
```python
# Реєстрація .eth домену
web3.register_ens_domain(
    domain_name="mysite",
    ipfs_cid="QmYourCID..."
)
```

---

## 💻 Use Cases

### 1. ML/AI дослідження
- Тренування на Colab (безкоштовно 12 годин)
- Автоматичний snapshot при відключенні
- Продовження на локальному сервері
- Фінальне тренування на AWS з GPU

### 2. Web3 хостинг
- Деплой сайтів на IPFS
- Реєстрація .eth доменів
- Blockchain верифікація контенту
- Незнищенний хостинг

### 3. Міграція між платформами
- Colab → AWS → GCP → Локально
- Офлайн міграція через USB
- Автоматична синхронізація
- Верифікація цілісності

### 4. Наукові дослідження
- Відтворюваність експериментів
- Blockchain верифікація результатів
- Публікація через NFT
- Децентралізоване зберігання

---

## 🛠️ Компоненти проекту

### Python модулі
- `colab-persistent-setup.py` - Автоналаштування Colab
- `sync_manager.py` - Синхронізація між серверами
- `web3_manager.py` - Web3 інтеграція
- `data_manager.py` - Управління даними
- `model_manager.py` - Управління моделями
- `system_installer.py` - Встановлення систем

### Docker інфраструктура
- `Dockerfile` - Базовий образ
- `Dockerfile.web3` - Web3 образ
- `docker-compose.yml` - Базова оркестрація
- `docker-compose-web3.yml` - Web3 оркестрація

### Скрипти
- `docker-snapshot.sh` - Управління snapshot'ами
- `quick-start.sh` - Швидкий запуск
- `start-ferunikx.ps1` - Windows запуск
- `deploy-web3-site.ps1` - Web3 деплой

### Smart Contracts
- `PhoenixSnapshot.sol` - Snapshot верифікація
- `PhoenixNFT.sol` - NFT токенізація

---

## 📊 Порівняння

| Характеристика | Традиційний | FerunikX |
|----------------|-------------|----------|
| Відновлення стану | ❌ Ручне | ✅ Автоматичне |
| Міграція | 🐌 Години | ⚡ Хвилини |
| Верифікація | ❌ Немає | ✅ Blockchain |
| Децентралізація | ❌ Ні | ✅ IPFS |
| Портативність | ⚠️ Обмежена | ✅ Повна |
| Економія місця | ❌ Дублювання | ✅ 58% економії |

---

## 🤝 Contributing

Ми вітаємо внески від спільноти! 

### Як допомогти:
1. Fork репозиторій
2. Створіть feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit зміни (`git commit -m 'Add some AmazingFeature'`)
4. Push до branch (`git push origin feature/AmazingFeature`)
5. Відкрийте Pull Request

### Напрямки для внеску:
- 📝 Покращення документації
- 🐛 Виправлення багів
- ✨ Нові функції
- 🌐 Переклади
- 🧪 Тести

---

## 📜 License

Цей проект ліцензовано під MIT License - дивіться файл [LICENSE](LICENSE) для деталей.

---

## 🙏 Подяки

- [Docker](https://www.docker.com/) - Контейнеризація
- [IPFS](https://ipfs.io/) - Децентралізоване сховище
- [Ethereum](https://ethereum.org/) - Blockchain платформа
- [OpenZeppelin](https://openzeppelin.com/) - Smart Contracts
- [Jupyter](https://jupyter.org/) - Інтерактивне середовище

---

## 📞 Контакти

- 📂 GitHub: https://github.com/xsilofon-dev/FerunikX
- 📧 Issues: https://github.com/xsilofon-dev/FerunikX/issues

---

## ⭐ Star History

Якщо вам подобається проект, поставте зірку! ⭐

---

**🔥 FerunikX - Ваш контейнер тепер безсмертний!** 🚀

*"Як Фенікс відроджується з попелу, так і FerunikX відроджується з snapshot'у"*