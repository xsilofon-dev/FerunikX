# 📸 Phoenix Container - Snapshot System

## Проблема: Нестабільне сховище vs Стабільний образ

### ❌ Проблема з хмарним сховищем:
- Google Drive може бути недоступний
- S3 коштує гроші
- NFS може відключитися
- Синхронізація займає час
- Залежність від інтернету

### ✅ Рішення: Snapshot система
- **Повний snapshot контейнера** - весь стан в одному файлі
- **Portable** - можна перенести на USB, HDD, інший сервер
- **Автономний** - не потрібен інтернет
- **Швидкий** - відновлення за хвилини
- **Надійний** - один файл = весь стан

## 🎯 Концепція

```
┌─────────────────────────────────────────────────────┐
│  РОБОЧИЙ КОНТЕЙНЕР                                  │
│  ├─ Дані (120GB)                                    │
│  ├─ Моделі (60GB)                                   │
│  ├─ Web3 Stack (30GB)                                │
│  ├─ Assistant (40GB)                                 │
│  └─ Системні шари (50GB)                             │
└─────────────────────────────────────────────────────┘
                    ↓ SNAPSHOT
┌─────────────────────────────────────────────────────┐
│  SNAPSHOT ФАЙЛ (200-250GB compressed)               │
│  phoenix-container_20260421_120000.tar.gz           │
│  ├─ Всі дані та моделі                              │
│  ├─ Стан Web3 (IPFS/Chain)                          │
│  ├─ Docker image                                    │
│  └─ Метадані (Blockchain Hash)                      │
└─────────────────────────────────────────────────────┘
                    ↓ RESTORE
┌─────────────────────────────────────────────────────┐
│  ВІДНОВЛЕНИЙ КОНТЕЙНЕР (на іншому сервері)          │
│  🔥 Точна копія попереднього стану                  │
│  ✅ Продовження з того самого місця                 │
└─────────────────────────────────────────────────────┘
```

## 🚀 Використання

### Створення snapshot

```bash
# Створити snapshot поточного стану
chmod +x docker-snapshot.sh
./docker-snapshot.sh create

# Результат:
# ✅ Створено: phoenix-container_20260420_120000.tar.gz (156GB)
# ✅ Image: phoenix-container_20260420_120000_image.tar (5GB)
# ✅ Metadata: phoenix-container_20260420_120000_metadata.json
```

### Перегляд snapshots

```bash
./docker-snapshot.sh list

# Вивід:
# 📸 phoenix-container_20260420_120000
#   timestamp: 2026-04-20T12:00:00
#   hostname: colab-server-1
#   size_data: 156GB
#   size_image: 5GB
```

### Відновлення snapshot

```bash
# На тому ж або іншому сервері
./docker-snapshot.sh restore phoenix-container_20260420_120000

# Процес:
# 1. Зупинка поточного контейнера
# 2. Завантаження Docker image
# 3. Розпакування даних
# 4. Запуск контейнера
# 5. 🔥 Phoenix відродився!
```

### Експорт snapshot (для переносу)

```bash
# Експорт на USB/HDD
./docker-snapshot.sh export phoenix-container_20260420_120000 /mnt/usb

# Експорт на інший сервер через scp
./docker-snapshot.sh export phoenix-container_20260420_120000 /tmp
scp /tmp/phoenix-container_20260420_120000* user@server:/snapshots/
```

### Імпорт snapshot (на новому сервері)

```bash
# На новому сервері
./docker-snapshot.sh import /mnt/usb

# Або з мережі
scp user@old-server:/snapshots/phoenix-container_20260420_120000* ./snapshots/
./docker-snapshot.sh import ./snapshots
```

## 📦 Структура snapshot

```
snapshots/
├── phoenix-container_20260420_120000.tar.gz      # Дані (156GB)
│   ├── data/                                     # Ваші дані
│   ├── models/                                   # Моделі
│   ├── backups/                                  # Бекапи
│   ├── config/                                   # Конфігурація
│   ├── logs/                                     # Логи
│   └── notebooks/                                # Ноутбуки
│
├── phoenix-container_20260420_120000_image.tar   # Docker image (5GB)
│
└── phoenix-container_20260420_120000_metadata.json  # Метадані
    {
      "snapshot_name": "phoenix-container_20260420_120000",
      "timestamp": "20260420_120000",
      "hostname": "colab-server-1",
      "size_data": "156GB",
      "size_image": "5GB"
    }
```

## 🔄 Workflow міграції

### Сценарій 1: Colab → Локальний сервер

```bash
# На Colab (через термінал)
./docker-snapshot.sh create
./docker-snapshot.sh export phoenix-container_20260420_120000 /content/drive/MyDrive/snapshots

# На локальному сервері
# Завантажити з Google Drive
./docker-snapshot.sh import ~/Downloads/snapshots
./docker-snapshot.sh restore phoenix-container_20260420_120000
```

