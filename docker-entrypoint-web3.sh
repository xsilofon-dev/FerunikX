#!/bin/bash
set -e

echo "🔥 Phoenix Container - Web3 Edition"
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

# Ініціалізація IPFS
echo "🌐 Ініціалізація IPFS..."
if [ ! -d "$IPFS_PATH" ]; then
    ipfs init
    echo "✅ IPFS ініціалізовано"
fi

# Запуск IPFS daemon у фоні
echo "🚀 Запуск IPFS daemon..."
ipfs daemon &
IPFS_PID=$!
echo "✅ IPFS daemon запущено (PID: $IPFS_PID)"

# Очікування запуску IPFS
sleep 3

# Перевірка підключення IPFS
if ipfs id > /dev/null 2>&1; then
    echo "✅ IPFS готовий"
    PEER_ID=$(ipfs id -f='<id>')
    echo "   Peer ID: $PEER_ID"
else
    echo "⚠️ IPFS не відповідає"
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

if [ -f "/workspace/requirements-web3.txt" ]; then
    echo "🌐 Встановлення Web3 пакетів..."
    pip install -q -r /workspace/requirements-web3.txt
    echo "✅ Web3 пакети встановлено"
fi

# Відновлення стану якщо є бекап
if [ -f "/backups/latest_state.pkl" ]; then
    echo "📂 Знайдено попередній стан"
    cp /backups/latest_state.pkl /workspace/
fi

# Перевірка Web3 підключення
if [ ! -z "$ETHEREUM_RPC_URL" ]; then
    echo "🔗 Перевірка Web3 підключення..."
    python3 -c "
from web3 import Web3
w3 = Web3(Web3.HTTPProvider('$ETHEREUM_RPC_URL'))
if w3.is_connected():
    print('✅ Web3 підключено')
    print(f'   Block: {w3.eth.block_number}')
else:
    print('⚠️ Web3 не підключено')
" 2>/dev/null || echo "⚠️ Не вдалося перевірити Web3"
fi

# Створення Web3 конфігурації
if [ ! -f "/workspace/config/web3-config.json" ]; then
    echo "📝 Створення Web3 конфігурації..."
    mkdir -p /workspace/config
    cat > /workspace/config/web3-config.json <<EOF
{
  "ethereum": {
    "rpc_url": "${ETHEREUM_RPC_URL:-https://mainnet.infura.io/v3/YOUR_KEY}",
    "testnet_rpc_url": "${ETHEREUM_TESTNET_RPC_URL:-https://sepolia.infura.io/v3/YOUR_KEY}",
    "chain_id": 1,
    "use_testnet": true
  },
  "ipfs": {
    "host": "127.0.0.1",
    "port": 5001,
    "gateway": "http://127.0.0.1:8080"
  },
  "storage": {
    "use_ipfs": true,
    "use_arweave": false,
    "use_filecoin": false
  }
}
EOF
    echo "✅ Web3 конфігурація створена"
fi

echo "=========================================="
echo "✅ Web3 Phoenix Container готовий!"
echo "=========================================="
echo ""
echo "🌐 Доступні сервіси:"
echo "  📊 Jupyter Lab: http://localhost:8888"
echo "  📈 TensorBoard: http://localhost:6007"
echo "  🌐 IPFS Gateway: http://localhost:8080"
echo "  🔗 IPFS API: http://localhost:5001"
echo "  ⛓️  Ganache (якщо запущено): http://localhost:8545"
echo ""
echo "🔥 Web3 Features:"
echo "  ✅ IPFS - Децентралізоване сховище"
echo "  ✅ Ethereum - Blockchain інтеграція"
echo "  ✅ Smart Contracts - Truffle & Hardhat"
echo "  ✅ NFT - Підтримка ERC-721/1155"
echo "  ✅ DeFi - Uniswap, Aave інтеграція"
echo ""
echo "=========================================="

# Виконання команди
exec "$@"

# Made with Bob
