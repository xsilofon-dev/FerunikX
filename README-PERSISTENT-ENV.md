# 🚀 Persistent Environment для Google Colab та Docker

Повністю автоматизоване середовище з можливістю міграції між платформами, автоматичним бекапом та відновленням стану.

## 📋 Зміст

- [Особливості](#особливості)
- [Швидкий старт для Colab](#швидкий-старт-для-colab)
- [Швидкий старт для Docker](#швидкий-старт-для-docker)
- [Міграція між платформами](#міграція-між-платформами)
- [Структура проекту](#структура-проекту)
- [Використання](#використання)

## ✨ Особливості

- ✅ **Автоматичне відновлення стану** - продовжуйте роботу з того місця, де зупинились
- ✅ **Автоматичний бекап** - кожні 30 хвилин (налаштовується)
- ✅ **Синхронізація з Git** - автоматичне клонування та оновлення репозиторіїв
- ✅ **Portable** - працює на Colab, Kaggle, локально з Docker
- ✅ **Збереження середовища** - всі пакети та налаштування зберігаються
- ✅ **Версіонування бекапів** - зберігає останні N бекапів

## 🚀 Швидкий старт для Colab

### 1. Завантажте файли до Google Drive

```
MyDrive/
└── my_project/
    ├── colab-persistent-setup.py
    └── colab-notebook-template.ipynb
```

### 2. Відкрийте ноутбук у Colab

1. Перейдіть до Google Drive
2. Відкрийте `colab-notebook-template.ipynb` через Google Colab
3. Запустіть комірки по черзі

### 3. Налаштуйте конфігурацію

```python
config = {
    "git_repo": "https://github.com/username/repo.git",
    "git_token": "ghp_your_token_here",  # Опціонально
    "auto_backup_interval": 30
}
```

### 4. Почніть роботу!

Ваше середовище автоматично:
- Змонтує Google Drive
- Відновить попередній стан
- Встановить всі пакети
- Налаштує автобекап

## 🐳 Швидкий старт для Docker

### 1. Клонуйте репозиторій

```bash
git clone https://github.com/username/persistent-env.git
cd persistent-env
```

### 2. Налаштуйте змінні середовища

```bash
cp .env.example .env
# Відредагуйте .env файл
```

### 3. Запустіть контейнер

```bash
# Варіант 1: Docker Compose (рекомендовано)
docker-compose up -d

# Варіант 2: Docker напряму
docker build -t persistent-env .
docker run -d \
  -p 8888:8888 \
  -v $(pwd)/data:/data \
  -v $(pwd)/models:/models \
  -v $(pwd)/backups:/backups \
  --name persistent-workspace \
  persistent-env
```

### 4. Відкрийте Jupyter Lab

```
http://localhost:8888
Token: docker (або ваш з .env)
```

## 🔄 Міграція між платформами

### З Colab на локальний Docker

1. **Завантажте дані з Google Drive:**
```bash
# Використовуйте rclone або Google Drive Desktop
rclone copy gdrive:my_project ./
```

2. **Запустіть Docker контейнер:**
```bash
docker-compose up -d
```

3. **Відновіть стан:**
```python
from colab_persistent_setup import PersistentColabEnvironment
env = PersistentColabEnvironment()
state = env.load_state()
```

### З Docker на Colab

1. **Завантажте бекапи на Google Drive**
2. **Відкрийте Colab ноутбук**
3. **Запустіть ініціалізацію** - стан автоматично відновиться

### З Colab на Kaggle

1. **Завантажте бекапи як Kaggle Dataset**
2. **Адаптуйте шляхи:**
```python
env = PersistentColabEnvironment(project_name="my_project")
env.drive_path = "/kaggle/input/my-project"
```

## 📁 Структура проекту

```
my_project/
├── data/                    # Ваші дані
├── models/                  # Збережені моделі
├── backups/                 # Автоматичні бекапи
│   ├── backup_20260420_120000.tar.gz
│   ├── state_20260420_120000.pkl
│   └── ...
├── config/                  # Конфігураційні файли
│   └── config.json
├── logs/                    # Логи тренування
├── notebooks/               # Jupyter ноутбуки
├── colab-persistent-setup.py
├── requirements.txt
└── session_state.pkl       # Поточний стан
```

## 💻 Використання

### Збереження стану

```python
# Збереження змінних
env.save_state({
    'model': model.state_dict(),
    'optimizer': optimizer.state_dict(),
    'epoch': current_epoch,
    'data': processed_data,
    'custom_var': your_variable
})
```

### Завантаження стану

```python
# Відновлення змінних
state = env.load_state()
model.load_state_dict(state['model'])
optimizer.load_state_dict(state['optimizer'])
current_epoch = state['epoch']
```

### Створення бекапу

```python
# Повний бекап всіх файлів
env.create_backup()

# Очищення старих бекапів
env.cleanup_old_backups(keep_last=5)
```

### Збереження requirements

```python
# Автоматичне збереження встановлених пакетів
env.save_requirements()
```

### Робота з Git

```python
# Налаштування Git репозиторію
env.setup_git(
    repo_url="https://github.com/username/repo.git",
    token="your_token"
)
```

## 🔧 Налаштування

### Автобекап

```python
# Налаштування інтервалу автобекапу (хвилини)
env.auto_backup(interval_minutes=30)
```

### Конфігурація

```python
# Збереження конфігурації
env.save_config({
    "model_name": "bert-base",
    "learning_rate": 0.001,
    "batch_size": 32
})

# Завантаження конфігурації
config = env.load_config()
```

## 📊 Приклад повного workflow

```python
# 1. Ініціалізація
from colab_persistent_setup import PersistentColabEnvironment
env = PersistentColabEnvironment(project_name="my_ai_project")

config = {
    "git_repo": "https://github.com/username/repo.git",
    "auto_backup_interval": 30
}

state, config = env.initialize(config)

# 2. Відновлення попереднього стану
if state:
    model.load_state_dict(state['model'])
    current_epoch = state['epoch']
else:
    current_epoch = 0

# 3. Тренування
for epoch in range(current_epoch, total_epochs):
    # Ваш код тренування
    loss = train_epoch(model, data)
    
    # Збереження кожні 5 епох
    if (epoch + 1) % 5 == 0:
        env.save_state({
            'model': model.state_dict(),
            'epoch': epoch + 1,
            'loss': loss
        })

# 4. Фінальний бекап
env.create_backup()
```

## 🌐 Підтримувані платформи

- ✅ Google Colab (Free, Pro, Pro+)
- ✅ Kaggle Notebooks
- ✅ Docker (локально)
- ✅ AWS SageMaker
- ✅ Google Cloud Vertex AI
- ✅ Paperspace Gradient

## 🔒 Безпека

- Не зберігайте токени в коді
- Використовуйте `.env` файли
- Додайте `.env` до `.gitignore`
- Використовуйте GitHub Secrets для CI/CD

## 📝 Ліцензія

MIT License

## 🤝 Внесок

Pull requests вітаються! Для великих змін спочатку відкрийте issue.

## 📧 Контакти

- GitHub: [@username](https://github.com/username)
- Email: your.email@example.com

---

**Зроблено з ❤️ для Data Scientists та ML Engineers**