### Сценарій 2: Локальний → AWS

```bash
# Локально
./docker-snapshot.sh create
./docker-snapshot.sh export phoenix-container_20260420_120000 /tmp

# Завантажити на S3
aws s3 cp /tmp/phoenix-container_20260420_120000.tar.gz s3://my-bucket/snapshots/

# На AWS EC2
aws s3 cp s3://my-bucket/snapshots/phoenix-container_20260420_120000.tar.gz ./snapshots/
./docker-snapshot.sh import ./snapshots
./docker-snapshot.sh restore phoenix-container_20260420_120000
```

### Сценарій 3: USB перенос (без інтернету)

```bash
# Сервер A
./docker-snapshot.sh create
./docker-snapshot.sh export phoenix-container_20260420_120000 /mnt/usb

# Відключити USB, підключити до Сервера B
# Сервер B
./docker-snapshot.sh import /mnt/usb
./docker-snapshot.sh restore phoenix-container_20260420_120000
```

## ⚡ Оптимізація розміру

### Компресія

```bash
# Snapshot автоматично використовує gzip компресію
# Типові коефіцієнти стиснення:
# - Текстові дані: 10:1
# - Моделі (weights): 2:1
# - Зображення: 1.2:1
# - Відео: 1.1:1
```

### Інкрементальні snapshot (TODO)

```bash
# Майбутня функція
./docker-snapshot.sh create --incremental
# Зберігає тільки зміни з попереднього snapshot
```

### Вибіркові snapshot

```bash
# Створити snapshot тільки критичних даних
tar -czf snapshot_critical.tar.gz \
    models/ \
    config/ \
    backups/session_state.pkl
```

## 🎯 Переваги snapshot системи

### ✅ Автономність
- Не залежить від хмарних сервісів
- Працює без інтернету
- Повний контроль над даними

### ✅ Швидкість
- Відновлення за 5-10 хвилин
- Немає синхронізації
- Локальні операції

### ✅ Надійність
- Один файл = весь стан
- Немає часткових синхронізацій
- Легко перевірити цілісність

### ✅ Портативність
- USB флешка
- Зовнішній HDD
- Мережеве сховище
- Cloud storage (опціонально)

### ✅ Версіонування
- Множинні snapshot
- Відкат до будь-якої версії
- Історія змін

## 📊 Порівняння підходів

| Характеристика | Хмарне сховище | Snapshot система |
|----------------|----------------|------------------|
| Інтернет | ✅ Потрібен | ❌ Не потрібен |
| Швидкість | 🐌 Повільно | ⚡ Швидко |
| Надійність | ⚠️ Залежить від сервісу | ✅ Повний контроль |
| Вартість | 💰 Платно (S3, Drive Pro) | 💾 Тільки диск |
| Складність | 🔧 Налаштування API | 🎯 Одна команда |
| Портативність | 🌐 Тільки онлайн | 💾 Будь-де |

## 🔥 Комбінований підхід (найкраще)

```bash
# 1. Регулярні автобекапи на хмару (для безпеки)
# Кожні 30 хв через sync-manager.py

# 2. Snapshot перед міграцією (для швидкості)
./docker-snapshot.sh create

# 3. Експорт snapshot на USB (для автономності)
./docker-snapshot.sh export latest /mnt/usb

# Результат:
# ✅ Безпека - дані в хмарі
# ✅ Швидкість - snapshot для міграції
# ✅ Автономність - копія на USB
```

## 🛠️ Автоматизація

### Cron job для автоматичних snapshot

```bash
# Додати в crontab
# Щоденний snapshot о 2:00
0 2 * * * /path/to/docker-snapshot.sh create

# Щотижневий експорт на USB
0 3 * * 0 /path/to/docker-snapshot.sh export latest /mnt/usb
```

### Скрипт очищення старих snapshot

```bash
# Зберігати тільки останні 5 snapshot
cd snapshots
ls -t phoenix-container_*.tar.gz | tail -n +6 | xargs rm -f
```

## 💡 Рекомендації

1. **Створюйте snapshot перед кожною міграцією**
2. **Зберігайте snapshot на окремому диску**
3. **Тестуйте відновлення періодично**
4. **Використовуйте описові назви** (додайте мітки)
5. **Комбінуйте з хмарним бекапом** для безпеки

## 🎓 Висновок

**Snapshot система = стабільний образ на 200GB**

- 📸 Один файл містить весь стан
- 🔥 Швидке відродження на будь-якому сервері
- 💾 Не залежить від нестабільного сховища
- ⚡ Відновлення за хвилини, не години
- 🎯 Точне продовження з місця зупинки

**Ваш Phoenix тепер справді безсмертний!** 🔥