# 🚀 FerunikX - Швидкий старт

## 📋 Передумови

- ✅ Docker Desktop встановлено
- ✅ 10GB+ вільного місця на диску
- ✅ Інтернет з'єднання

## 🎯 Варіант 1: Автоматичний запуск (РЕКОМЕНДОВАНО)

### Windows (PowerShell)

```powershell
# Запустіть PowerShell від імені адміністратора
.\start-ferunikx.ps1
```

### Linux/Mac (Bash)

```bash
# Надайте права на виконання
chmod +x start-ferunikx.sh

# Запустіть скрипт
./start-ferunikx.sh
```

Скрипт автоматично:
1. ✅ Перевірить Docker
2. ✅ Створить необхідні директорії
3. ✅ Створить .env файл
4. ✅ Запропонує обрати версію (базова або Web3)
5. ✅ Побудує Docker образ
6. ✅ Запустить контейнер
7. ✅ Покаже інформацію про доступ

## 🎯 Варіант 2: Ручний запуск

### Крок 1: Створення .env файлу

```bash
# Скопіюйте приклад
cp .env.example .env

# Відредагуйте .env (опціонально)
nano .env  # або будь-який інший редактор
```

### Крок 2: Створення директорій

```bash
mkdir -p data models backups config notebooks logs blockchain ipfs-storage smart-contracts nft-assets
```

### Крок 3: Запуск базової версії

```bash
# Побудова образу
docker-compose build

# Запуск контейнера
docker-compose up -d

# Перевірка статусу
docker-compose ps
```

### Крок 4: Запуск Web3 версії

```bash
# Побудова образу
docker-compose -f docker-compose-web3.yml build

# Запуск контейнера
docker-compose -f docker-compose-web3.yml up -d

# Перевірка статусу
docker-compose -f docker-compose-web3.yml ps
```

## 🌐 Доступ до сервісів

### Базова версія

- **Jupyter Lab**: http://localhost:8888
  - Token: `ferunikx2026`
- **TensorBoard**: http://localhost:6007

### Web3 версія

- **Jupyter Lab**: http://localhost:8888
  - Token: `ferunikx2026`
- **IPFS Gateway**: http://localhost:8080
- **IPFS API**: http://localhost:5001
- **Ganache (Local Blockchain)**: http://localhost:8545
- **TensorBoard**: http://localhost:6007

## 📝 Корисні команди

### Перегляд логів

```bash
# Базова версія
docker-compose logs -f

# Web3 версія
docker-compose -f docker-compose-web3.yml logs -f
```

### Зупинка контейнера

```bash
# Базова версія
docker-compose down

# Web3 версія
docker-compose -f docker-compose-web3.yml down
```

### Перезапуск контейнера

```bash
# Базова версія
docker-compose restart

# Web3 версія
docker-compose -f docker-compose-web3.yml restart
```

### Вхід в контейнер

```bash
# Базова версія
docker exec -it persistent-workspace bash

# Web3 версія
docker exec -it phoenix-web3-workspace bash
```

### Створення snapshot

```bash
# Запустіть скрипт snapshot
./docker-snapshot.sh create

# Або вручну
docker commit persistent-workspace ferunikx-snapshot:latest
```

### Відновлення snapshot

```bash
./docker-snapshot.sh restore snapshot_name.tar.gz
```

## 🔧 Troubleshooting

### Проблема: Docker не запускається

**Рішення:**
1. Перевірте, чи запущений Docker Desktop
2. Перезапустіть Docker Desktop
3. Перевірте системні вимоги

### Проблема: Порт вже зайнятий

**Рішення:**
```bash
# Знайдіть процес, що використовує порт
netstat -ano | findstr :8888  # Windows
lsof -i :8888                 # Linux/Mac

# Зупиніть процес або змініть порт в docker-compose.yml
```

### Проблема: Недостатньо місця на диску

**Рішення:**
```bash
# Очистіть старі Docker образи
docker system prune -a

# Видаліть невикористовувані volumes
docker volume prune
```

### Проблема: Повільна побудова образу

**Рішення:**
- Перевірте інтернет з'єднання
- Використовуйте Docker BuildKit:
  ```bash
  DOCKER_BUILDKIT=1 docker-compose build
  ```

## 📚 Наступні кроки

1. **Відкрийте Jupyter Lab**: http://localhost:8888
2. **Створіть новий notebook**
3. **Почніть працювати з даними**
4. **Створіть перший snapshot**: `./docker-snapshot.sh create`

## 🔗 Додаткова документація

- [README-FERUNIKX.md](README-FERUNIKX.md) - Повна документація
- [README-WEB3.md](README-WEB3.md) - Web3 інтеграція
- [README-SNAPSHOT.md](README-SNAPSHOT.md) - Snapshot система
- [FERUNIKX-COMPLETE-GUIDE.md](FERUNIKX-COMPLETE-GUIDE.md) - Повний посібник

## 💬 Підтримка

Якщо виникли проблеми:
1. Перевірте [Troubleshooting](#troubleshooting)
2. Перегляньте логи: `docker-compose logs -f`
3. Створіть issue на GitHub

---

**🔥 Готово! Ласкаво просимо до FerunikX!**