# 🌐 FerunikX - Web 3.0 інтеграція та хостинг

**Версія:** 1.0.0  
**Дата:** 21 квітня 2026  
**Контейнер:** ferunikx-complete.tar (340GB)  
**Web3 Stack:** 30GB  

> *"Децентралізоване майбутнє контейнеризації"*

---

## 📋 Зміст

1. [Огляд Web3 можливостей](#огляд-web3-можливостей)
2. [IPFS інтеграція](#ipfs-інтеграція)
3. [Blockchain підключення](#blockchain-підключення)
4. [Smart Contracts](#smart-contracts)
5. [NFT створення та управління](#nft-створення-та-управління)
6. [Хостинг Web3 сайтів](#хостинг-web3-сайтів)
7. [Встановлення систем](#встановлення-систем)
8. [OpenClaw Assistant інтеграція](#openclaw-assistant-інтеграція)
9. [Wallet конфігурація](#wallet-конфігурація)
10. [DeFi інтеграція](#defi-інтеграція)
11. [Безпека](#безпека)
12. [Troubleshooting](#troubleshooting)

---

## 🎯 Огляд Web3 можливостей

### Що включає Web3 Stack (30GB)

```
Web3 Stack (30GB)
├── IPFS (15GB)
│   ├── Kubo daemon (500MB)
│   ├── IPFS storage (10GB)
│   └── Pinned content (4.5GB)
│
├── Ethereum (10GB)
│   ├── Geth/Nethermind (2GB)
│   ├── Blockchain data (7GB)
│   └── Smart contracts (1GB)
│
└── Web3 Tools (5GB)
    ├── Truffle, Hardhat (2GB)
    ├── Python web3.py (1GB)
    ├── Node.js web3.js (1GB)
    └── ENS resolver (1GB)
```

### Можливості

- ✅ **IPFS** - Децентралізоване сховище для файлів та сайтів
- ✅ **Ethereum** - Blockchain інтеграція (mainnet/testnet)
- ✅ **Smart Contracts** - Truffle & Hardhat для розробки
- ✅ **NFT** - ERC-721/1155 підтримка
- ✅ **ENS** - Домени .eth для ваших сайтів
- ✅ **DeFi** - Uniswap, Aave інтеграція
- ✅ **Oracles** - Chainlink підтримка
- ✅ **Layer 2** - Optimism, Arbitrum

### Архітектура Web3

```mermaid
graph TB
    A[FerunikX Container] --> B[IPFS Node]
    A --> C[Ethereum Node]
    A --> D[Smart Contracts]
    A --> E[OpenClaw Assistant]
    
    B --> F[Global IPFS Network]
    C --> G[Ethereum Network]
    D --> H[Deployed Contracts]
    E --> I[AI-powered Web3 Operations]
    
    F --> J[Decentralized Storage]
    G --> K[Blockchain Verification]
    H --> L[NFT Minting]
    I --> M[Automated Deployment]
```

---

## 📦 IPFS інтеграція

### Що таке IPFS?

**IPFS (InterPlanetary File System)** - це децентралізована файлова система, яка дозволяє зберігати та отримувати доступ до файлів через глобальну мережу.

### Встановлення та запуск

IPFS вже встановлений в контейнері (15GB):

```bash
# Запуск контейнера
docker run -d ferunikx:complete

# Перевірка IPFS
docker exec ferunikx ipfs id

# Вивід:
# {
#   "ID": "QmYourPeerID...",
#   "PublicKey": "...",
#   "Addresses": [...]
# }
```

### Використання IPFS в Python

```python
from web3_manager import Web3Manager

web3 = Web3Manager()

# Завантаження файлу на IPFS
result = web3.upload_to_ipfs("./my-file.pdf")
print(f"CID: {result['cid']}")
print(f"Gateway: {result['gateway_url']}")

# Результат:
# CID: QmXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
# Gateway: https://ipfs.io/ipfs/QmXXX...

# Завантаження з IPFS
web3.download_from_ipfs(
    cid="QmXXX...",
    output_path="./downloaded-file.pdf"
)
```

### Завантаження великих файлів (chunked upload)

```python
# Для файлів >1GB використовуйте chunked upload
result = web3.upload_large_file_to_ipfs(
    file_path="./large-dataset.zip",  # 50GB
    chunk_size=1024*1024*100,  # 100MB chunks
    progress_callback=lambda p: print(f"Progress: {p}%")
)

print(f"CID: {result['cid']}")
print(f"Chunks: {result['chunks_count']}")
print(f"Total size: {result['total_size_gb']} GB")
```

### IPFS команди

```bash
# Додати файл
docker exec ferunikx ipfs add /path/to/file

# Додати директорію рекурсивно
docker exec ferunikx ipfs add -r /path/to/directory

# Завантажити файл
docker exec ferunikx ipfs get QmXXX... -o /path/to/output

# Перегляд статусу
docker exec ferunikx ipfs id

# Список pinned файлів
docker exec ferunikx ipfs pin ls

# Pin файл (зберегти назавжди)
docker exec ferunikx ipfs pin add QmXXX...

# Unpin файл
docker exec ferunikx ipfs pin rm QmXXX...

# Очистка непотрібних файлів
docker exec ferunikx ipfs repo gc
```

### IPFS Pinning Services

Для надійності використовуйте pinning services:

```python
# Pinata
web3.pin_to_pinata(
    ipfs_cid="QmXXX...",
    name="My Important File",
    pinata_api_key="your_key",
    pinata_secret="your_secret"
)

# Web3.Storage
web3.pin_to_web3storage(
    ipfs_cid="QmXXX...",
    api_token="your_token"
)

# Filebase
web3.pin_to_filebase(
    ipfs_cid="QmXXX...",
    access_key="your_key",
    secret_key="your_secret"
)
```

---

## ⛓️ Blockchain підключення

### Ethereum інтеграція

FerunikX підтримує підключення до Ethereum mainnet та testnets.

### Налаштування

```bash
# .env файл
ETHEREUM_RPC_URL=https://mainnet.infura.io/v3/YOUR_INFURA_KEY
ETHEREUM_TESTNET_RPC_URL=https://sepolia.infura.io/v3/YOUR_INFURA_KEY
PRIVATE_KEY=your_private_key_here
```

### Підключення до Ethereum

```python
from web3 import Web3

# Mainnet
w3 = Web3(Web3.HTTPProvider('https://mainnet.infura.io/v3/YOUR_KEY'))

# Testnet (Sepolia)
w3_test = Web3(Web3.HTTPProvider('https://sepolia.infura.io/v3/YOUR_KEY'))

# Перевірка підключення
if w3.is_connected():
    print(f"✅ Connected to Ethereum!")
    print(f"Block number: {w3.eth.block_number}")
    print(f"Gas price: {w3.eth.gas_price / 10**9} Gwei")
else:
    print("❌ Not connected")
```

### Локальний Ganache (для розробки)

```bash
# Запуск через docker-compose
docker-compose -f docker-compose-web3.yml up ganache

# Або вручну
docker exec ferunikx ganache \
  --wallet.accounts="0xPRIVATE_KEY,100000000000000000000" \
  --chain.chainId=1337 \
  --server.host=0.0.0.0

# Підключення
w3_local = Web3(Web3.HTTPProvider('http://localhost:8545'))
```

### Робота з транзакціями

```python
from web3_manager import Web3Manager

web3 = Web3Manager()

# Перевірка балансу
balance = web3.get_balance("0xYourAddress")
print(f"Balance: {balance} ETH")

# Відправка транзакції
tx_hash = web3.send_transaction(
    to="0xRecipientAddress",
    value=0.1,  # ETH
    gas_price="auto"
)
print(f"Transaction: {tx_hash}")

# Очікування підтвердження
receipt = web3.wait_for_transaction(tx_hash)
print(f"Status: {'Success' if receipt['status'] == 1 else 'Failed'}")
```

---

## 📜 Smart Contracts

### Структура проекту

```
smart-contracts/
├── contracts/
│   ├── PhoenixSnapshot.sol
│   ├── PhoenixNFT.sol
│   └── PhoenixRegistry.sol
├── migrations/
│   └── 1_deploy_contracts.js
├── test/
│   └── phoenix.test.js
├── scripts/
│   └── deploy.js
└── hardhat.config.js
```

### PhoenixSnapshot.sol

```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PhoenixSnapshot {
    struct Snapshot {
        string ipfsCid;
        bytes32 hash;
        uint256 timestamp;
        address owner;
        string metadata;
        uint256 size;
    }
    
    mapping(bytes32 => Snapshot) public snapshots;
    mapping(address => bytes32[]) public userSnapshots;
    
    event SnapshotCreated(
        bytes32 indexed snapshotId,
        address indexed owner,
        string ipfsCid,
        uint256 size
    );
    
    event SnapshotVerified(
        bytes32 indexed snapshotId,
        address indexed verifier,
        bool isValid
    );
    
    function createSnapshot(
        string memory _ipfsCid,
        bytes32 _hash,
        string memory _metadata,
        uint256 _size
    ) public returns (bytes32) {
        bytes32 snapshotId = keccak256(
            abi.encodePacked(_ipfsCid, _hash, block.timestamp, msg.sender)
        );
        
        snapshots[snapshotId] = Snapshot({
            ipfsCid: _ipfsCid,
            hash: _hash,
            timestamp: block.timestamp,
            owner: msg.sender,
            metadata: _metadata,
            size: _size
        });
        
        userSnapshots[msg.sender].push(snapshotId);
        
        emit SnapshotCreated(snapshotId, msg.sender, _ipfsCid, _size);
        
        return snapshotId;
    }
    
    function verifySnapshot(
        bytes32 _snapshotId,
        bytes32 _hash
    ) public returns (bool) {
        bool isValid = snapshots[_snapshotId].hash == _hash;
        emit SnapshotVerified(_snapshotId, msg.sender, isValid);
        return isValid;
    }
    
    function getSnapshot(bytes32 _snapshotId) 
        public 
        view 
        returns (Snapshot memory) 
    {
        return snapshots[_snapshotId];
    }
    
    function getUserSnapshots(address _user) 
        public 
        view 
        returns (bytes32[] memory) 
    {
        return userSnapshots[_user];
    }
}
```

### Деплой контракту

```bash
# Truffle
docker exec ferunikx truffle migrate --network sepolia

# Hardhat
docker exec ferunikx npx hardhat run scripts/deploy.js --network sepolia
```

### Використання контракту в Python

```python
from web3_manager import Web3Manager

web3 = Web3Manager()

# Створення snapshot в blockchain
tx_hash = web3.create_blockchain_snapshot(
    ipfs_cid="QmXXX...",
    file_hash="0x123...",
    metadata='{"size": "340GB", "version": "1.0"}',
    size=340  # GB
)

print(f"✅ Snapshot created!")
print(f"Transaction: {tx_hash}")

# Верифікація snapshot
is_valid = web3.verify_blockchain_snapshot(
    snapshot_id="0xABC...",
    file_hash="0x123..."
)

if is_valid:
    print("✅ Snapshot verified!")
else:
    print("❌ Snapshot invalid!")
```

---

## 🎨 NFT створення та управління

### PhoenixNFT.sol

```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract PhoenixNFT is ERC721URIStorage, Ownable {
    uint256 private _tokenIds;
    
    constructor() ERC721("Phoenix Snapshot", "PSNAP") {}
    
    function mintSnapshot(
        address recipient,
        string memory tokenURI
    ) public returns (uint256) {
        _tokenIds++;
        uint256 newItemId = _tokenIds;
        
        _mint(recipient, newItemId);
        _setTokenURI(newItemId, tokenURI);
        
        return newItemId;
    }
    
    function totalSupply() public view returns (uint256) {
        return _tokenIds;
    }
}
```

### Створення NFT метаданих

```python
from web3_manager import Web3Manager

web3 = Web3Manager()

# Створення метаданих
metadata = web3.create_nft_metadata(
    name="FerunikX Snapshot #1",
    description="Complete 340GB container with Ubuntu Server, Web3 Stack, AI Models, and OpenClaw Assistant",
    image_cid="QmImageCID...",
    attributes=[
        {"trait_type": "Size", "value": "340GB"},
        {"trait_type": "Version", "value": "1.0"},
        {"trait_type": "OS", "value": "Ubuntu 22.04"},
        {"trait_type": "Web3", "value": "IPFS + Ethereum"},
        {"trait_type": "AI", "value": "LLaMA + SD + OpenClaw"},
        {"trait_type": "Timestamp", "value": "2026-04-21"}
    ]
)

# Завантаження метаданих на IPFS
metadata_cid = web3.upload_nft_metadata(metadata)
print(f"Metadata URI: ipfs://{metadata_cid}")

# Mint NFT
token_id = web3.mint_snapshot_nft(
    recipient="0xYourAddress",
    metadata_uri=f"ipfs://{metadata_cid}"
)

print(f"✅ NFT minted!")
print(f"Token ID: {token_id}")
print(f"View on OpenSea: https://opensea.io/assets/ethereum/CONTRACT_ADDRESS/{token_id}")
```

---

## 🌐 Хостинг Web3 сайтів

### Концепція децентралізованого хостингу

```
Традиційний хостинг:
┌─────────────────┐
│  Ваш сайт       │
│  ↓              │
│  Apache/Nginx   │
│  ↓              │
│  VPS/Cloud      │ ← Може впасти
│  ↓              │
│  DNS            │
└─────────────────┘

FerunikX Web3 хостинг:
┌─────────────────┐
│  Ваш сайт       │
│  ↓              │
│  IPFS           │ ← Децентралізовано
│  ↓              │
│  Blockchain     │ ← Верифікація
│  ↓              │
│  ENS            │ ← yoursite.eth
└─────────────────┘
```

### Швидкий старт: Деплой сайту

```bash
# 1. Підготовка сайту
my-website/
├── index.html
├── style.css
├── script.js
└── images/
    └── logo.png

# 2. Деплой на IPFS
docker exec ferunikx python3 << EOF
from web3_manager import Web3Manager

web3 = Web3Manager()

# Завантаження сайту
result = web3.deploy_website_to_ipfs("./my-website")

print(f"✅ Сайт задеплоєно!")
print(f"IPFS CID: {result['cid']}")
print(f"Gateway: {result['gateway_url']}")
print(f"Direct: https://ipfs.io/ipfs/{result['cid']}")
EOF

# 3. Реєстрація ENS домену
docker exec ferunikx python3 << EOF
from web3_manager import Web3Manager

web3 = Web3Manager()

# Реєстрація yoursite.eth
ens_result = web3.register_ens_domain(
    domain_name="mysite",  # буде mysite.eth
    ipfs_cid="QmYourCID...",
    duration_years=1
)

print(f"✅ ENS домен зареєстровано!")
print(f"Ваш сайт: https://mysite.eth.limo")
print(f"Або: https://mysite.eth.link")
EOF
```

### Деплой React/Vue/Angular додатку

```bash
# 1. Білд додатку
cd my-react-app
npm run build

# 2. Деплой
docker exec ferunikx python3 << EOF
from web3_manager import Web3Manager

web3 = Web3Manager()

result = web3.deploy_website_to_ipfs("./build")
web3.register_ens_domain("mydapp", result['cid'])

print(f"🚀 DApp live at: https://mydapp.eth.limo")
EOF
```

### Автоматичний CI/CD для Web3

```yaml
# .github/workflows/deploy-web3.yml
name: Deploy to Web3

on:
  push:
    branches: [ main ]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      
      - name: Build site
        run: npm run build
      
      - name: Deploy to IPFS
        run: |
          docker run -v $(pwd):/workspace ferunikx:complete \
            python3 -c "
            from web3_manager import Web3Manager
            web3 = Web3Manager()
            result = web3.deploy_website_to_ipfs('./build')
            print(f'Deployed: {result[\"gateway_url\"]}')
            with open('cid.txt', 'w') as f:
                f.write(result['cid'])
            "
      
      - name: Update ENS
        run: |
          CID=$(cat cid.txt)
          docker run ferunikx:complete \
            python3 -c "
            from web3_manager import Web3Manager
            web3 = Web3Manager()
            web3.update_ens_domain('${{ secrets.ENS_DOMAIN }}', '$CID')
            "
```

### Управління версіями сайту

```python
from web3_manager import Web3Manager

web3 = Web3Manager()

# Деплой нової версії
v2_result = web3.deploy_website_to_ipfs("./my-site-v2")

# Оновлення ENS
web3.update_ens_domain(
    domain_name="mysite.eth",
    new_ipfs_cid=v2_result['cid']
)

# Збереження історії версій
web3.save_version_history(
    domain="mysite.eth",
    versions=[
        {"version": "1.0", "cid": "QmOldCID...", "date": "2026-04-01"},
        {"version": "2.0", "cid": v2_result['cid'], "date": "2026-04-21"}
    ]
)

# Rollback до попередньої версії
web3.rollback_to_version(
    domain="mysite.eth",
    version="1.0"
)
```

---

## 🔧 Встановлення систем

### Підтримувані системи

| Система | Тип | Розмір | Складність | Web3 Ready |
|---------|-----|--------|------------|------------|
| WordPress | CMS | ~10GB | ⭐ Легко | ✅ |
| Ghost | CMS | ~5GB | ⭐ Легко | ✅ |
| Nextcloud | Files | ~10GB | ⭐⭐ Середньо | ✅ |
| GitLab | DevOps | ~10GB | ⭐⭐⭐ Складно | ✅ |
| Matrix | Chat | ~5GB | ⭐⭐ Середньо | ✅ |
| Mastodon | Social | ~8GB | ⭐⭐⭐ Складно | ✅ |

### Приклад: WordPress на Web3

```bash
# 1. Встановлення WordPress в контейнері
docker exec -it ferunikx bash

# Всередині контейнера:
apt-get update && apt-get install -y apache2 php php-mysql mysql-server

# Завантаження WordPress
cd /var/www/html
wget https://wordpress.org/latest.tar.gz
tar -xzf latest.tar.gz
mv wordpress/* .

# Налаштування MySQL
mysql -e "CREATE DATABASE wordpress;"
mysql -e "CREATE USER 'wpuser'@'localhost' IDENTIFIED BY 'password';"
mysql -e "GRANT ALL ON wordpress.* TO 'wpuser'@'localhost';"

# Запуск
service apache2 start
service mysql start

# 2. Деплой на IPFS
python3 << EOF
from web3_manager import Web3Manager
import os

web3 = Web3Manager()

# Експорт WordPress сайту
os.system("wget --mirror --convert-links http://localhost")

# Завантаження на IPFS
result = web3.deploy_website_to_ipfs("./localhost")
web3.register_ens_domain("myblog", result['cid'])

print(f"✅ WordPress на Web3: https://myblog.eth.limo")
EOF
```

### Автоматичний інсталятор

```python
from system_installer import SystemInstaller

installer = SystemInstaller()

# Встановити WordPress
installer.install("wordpress", domain="myblog.eth")

# Встановити Ghost
installer.install("ghost", domain="mynews.eth")

# Встановити Nextcloud
installer.install("nextcloud", domain="mycloud.eth")

# Встановити свою систему
installer.install_custom_system("/path/to/system", "myapp.eth")
```

---

## 🤖 OpenClaw Assistant інтеграція

### Що таке OpenClaw Assistant?

**OpenClaw Assistant** (40GB) - це інтелектуальний AI помічник, вбудований в FerunikX, який допомагає з:
- Розробкою коду
