#!/bin/bash

# Docker Snapshot Manager
# Створення та відновлення повних snapshot'ів контейнера
# Включає весь стан: дані, моделі, середовище, змінні

set -e

PROJECT_NAME="phoenix-container"
SNAPSHOT_DIR="./snapshots"
CONTAINER_NAME="persistent-workspace"

# Кольори для виводу
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}🔥 Phoenix Container - Snapshot Manager${NC}"
echo "=========================================="

# Функція створення snapshot
create_snapshot() {
    TIMESTAMP=$(date +%Y%m%d_%H%M%S)
    SNAPSHOT_NAME="${PROJECT_NAME}_${TIMESTAMP}"
    SNAPSHOT_FILE="${SNAPSHOT_DIR}/${SNAPSHOT_NAME}.tar.gz"
    
    echo -e "\n${YELLOW}📸 Створення snapshot...${NC}"
    
    # Створення директорії для snapshot'ів
    mkdir -p "$SNAPSHOT_DIR"
    
    # Перевірка чи контейнер запущений
    if [ "$(docker ps -q -f name=$CONTAINER_NAME)" ]; then
        echo -e "${GREEN}✅ Контейнер активний${NC}"
        
        # Збереження стану контейнера
        echo "💾 Збереження стану контейнера..."
        docker exec $CONTAINER_NAME python3 -c "
from colab_persistent_setup import PersistentColabEnvironment
env = PersistentColabEnvironment()
env.create_backup()
print('✅ Стан збережено')
" 2>/dev/null || echo "⚠️ Не вдалося зберегти стан через Python"
        
    else
        echo -e "${YELLOW}⚠️ Контейнер не запущений${NC}"
    fi
    
    # Створення архіву всіх volumes
    echo "📦 Архівування даних..."
    tar -czf "$SNAPSHOT_FILE" \
        -C . \
        data \
        models \
        backups \
        config \
        logs \
        notebooks \
        2>/dev/null || true
    
    # Збереження Docker image
    echo "🐳 Збереження Docker image..."
    IMAGE_FILE="${SNAPSHOT_DIR}/${SNAPSHOT_NAME}_image.tar"
    docker save persistent-env:latest -o "$IMAGE_FILE"
    
    # Збереження метаданих
    echo "📝 Збереження метаданих..."
    cat > "${SNAPSHOT_DIR}/${SNAPSHOT_NAME}_metadata.json" <<EOF
{
    "snapshot_name": "$SNAPSHOT_NAME",
    "timestamp": "$TIMESTAMP",
    "hostname": "$(hostname)",
    "container_name": "$CONTAINER_NAME",
    "data_file": "$(basename $SNAPSHOT_FILE)",
    "image_file": "$(basename $IMAGE_FILE)",
    "size_data": "$(du -h $SNAPSHOT_FILE | cut -f1)",
    "size_image": "$(du -h $IMAGE_FILE | cut -f1)"
}
EOF
    
    # Статистика
    TOTAL_SIZE=$(du -sh "$SNAPSHOT_DIR" | cut -f1)
    
    echo ""
    echo -e "${GREEN}=========================================="
    echo "✅ Snapshot створено успішно!"
    echo "==========================================${NC}"
    echo "📸 Назва: $SNAPSHOT_NAME"
    echo "📂 Дані: $(basename $SNAPSHOT_FILE) ($(du -h $SNAPSHOT_FILE | cut -f1))"
    echo "🐳 Image: $(basename $IMAGE_FILE) ($(du -h $IMAGE_FILE | cut -f1))"
    echo "💾 Загальний розмір: $TOTAL_SIZE"
    echo "📁 Локація: $SNAPSHOT_DIR"
    echo ""
}

