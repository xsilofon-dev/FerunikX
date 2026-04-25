#!/bin/bash

# FerunikX - Швидкий запуск контейнера
# Автоматично створює директорії та запускає Docker контейнер

# Кольори
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
GRAY='\033[0;37m'
NC='\033[0m' # No Color

echo -e "${CYAN}🔥 FerunikX - Запуск контейнера${NC}"
echo -e "${CYAN}=================================${NC}"
echo ""

# Перевірка Docker
echo -e "${YELLOW}📋 Перевірка Docker...${NC}"
if command -v docker &> /dev/null; then
    DOCKER_VERSION=$(docker --version)
    echo -e "${GREEN}✅ Docker встановлено: $DOCKER_VERSION${NC}"
else
    echo -e "${RED}❌ Docker не знайдено! Встановіть Docker.${NC}"
    echo -e "${YELLOW}Завантажити: https://www.docker.com/get-started${NC}"
    exit 1
fi

# Перевірка docker-compose
if command -v docker-compose &> /dev/null; then
    echo -e "${GREEN}✅ docker-compose встановлено${NC}"
else
    echo -e "${RED}❌ docker-compose не знайдено!${NC}"
    exit 1
fi

# Створення необхідних директорій
echo ""
echo -e "${YELLOW}📁 Створення директорій...${NC}"

directories=(
    "data"
    "models"
    "backups"
    "config"
    "notebooks"
    "logs"
    "blockchain"
    "ipfs-storage"
    "smart-contracts"
    "nft-assets"
)

for dir in "${directories[@]}"; do
    if [ ! -d "$dir" ]; then
        mkdir -p "$dir"
        echo -e "${GREEN}  ✅ Створено: $dir${NC}"
    else
        echo -e "${GRAY}  ⏭️  Існує: $dir${NC}"
    fi
done

# Перевірка .env файлу
echo ""
echo -e "${YELLOW}🔧 Перевірка конфігурації...${NC}"
if [ ! -f ".env" ]; then
    echo -e "${YELLOW}  ⚠️  Файл .env не знайдено!${NC}"
    echo -e "${YELLOW}  📝 Створюю .env з прикладу...${NC}"
    cp ".env.example" ".env"
    echo -e "${GREEN}  ✅ Файл .env створено${NC}"
    echo -e "${YELLOW}  ⚠️  Відредагуйте .env перед запуском!${NC}"
else
    echo -e "${GREEN}  ✅ Файл .env знайдено${NC}"
fi

# Вибір версії
echo ""
echo -e "${CYAN}🎯 Оберіть версію для запуску:${NC}"
echo -e "  ${NC}1. Базова версія (Dockerfile)${NC}"
echo -e "  ${NC}2. Web3 версія (Dockerfile.web3) - з IPFS, Blockchain, NFT${NC}"
echo ""
read -p "Введіть номер (1 або 2): " choice

if [ "$choice" == "2" ]; then
    echo ""
    echo -e "${CYAN}🌐 Запуск Web3 версії...${NC}"
    COMPOSE_FILE="docker-compose-web3.yml"
    CONTAINER_NAME="phoenix-web3-workspace"
else
    echo ""
    echo -e "${CYAN}📦 Запуск базової версії...${NC}"
    COMPOSE_FILE="docker-compose.yml"
    CONTAINER_NAME="persistent-workspace"
fi

# Зупинка старих контейнерів
echo ""
echo -e "${YELLOW}🛑 Зупинка старих контейнерів...${NC}"
docker-compose -f "$COMPOSE_FILE" down 2>/dev/null

# Побудова образу
echo ""
echo -e "${YELLOW}🔨 Побудова Docker образу...${NC}"
echo -e "${GRAY}⏳ Це може зайняти 5-15 хвилин при першому запуску...${NC}"
docker-compose -f "$COMPOSE_FILE" build

if [ $? -ne 0 ]; then
    echo ""
    echo -e "${RED}❌ Помилка при побудові образу!${NC}"
    exit 1
fi

# Запуск контейнера
echo ""
echo -e "${YELLOW}🚀 Запуск контейнера...${NC}"
docker-compose -f "$COMPOSE_FILE" up -d

if [ $? -ne 0 ]; then
    echo ""
    echo -e "${RED}❌ Помилка при запуску контейнера!${NC}"
    exit 1
fi

# Очікування запуску
echo ""
echo -e "${YELLOW}⏳ Очікування запуску сервісів...${NC}"
sleep 5

# Перевірка статусу
echo ""
echo -e "${CYAN}📊 Статус контейнерів:${NC}"
docker-compose -f "$COMPOSE_FILE" ps

# Інформація про доступ
echo ""
echo -e "${GREEN}✅ FerunikX успішно запущено!${NC}"
echo ""
echo -e "${CYAN}🌐 Доступ до сервісів:${NC}"
echo -e "  ${NC}📓 Jupyter Lab:  http://localhost:8888${NC}"
echo -e "     ${GRAY}Token: ferunikx2026${NC}"

if [ "$choice" == "2" ]; then
    echo -e "  ${NC}🌐 IPFS Gateway: http://localhost:8080${NC}"
    echo -e "  ${NC}🔗 IPFS API:     http://localhost:5001${NC}"
    echo -e "  ${NC}⛓️  Ganache:      http://localhost:8545${NC}"
fi

echo -e "  ${NC}📊 TensorBoard:  http://localhost:6007${NC}"
echo ""
echo -e "${CYAN}📝 Корисні команди:${NC}"
echo -e "  ${GRAY}Переглянути логи:    docker-compose -f $COMPOSE_FILE logs -f${NC}"
echo -e "  ${GRAY}Зупинити:            docker-compose -f $COMPOSE_FILE down${NC}"
echo -e "  ${GRAY}Перезапустити:       docker-compose -f $COMPOSE_FILE restart${NC}"
echo -e "  ${GRAY}Зайти в контейнер:   docker exec -it $CONTAINER_NAME bash${NC}"
echo ""
echo -e "${GREEN}🔥 Готово! Контейнер працює!${NC}"

# Made with Bob
