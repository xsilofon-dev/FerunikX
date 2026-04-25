#!/bin/bash
set -e

echo "🚀 Запуск Persistent Environment Container"
echo "=========================================="

# Перевірка наявності volume для даних
if [ -d "/data" ]; then
    echo "✅ Data volume змонтовано: /data"
    ln -sf /data /workspace/data
else
    echo "⚠️ Data volume не знайдено. Використовуємо локальну директорію."
fi

# Перевірка наявності volume для моделей
if [ -d "/models" ]; then
    echo "✅ Models volume змонтовано: /models"
    ln -sf /models /workspace/models
else
    echo "⚠️ Models volume не знайдено. Використовуємо локальну директорію."
fi

# Перевірка наявності volume для бекапів
if [ -d "/backups" ]; then
    echo "✅ Backups volume змонтовано: /backups"
    ln -sf /backups /workspace/backups
else
    echo "⚠️ Backups volume не знайдено. Використовуємо локальну директорію."
fi

# Відновлення Git репозиторію якщо є
if [ ! -z "$GIT_REPO" ]; then
    echo "📦 Клонування Git репозиторію: $GIT_REPO"
    REPO_NAME=$(basename $GIT_REPO .git)
    if [ ! -d "/workspace/$REPO_NAME" ]; then
        if [ ! -z "$GIT_TOKEN" ]; then
            AUTH_URL=$(echo $GIT_REPO | sed "s|https://|https://$GIT_TOKEN@|")
            git clone $AUTH_URL /workspace/$REPO_NAME
        else
            git clone $GIT_REPO /workspace/$REPO_NAME
        fi
        echo "✅ Репозиторій клоновано"
    else
        echo "✅ Репозиторій вже існує, оновлення..."
        cd /workspace/$REPO_NAME && git pull
    fi
fi

# Відновлення requirements якщо є
if [ -f "/workspace/requirements.txt" ]; then
    echo "📦 Встановлення пакетів з requirements.txt..."
    pip install -q -r /workspace/requirements.txt
    echo "✅ Пакети встановлено"
fi

# Відновлення стану якщо є бекап
if [ -f "/backups/latest_state.pkl" ]; then
    echo "📂 Знайдено попередній стан"
    cp /backups/latest_state.pkl /workspace/
fi

echo "=========================================="
echo "✅ Контейнер готовий до роботи"
echo "=========================================="

# Виконання команди
exec "$@"

# Made with Bob