# Функція відновлення snapshot
restore_snapshot() {
    if [ -z "$1" ]; then
        echo -e "${RED}❌ Помилка: Вкажіть назву snapshot${NC}"
        list_snapshots
        exit 1
    fi
    
    SNAPSHOT_NAME="$1"
    SNAPSHOT_FILE="${SNAPSHOT_DIR}/${SNAPSHOT_NAME}.tar.gz"
    IMAGE_FILE="${SNAPSHOT_DIR}/${SNAPSHOT_NAME}_image.tar"
    METADATA_FILE="${SNAPSHOT_DIR}/${SNAPSHOT_NAME}_metadata.json"
    
    if [ ! -f "$SNAPSHOT_FILE" ]; then
        echo -e "${RED}❌ Snapshot не знайдено: $SNAPSHOT_NAME${NC}"
        list_snapshots
        exit 1
    fi
    
    echo -e "\n${YELLOW}🔥 Відновлення snapshot: $SNAPSHOT_NAME${NC}"
    
    # Показати метадані
    if [ -f "$METADATA_FILE" ]; then
        echo "📋 Метадані:"
        cat "$METADATA_FILE" | grep -E "timestamp|hostname|size" | sed 's/^/  /'
        echo ""
    fi
    
    # Підтвердження
    read -p "Продовжити відновлення? (yes/no): " confirm
    if [ "$confirm" != "yes" ]; then
        echo "❌ Відновлення скасовано"
        exit 0
    fi
    
    # Зупинка поточного контейнера
    if [ "$(docker ps -q -f name=$CONTAINER_NAME)" ]; then
        echo "🛑 Зупинка поточного контейнера..."
        docker stop $CONTAINER_NAME
    fi
    
    # Видалення старого контейнера
    if [ "$(docker ps -aq -f name=$CONTAINER_NAME)" ]; then
        echo "🗑️ Видалення старого контейнера..."
        docker rm $CONTAINER_NAME
    fi
    
    # Відновлення Docker image
    if [ -f "$IMAGE_FILE" ]; then
        echo "🐳 Завантаження Docker image..."
        docker load -i "$IMAGE_FILE"
    else
        echo -e "${YELLOW}⚠️ Image файл не знайдено, використовуємо поточний${NC}"
    fi
    
    # Очищення старих даних
    echo "🗑️ Очищення старих даних..."
    rm -rf data models backups config logs notebooks 2>/dev/null || true
    
    # Відновлення даних
    echo "📦 Розпакування даних..."
    tar -xzf "$SNAPSHOT_FILE" -C .
    
    # Запуск контейнера
    echo "🚀 Запуск контейнера..."
    docker-compose up -d
    
    # Очікування запуску
    echo "⏳ Очікування запуску..."
    sleep 5
    
    echo ""
    echo -e "${GREEN}=========================================="
    echo "✅ Snapshot відновлено успішно!"
    echo "🔥 Phoenix відродився!"
    echo "==========================================${NC}"
    echo "📊 Jupyter Lab: http://localhost:8888"
    echo "📈 TensorBoard: http://localhost:6007"
    echo ""
}

