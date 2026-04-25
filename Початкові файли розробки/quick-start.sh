#!/bin/bash

# Quick Start Script для швидкого розгортання
# Використання: ./quick-start.sh

set -e

echo "🚀 Persistent Environment - Quick Start"
echo "========================================"

# Перевірка Docker
if ! command -v docker &> /dev/null; then
    echo "❌ Docker не встановлено. Встановіть Docker: https://docs.docker.com/get-docker/"
    exit 1
fi

echo "✅ Docker знайдено"

# Перевірка Docker Compose
if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose не встановлено"
    exit 1
fi

echo "✅ Docker Compose знайдено"

# Створення .env файлу якщо не існує
if [ ! -f .env ]; then
    echo "📝 Створення .env файлу..."
    cp .env.example .env
    echo "⚠️  ВАЖЛИВО: Відредагуйте .env файл з вашими налаштуваннями"
    echo "   nano .env  або  vim .env"
    read -p "Натисніть Enter після редагування .env..."
fi

# Створення необхідних директорій
echo "📁 Створення директорій..."
mkdir -p data models backups config logs notebooks

# Побудова Docker образу
echo "🔨 Побудова Docker образу..."
docker-compose build

# Запуск контейнера
echo "🚀 Запуск контейнера..."
docker-compose up -d

# Очікування запуску
echo "⏳ Очікування запуску Jupyter Lab..."
sleep 5

# Отримання токену
TOKEN=$(grep JUPYTER_TOKEN .env | cut -d '=' -f2)

echo ""
echo "========================================"
echo "✅ Середовище запущено!"
echo "========================================"
echo ""
echo "📊 Jupyter Lab: http://localhost:8888"
echo "🔑 Token: $TOKEN"
echo ""
echo "📈 TensorBoard: http://localhost:6007"
echo ""
echo "🛠️  Корисні команди:"
echo "  docker-compose logs -f          # Переглянути логи"
echo "  docker-compose stop             # Зупинити"
echo "  docker-compose start            # Запустити"
echo "  docker-compose restart          # Перезапустити"
echo "  docker-compose down             # Видалити контейнер"
echo ""
echo "📂 Ваші дані зберігаються в:"
echo "  ./data/     - Дані"
echo "  ./models/   - Моделі"
echo "  ./backups/  - Бекапи"
echo "  ./notebooks/ - Ноутбуки"
echo ""
echo "========================================"

# Made with Bob
