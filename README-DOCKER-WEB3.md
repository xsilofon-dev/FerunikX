# 🐳 Docker образ з Web3 хостингом

## Швидкий старт

### Білд образу

```powershell
# Windows
.\build-web3-image.ps1

# Linux/Mac
docker build -f Dockerfile.web3 -t ferunikx-web3:latest .
```

### Запуск

```bash
# Через docker-compose (рекомендовано)
docker-compose -f docker-compose-web3.yml up -d

# Або напряму
docker run -d \
  -p 8888:8888 \
  -p 5001:5001 \
  -p 8080:8080 \
  -v $(pwd)/data:/data \
  ferunikx-web3:latest
```

### Доступ

- Jupyter Lab: http://localhost:8888
- IPFS API: http://localhost:5001
- IPFS Gateway: http://localhost:8080

## Використання

### Деплой сайту

```bash
# Увійти в контейнер
docker exec -it phoenix-web3-workspace bash

# Створити приклад
python deploy-website-web3.py --example

# Задеплоїти
python deploy-website-web3.py ./example-website mysite
```

### З хост-машини

```bash
# Деплой локального сайту
docker exec phoenix-web3-workspace \
  python deploy-website-web3.py /workspace/my-site mysite
```

## Що включено

- ✅ Python 3.10 + Web3.py
- ✅ IPFS Kubo
- ✅ Node.js + Truffle/Hardhat
- ✅ Ganache (локальний blockchain)
- ✅ Jupyter Lab
- ✅ OpenClaw Assistant
- ✅ Всі скрипти деплою

## Порти

| Порт | Сервіс |
|------|--------|
| 8888 | Jupyter Lab |
| 5001 | IPFS API |
| 8080 | IPFS Gateway |
| 8545 | Ganache |
| 6006 | TensorBoard |

## Volumes

```yaml
volumes:
  - ./data:/data
  - ./models:/models
  - ./backups:/backups
  - ./config:/workspace/config
  - ./notebooks:/workspace/notebooks
  - ./blockchain:/workspace/blockchain
  - ./ipfs-storage:/workspace/ipfs-storage
  - ./smart-contracts:/workspace/smart-contracts
  - ./nft-assets:/workspace/nft-assets
```

## Змінні середовища

```bash
# .env файл
JUPYTER_TOKEN=your_token
ETHEREUM_RPC_URL=https://mainnet.infura.io/v3/YOUR_KEY
ETHEREUM_TESTNET_RPC_URL=https://sepolia.infura.io/v3/YOUR_KEY
PRIVATE_KEY=your_private_key
```

## Команди

```bash
# Білд
.\build-web3-image.ps1

# Білд без кешу
.\build-web3-image.ps1 -NoBuildCache

# Білд і push
.\build-web3-image.ps1 -Push

# Запуск
docker-compose -f docker-compose-web3.yml up -d

# Зупинка
docker-compose -f docker-compose-web3.yml down

# Логи
docker-compose -f docker-compose-web3.yml logs -f

# Перезапуск
docker-compose -f docker-compose-web3.yml restart
```

## Розмір образу

- Базовий образ: ~2GB
- З IPFS: ~2.5GB
- Повний стек: ~3GB

## Оптимізація

Для зменшення розміру:

```dockerfile
# Multi-stage build
FROM python:3.10-slim as builder
# ... білд залежностей

FROM python:3.10-slim
COPY --from=builder /usr/local /usr/local