# Функція списку snapshot'ів
list_snapshots() {
    echo -e "\n${BLUE}📸 Доступні snapshots:${NC}"
    echo "=========================================="
    
    if [ ! -d "$SNAPSHOT_DIR" ] || [ -z "$(ls -A $SNAPSHOT_DIR/*.tar.gz 2>/dev/null)" ]; then
        echo "⚠️ Snapshots не знайдено"
        return
    fi
    
    for snapshot in "$SNAPSHOT_DIR"/*.tar.gz; do
        BASENAME=$(basename "$snapshot" .tar.gz)
        METADATA="${SNAPSHOT_DIR}/${BASENAME}_metadata.json"
        
        echo ""
        echo "📸 $BASENAME"
        
        if [ -f "$METADATA" ]; then
            cat "$METADATA" | grep -E "timestamp|hostname|size" | sed 's/^/  /'
        else
            echo "  Розмір: $(du -h $snapshot | cut -f1)"
        fi
    done
    echo ""
}

# Функція видалення snapshot
delete_snapshot() {
    if [ -z "$1" ]; then
        echo -e "${RED}❌ Помилка: Вкажіть назву snapshot${NC}"
        list_snapshots
        exit 1
    fi
    
    SNAPSHOT_NAME="$1"
    
    echo -e "${YELLOW}🗑️ Видалення snapshot: $SNAPSHOT_NAME${NC}"
    
    read -p "Ви впевнені? (yes/no): " confirm
    if [ "$confirm" != "yes" ]; then
        echo "❌ Видалення скасовано"
        exit 0
    fi
    
    rm -f "${SNAPSHOT_DIR}/${SNAPSHOT_NAME}.tar.gz"
    rm -f "${SNAPSHOT_DIR}/${SNAPSHOT_NAME}_image.tar"
    rm -f "${SNAPSHOT_DIR}/${SNAPSHOT_NAME}_metadata.json"
    
    echo -e "${GREEN}✅ Snapshot видалено${NC}"
}

# Функція експорту snapshot
export_snapshot() {
    if [ -z "$1" ] || [ -z "$2" ]; then
        echo -e "${RED}❌ Помилка: Вкажіть назву snapshot та шлях експорту${NC}"
        echo "Використання: $0 export <snapshot_name> <destination_path>"
        exit 1
    fi
    
    SNAPSHOT_NAME="$1"
    DEST_PATH="$2"
    
    echo -e "${YELLOW}📤 Експорт snapshot: $SNAPSHOT_NAME${NC}"
    echo "📁 Призначення: $DEST_PATH"
    
    # Створення директорії призначення
    mkdir -p "$DEST_PATH"
    
    # Копіювання файлів
    cp "${SNAPSHOT_DIR}/${SNAPSHOT_NAME}.tar.gz" "$DEST_PATH/"
    cp "${SNAPSHOT_DIR}/${SNAPSHOT_NAME}_image.tar" "$DEST_PATH/" 2>/dev/null || true
    cp "${SNAPSHOT_DIR}/${SNAPSHOT_NAME}_metadata.json" "$DEST_PATH/" 2>/dev/null || true
    
    echo -e "${GREEN}✅ Snapshot експортовано${NC}"
    echo "📁 Локація: $DEST_PATH"
}

# Функція імпорту snapshot
import_snapshot() {
    if [ -z "$1" ]; then
        echo -e "${RED}❌ Помилка: Вкажіть шлях до snapshot${NC}"
        exit 1
    fi
    
    SOURCE_PATH="$1"
    
    echo -e "${YELLOW}📥 Імпорт snapshot з: $SOURCE_PATH${NC}"
    
    # Створення директорії для snapshot'ів
    mkdir -p "$SNAPSHOT_DIR"
    
    # Копіювання файлів
    cp "$SOURCE_PATH"/*.tar.gz "$SNAPSHOT_DIR/" 2>/dev/null || true
    cp "$SOURCE_PATH"/*.tar "$SNAPSHOT_DIR/" 2>/dev/null || true
    cp "$SOURCE_PATH"/*_metadata.json "$SNAPSHOT_DIR/" 2>/dev/null || true
    
    echo -e "${GREEN}✅ Snapshot імпортовано${NC}"
    list_snapshots
}

# Головне меню
case "${1:-}" in
    create)
        create_snapshot
        ;;
    restore)
        restore_snapshot "$2"
        ;;
    list)
        list_snapshots
        ;;
    delete)
        delete_snapshot "$2"
        ;;
    export)
        export_snapshot "$2" "$3"
        ;;
    import)
        import_snapshot "$2"
        ;;
    *)
        echo "Використання: $0 {create|restore|list|delete|export|import}"
        echo ""
        echo "Команди:"
        echo "  create                          - Створити новий snapshot"
        echo "  restore <snapshot_name>         - Відновити snapshot"
        echo "  list                            - Показати всі snapshots"
        echo "  delete <snapshot_name>          - Видалити snapshot"
        echo "  export <snapshot_name> <path>   - Експортувати snapshot"
        echo "  import <path>                   - Імпортувати snapshot"
        echo ""
        echo "Приклади:"
        echo "  $0 create"
        echo "  $0 list"
        echo "  $0 restore phoenix-container_20260420_120000"
        echo "  $0 export phoenix-container_20260420_120000 /mnt/usb"
        echo "  $0 import /mnt/usb"
        exit 1
        ;;
esac

# Made with Bob
