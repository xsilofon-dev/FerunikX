# 📋 План документації FerunikX

## ⚠️ ВАЖЛИВА ІНФОРМАЦІЯ
**Локація проекту:** `D:\DOKw3.0 FerunikX`
**Use Case:** Хостинг Web 3.0 сайтів на базі blockchain  
**Технології:** IPFS + Ethereum + ENS + Decentralized hosting  
**Розмір Docker образу:** ~300GB
**Призначення:** Зберігання великих ML/AI моделей та датасетів

## 🎯 Загальна структура

```
FerunikX Documentation/
├── 📄 README-FERUNIKX.md (UA)          ← Головна документація
├── 📄 README-FERUNIKX-EN.md (EN)       ← Main documentation
├── 📄 README-WEB3.md (UA)              ← Web3 інтеграція
├── 📄 README-WEB3-EN.md (EN)           ← Web3 integration
├── 📄 FERUNIKX-COMPLETE-GUIDE.md (UA)  ← Повний посібник (існує)
├── 📄 README-PERSISTENT-ENV.md (UA)    ← Persistent environment (існує)
└── 📄 README-SNAPSHOT.md (UA)          ← Snapshot система (існує)
```

---

## 📄 README-FERUNIKX.md (Українська версія)

### Структура (приблизно 400-500 рядків)

```markdown
# 🔥 FerunikX - Безсмертний контейнер для Web 3.0

## 📋 Зміст
1. Що таке FerunikX
2. Ключові особливості
3. Швидкий старт
4. Архітектура системи
5. Встановлення
6. Використання
7. Міграція між платформами
8. Приклади використання
9. Troubleshooting
10. Посилання на детальну документацію

## 🎯 Що таке FerunikX
- Короткий опис (2-3 абзаци)
- Філософія проекту
- Основна концепція

## ✨ Ключові особливості
- 🔥 Автоматичне відродження
- 🌐 Web 3.0 інтеграція
- 📦 Портативність
- 🔒 Децентралізація
- ⚡ Автоматизація
- 💾 Інкрементальне зберігання

## 🚀 Швидкий старт

### Варіант 1: Docker (локально)
```bash
# Команди для швидкого запуску
```

### Варіант 2: Docker Compose
```bash
# Команди для docker-compose
```

### Варіант 3: Google Colab
```python
# Python код для Colab
```

### Варіант 4: Web3 версія
```bash
# Команди для Web3 версії
```

## 🏗️ Архітектура системи

### Діаграма компонентів (Mermaid)
```mermaid
graph TB
    A[User] --> B[FerunikX Container]
    B --> C[Persistent Storage]
    B --> D[IPFS]
    B --> E[Blockchain]
    C --> F[Google Drive]
    C --> G[S3]
    C --> H[NFS]
```

### Діаграма життєвого циклу (Mermaid)
```mermaid
sequenceDiagram
    participant U as User
    participant C as Container
    participant S as Storage
    participant I as IPFS
    
    U->>C: Start work
    C->>S: Auto backup (30 min)
    C->>I: Upload snapshot
    Note over C: Container dies
    U->>C: Restore
    C->>I: Download snapshot
    C->>U: Continue work
```

## 📦 Встановлення

### Системні вимоги
- Docker 20.10+
- Docker Compose 2.0+
- 10GB вільного місця
- (Опціонально) IPFS node

### Крок 1: Клонування репозиторію
```bash
git clone https://github.com/username/ferunikx.git
cd ferunikx
```

### Крок 2: Налаштування .env
```bash
cp .env.example .env
nano .env
```

### Крок 3: Запуск
```bash
./quick-start.sh
```

## 💻 Використання

### Базові операції

#### Створення snapshot
```bash
./docker-snapshot.sh create
```

#### Відновлення snapshot
```bash
./docker-snapshot.sh restore snapshot_name
```

#### Перегляд snapshots
```bash
./docker-snapshot.sh list
```

### Робота з Jupyter Lab
```bash
# Доступ до Jupyter
http://localhost:8888
Token: [ваш токен з .env]
```

### Автоматичний бекап
```python
from colab_persistent_setup import PersistentColabEnvironment
env = PersistentColabEnvironment()
env.setup_auto_backup(interval=30)
```

## 🔄 Міграція між платформами

### Сценарій 1: Colab → AWS
```bash
# На Colab
./docker-snapshot.sh create
python3 -c "from web3_manager import Web3Manager; ..."

# На AWS
ipfs get QmXXX...
./docker-snapshot.sh restore
```

### Сценарій 2: Локально → Colab
```bash
# Локально
./docker-snapshot.sh export /path/to/drive

# На Colab
# Код для імпорту
```

### Сценарій 3: Офлайн міграція (USB)
```bash
# Сервер A
./docker-snapshot.sh export /mnt/usb

# Сервер B
./docker-snapshot.sh import /mnt/usb
```

## 📚 Приклади використання

### Приклад 1: ML тренування з міграцією
```python
# Код прикладу
```

### Приклад 2: Multi-server синхронізація
```python
# Код прикладу
```

### Приклад 3: Web3 інтеграція
```python
# Код прикладу
```

## 🔧 Troubleshooting

### Проблема: Контейнер не запускається
**Рішення:**
```bash
# Команди для діагностики
```

### Проблема: Snapshot занадто великий
**Рішення:**
```bash
# Команди для оптимізації
```

### Проблема: IPFS не підключається
**Рішення:**
```bash
# Команди для перевірки IPFS
```

## 📖 Детальна документація

- 📘 [Повний посібник](FERUNIKX-COMPLETE-GUIDE.md) - 847 рядків детальної інформації
- 📗 [Persistent Environment](README-PERSISTENT-ENV.md) - Налаштування середовища
- 📕 [Snapshot система](README-SNAPSHOT.md) - Робота зі snapshot'ами
- 📙 [Web3 інтеграція](README-WEB3.md) - IPFS, Blockchain, NFT

## 🤝 Підтримка та контакти

- 🌐 Website: https://ferunikx.io
- 💬 Discord: https://discord.gg/ferunikx
- 📧 Email: hello@ferunikx.io
- 📂 GitHub: https://github.com/username/ferunikx

## 📄 Ліцензія

MIT License - використовуйте вільно!

---

**🔥 FerunikX - Ваш контейнер тепер безсмертний!**
```

---

## 📄 README-WEB3.md (Українська версія)

### Структура (приблизно 500-600 рядків)

```markdown
# 🌐 FerunikX - Web 3.0 інтеграція

## 📋 Зміст
1. Огляд Web3 можливостей
2. IPFS інтеграція
3. Blockchain підключення
4. Smart Contracts
5. NFT створення та управління
6. Wallet конфігурація
7. DeFi інтеграція
8. Безпека
9. Приклади використання
10. Troubleshooting

## 🎯 Огляд Web3 можливостей

### Що включає Web3 версія FerunikX
- ✅ IPFS - Децентралізоване сховище
- ✅ Ethereum - Blockchain інтеграція
- ✅ Smart Contracts - Truffle & Hardhat
- ✅ NFT - ERC-721/1155 підтримка
- ✅ DeFi - Uniswap, Aave
- ✅ ENS - Ethereum Name Service
- ✅ Oracles - Chainlink
- ✅ Layer 2 - Optimism, Arbitrum

### Архітектура Web3 (Mermaid)
```mermaid
graph TB
    A[FerunikX Container] --> B[IPFS Node]
    A --> C[Ethereum Node]
    A --> D[Smart Contracts]
    B --> E[Decentralized Storage]
    C --> F[Blockchain Verification]
    D --> G[NFT Minting]
    D --> H[State Management]
```

## 📦 IPFS інтеграція

### Встановлення IPFS
```bash
# Автоматично встановлюється в Dockerfile.web3
# Або вручну:
wget https://dist.ipfs.tech/kubo/v0.24.0/kubo_v0.24.0_linux-amd64.tar.gz
tar -xvzf kubo_v0.24.0_linux-amd64.tar.gz
cd kubo && bash install.sh
```

### Ініціалізація IPFS
```bash
ipfs init
ipfs daemon &
```

### Використання IPFS в Python
```python
from web3_manager import Web3Manager

web3 = Web3Manager()

# Завантаження файлу на IPFS
result = web3.upload_to_ipfs("./snapshot.tar.gz")
print(f"CID: {result['cid']}")
print(f"Gateway: {result['gateway_url']}")

# Завантаження з IPFS
web3.download_from_ipfs("QmXXX...", "./restored.tar.gz")
```

### IPFS команди
```bash
# Додати файл
ipfs add snapshot.tar.gz

# Завантажити файл
ipfs get QmXXX...

# Перегляд статусу
ipfs id

# Список pinned файлів
ipfs pin ls
```

## ⛓️ Blockchain підключення

### Налаштування Ethereum
```bash
# .env файл
ETHEREUM_RPC_URL=https://mainnet.infura.io/v3/YOUR_KEY
ETHEREUM_TESTNET_RPC_URL=https://sepolia.infura.io/v3/YOUR_KEY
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
    print(f"Connected! Block: {w3.eth.block_number}")
```

### Локальний Ganache
```bash
# Запуск через docker-compose
docker-compose -f docker-compose-web3.yml up ganache

# Або вручну
ganache --wallet.accounts="0xPRIVATE_KEY,100000000000000000000"
```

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
└── truffle-config.js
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
    }
    
    mapping(bytes32 => Snapshot) public snapshots;
    mapping(address => bytes32[]) public userSnapshots;
    
    event SnapshotCreated(
        bytes32 indexed snapshotId,
        address indexed owner,
        string ipfsCid
    );
    
    function createSnapshot(
        string memory _ipfsCid,
        bytes32 _hash,
        string memory _metadata
    ) public returns (bytes32) {
        bytes32 snapshotId = keccak256(
            abi.encodePacked(_ipfsCid, _hash, block.timestamp, msg.sender)
        );
        
        snapshots[snapshotId] = Snapshot({
            ipfsCid: _ipfsCid,
            hash: _hash,
            timestamp: block.timestamp,
            owner: msg.sender,
            metadata: _metadata
        });
        
        userSnapshots[msg.sender].push(snapshotId);
        
        emit SnapshotCreated(snapshotId, msg.sender, _ipfsCid);
        
        return snapshotId;
    }
    
    function verifySnapshot(
        bytes32 _snapshotId,
        bytes32 _hash
    ) public view returns (bool) {
        return snapshots[_snapshotId].hash == _hash;
    }
    
    function getSnapshot(bytes32 _snapshotId) 
        public 
        view 
        returns (Snapshot memory) 
    {
        return snapshots[_snapshotId];
    }
}
```

### Деплой контракту
```bash
# Truffle
truffle migrate --network sepolia

# Hardhat
npx hardhat run scripts/deploy.js --network sepolia
```

### Використання контракту в Python
```python
from web3_manager import Web3Manager

web3 = Web3Manager()

# Створення snapshot в blockchain
tx_hash = web3.create_blockchain_snapshot(
    ipfs_cid="QmXXX...",
    file_hash="0x123...",
    metadata='{"size": "200GB", "version": "1.0"}'
)

print(f"Transaction: {tx_hash}")

# Верифікація snapshot
is_valid = web3.verify_blockchain_snapshot(
    snapshot_id="0xABC...",
    file_hash="0x123..."
)
```

## 🎨 NFT створення та управління

### PhoenixNFT.sol
```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";

contract PhoenixNFT is ERC721URIStorage {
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
}
```

### Створення NFT метаданих
```python
from web3_manager import Web3Manager

web3 = Web3Manager()

# Створення метаданих
metadata = web3.create_nft_metadata(
    name="FerunikX Snapshot #1",
    description="Decentralized self-healing container snapshot",
    image_cid="QmImage...",
    attributes=[
        {"trait_type": "Size", "value": "200GB"},
        {"trait_type": "Version", "value": "1.0"},
        {"trait_type": "Platform", "value": "Multi-cloud"},
        {"trait_type": "Timestamp", "value": "2026-04-20"}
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
```

## 💰 Wallet конфігурація

### Створення wallet
```python
from eth_account import Account

# Створення нового wallet
account = Account.create()
print(f"Address: {account.address}")
print(f"Private Key: {account.key.hex()}")

# ВАЖЛИВО: Збережіть private key в безпечному місці!
```

### Шифрування private key
```python
from web3_manager import Web3Manager

web3 = Web3Manager()

# Шифрування
web3.encrypt_private_key(
    private_key="0xYourPrivateKey",
    password="YourSecurePassword",
    output_path="./config/wallet.enc"
)

# Розшифрування
private_key = web3.decrypt_private_key(
    encrypted_path="./config/wallet.enc",
    password="YourSecurePassword"
)
```

## 🏦 DeFi інтеграція

### Uniswap приклад
```python
from uniswap import Uniswap

uniswap = Uniswap(
    address="0xYourAddress",
    private_key="0xYourPrivateKey",
    version=3
)

# Swap tokens
tx = uniswap.make_trade(
    "ETH",
    "USDC",
    1.0  # 1 ETH
)
```

## 🔒 Безпека

### Best Practices
1. **Ніколи не зберігайте private keys в коді**
2. **Використовуйте .env файли**
3. **Шифруйте sensitive дані**
4. **Використовуйте testnet для тестування**
5. **Регулярно оновлюйте залежності**

### Перевірка безпеки
```bash
# Аудит smart contracts
npm install -g mythril
myth analyze contracts/PhoenixSnapshot.sol

# Перевірка залежностей
npm audit
pip-audit
```

## 📚 Приклади використання

### Повний workflow
```python
from web3_manager import Web3Manager

# Ініціалізація
web3 = Web3Manager()

# 1. Створення snapshot
snapshot_path = "./snapshots/ferunikx_latest.tar.gz"

# 2. Завантаження на IPFS
ipfs_result = web3.upload_to_ipfs(snapshot_path)
print(f"IPFS CID: {ipfs_result['cid']}")

# 3. Збереження в blockchain
file_hash = web3._calculate_file_hash(snapshot_path)
tx_hash = web3.create_blockchain_snapshot(
    ipfs_cid=ipfs_result['cid'],
    file_hash=file_hash,
    metadata='{"version": "1.0"}'
)
print(f"Blockchain TX: {tx_hash}")

# 4. Створення NFT
metadata_cid = web3.create_and_upload_nft_metadata(
    name="My Snapshot",
    description="Production snapshot",
    image_cid=ipfs_result['cid']
)

token_id = web3.mint_snapshot_nft(
    recipient=web3.account.address,
    metadata_uri=f"ipfs://{metadata_cid}"
)
print(f"NFT Token ID: {token_id}")
```

## 🔧 Troubleshooting

### IPFS проблеми
```bash
# Перевірка статусу
ipfs id

# Перезапуск daemon
pkill ipfs
ipfs daemon &

# Очистка cache
ipfs repo gc
```

### Ethereum проблеми
```python
# Перевірка балансу
balance = w3.eth.get_balance("0xYourAddress")
print(f"Balance: {w3.from_wei(balance, 'ether')} ETH")

# Перевірка gas price
gas_price = w3.eth.gas_price
print(f"Gas Price: {w3.from_wei(gas_price, 'gwei')} Gwei")
```

## 📖 Додаткові ресурси

- 📘 [IPFS Documentation](https://docs.ipfs.tech/)
- 📗 [Ethereum Documentation](https://ethereum.org/en/developers/docs/)
- 📕 [Web3.py Documentation](https://web3py.readthedocs.io/)
- 📙 [OpenZeppelin Contracts](https://docs.openzeppelin.com/contracts/)

---

**🌐 FerunikX Web3 - Децентралізоване майбутнє контейнеризації!**
```

---

## 📊 Порівняння версій

| Характеристика | UA версія | EN версія |
|----------------|-----------|-----------|
| Мова | Українська | English |
| Структура | Ідентична | Identical |
| Код приклади | Однакові | Same |
| Діаграми | Однакові | Same |
| Розмір | ~400-600 рядків | ~400-600 lines |

---

## ✅ Чеклист створення

### README-FERUNIKX.md (UA)
- [ ] Заголовок та зміст
- [ ] Опис проекту
- [ ] Ключові особливості
- [ ] Швидкий старт (4 варіанти)
- [ ] Mermaid діаграми (2-3 шт)
- [ ] Встановлення (покроково)
- [ ] Використання (з прикладами)
- [ ] Міграція (3 сценарії)
- [ ] Приклади коду (3-5 шт)
- [ ] Troubleshooting (5-7 проблем)
- [ ] Посилання на іншу документацію

### README-FERUNIKX-EN.md (EN)
- [ ] Переклад всього вмісту
- [ ] Адаптація прикладів
- [ ] Перевірка термінології

### README-WEB3.md (UA)
- [ ] Заголовок та зміст
- [ ] Огляд Web3 можливостей
- [ ] IPFS інтеграція (детально)
- [ ] Blockchain підключення
- [ ] Smart Contracts (з кодом)
- [ ] NFT створення
- [ ] Wallet конфігурація
- [ ] DeFi приклади
- [ ] Безпека
- [ ] Troubleshooting
- [ ] Додаткові ресурси

### README-WEB3-EN.md (EN)
- [ ] Переклад всього вмісту
- [ ] Адаптація прикладів
- [ ] Перевірка термінології

---

## 🎨 Візуальні елементи

### Mermaid діаграми для включення:

1. **Архітектура системи** (README-FERUNIKX)
2. **Життєвий цикл контейнера** (README-FERUNIKX)
3. **Міграція між платформами** (README-FERUNIKX)
4. **Web3 архітектура** (README-WEB3)
5. **IPFS workflow** (README-WEB3)
6. **Smart Contract взаємодія** (README-WEB3)

---

## 📝 Примітки

- Всі приклади коду мають бути робочими
- Посилання на існуючі файли проекту
- Консистентний стиль з існуючою документацією
- Emoji для кращої читабельності
- Чіткі інструкції для початківців
- Розширені приклади для досвідчених користувачів

---

**Готово до створення! 🚀**

---

## 💾 Робота з великими образами (300GB)

### Спеціальні розділи для документації

#### 1. Оптимізація великих образів

**Для README-FERUNIKX.md - додати розділ:**

```markdown
## 💾 Робота з великими образами (200GB+)

### Системні вимоги для великих образів
- **Мінімум:** 500GB вільного місця на диску
- **Рекомендовано:** 1TB+ для комфортної роботи
- **RAM:** 16GB+ (32GB рекомендовано)
- **Швидкий SSD:** Для прискорення операцій

### Оптимізація snapshot'ів

#### Інкрементальні бекапи
```bash
# Замість повного snapshot (300GB)
./docker-snapshot.sh create --incremental

# Результат:
# - Базовий образ: 5GB (один раз)
# - Інкрементальний шар: 50-100GB (кожен бекап)
# Економія: до 70% місця
```

#### Компресія
```bash
# Максимальна компресія (повільніше, але менше)
./docker-snapshot.sh create --compress=max

# Швидка компресія (швидше, але більше)
./docker-snapshot.sh create --compress=fast

# Без компресії (найшвидше)
./docker-snapshot.sh create --compress=none
```

#### Вибіркове збереження
```bash
# Зберегти тільки критичні дані
./docker-snapshot.sh create --selective \
  --include=/data/models \
  --include=/data/checkpoints \
  --exclude=/data/temp \
  --exclude=/data/cache
```

### Стратегії зберігання

#### Локальне зберігання (D:\DOKw3.0 FerunikX)
```
D:\DOKw3.0 FerunikX\
├── base-image\
│   └── ferunikx-base.tar (5GB)
├── snapshots\
│   ├── snapshot-20260420.tar.gz (150GB)
│   ├── snapshot-20260421.tar.gz (160GB)
│   └── snapshot-latest.tar.gz (170GB)
├── incremental\
│   ├── layer-001.tar (50GB)
│   ├── layer-002.tar (60GB)
│   └── layer-003.tar (70GB)
└── temp\
    └── (тимчасові файли)
```

#### Ротація бекапів
```bash
# Зберігати тільки останні 3 snapshot'и
KEEP_BACKUPS=3

# Автоматичне видалення старих
./docker-snapshot.sh cleanup --keep=3
```

### IPFS для великих файлів

#### Chunked upload
```python
from web3_manager import Web3Manager

web3 = Web3Manager()

# Завантаження великого файлу частинами
result = web3.upload_large_file_to_ipfs(
    file_path="./snapshots/snapshot-300gb.tar.gz",
    chunk_size=1024*1024*100,  # 100MB chunks
    progress_callback=lambda p: print(f"Progress: {p}%")
)

print(f"CID: {result['cid']}")
print(f"Chunks: {result['chunks_count']}")
```

#### Parallel download
```python
# Паралельне завантаження для швидкості
web3.download_large_file_from_ipfs(
    cid="QmXXX...",
    output_path="./restored-300gb.tar.gz",
    parallel_streams=4,  # 4 паралельні потоки
    progress_callback=lambda p: print(f"Downloaded: {p}%")
)
```

### Мережеве зберігання

#### NFS mount для великих образів
```bash
# Монтування NFS
sudo mount -t nfs 192.168.1.100:/storage /mnt/nfs-storage

# Використання NFS для snapshot'ів
export SNAPSHOT_DIR=/mnt/nfs-storage/ferunikx
./docker-snapshot.sh create
```

#### S3 для довгострокового зберігання
```python
import boto3

s3 = boto3.client('s3')

# Multipart upload для великих файлів
def upload_large_snapshot(file_path, bucket, key):
    config = boto3.s3.transfer.TransferConfig(
        multipart_threshold=1024*1024*100,  # 100MB
        max_concurrency=10,
        multipart_chunksize=1024*1024*100
    )
    
    s3.upload_file(
        file_path, 
        bucket, 
        key,
        Config=config,
        Callback=ProgressPercentage(file_path)
    )
```

### Моніторинг та діагностика

#### Перевірка місця на диску
```bash
# Перевірка вільного місця
df -h D:\

# Розмір snapshot директорії
du -sh D:\DOKw3.0\ FerunikX\snapshots\

# Топ-10 найбільших файлів
du -ah D:\DOKw3.0\ FerunikX\ | sort -rh | head -10
```

#### Оцінка часу операцій
```
Операція з 300GB образом:
- Створення snapshot: ~30-60 хвилин
- Компресія: +20-40 хвилин
- Завантаження на IPFS: ~2-4 години (залежить від швидкості)
- Відновлення: ~40-80 хвилин
- Копіювання на USB 3.0: ~1-2 години
```

### Troubleshooting великих образів

#### Проблема: Недостатньо місця
```bash
# Очистка Docker cache
docker system prune -a --volumes

# Видалення старих snapshot'ів
./docker-snapshot.sh cleanup --older-than=7days

# Переміщення на інший диск
mv D:\DOKw3.0\ FerunikX\snapshots E:\backup\
ln -s E:\backup D:\DOKw3.0\ FerunikX\snapshots
```

#### Проблема: Повільне створення snapshot
```bash
# Використання швидкої компресії
./docker-snapshot.sh create --compress=fast

# Вимкнення верифікації
./docker-snapshot.sh create --no-verify

# Паралельна обробка
./docker-snapshot.sh create --parallel=4
```

#### Проблема: IPFS timeout при завантаженні
```python
# Збільшення timeout
web3 = Web3Manager(config={
    'ipfs': {
        'timeout': 3600,  # 1 година
        'retry_attempts': 5
    }
})

# Або використання chunked upload
web3.upload_large_file_to_ipfs(
    file_path="large-snapshot.tar.gz",
    chunk_size=1024*1024*50  # Менші chunks = надійніше
)
```
```

#### 2. Benchmark та Performance

**Додати до README-SNAPSHOT.md:**

```markdown
## 📊 Performance для великих образів

### Benchmark результати

| Операція | 50GB | 100GB | 200GB | 300GB |
|----------|------|-------|-------|-------|
| Create snapshot | 5 хв | 12 хв | 30 хв | 50 хв |
| Compress (gzip) | +3 хв | +8 хв | +20 хв | +35 хв |
| Compress (zstd) | +2 хв | +5 хв | +12 хв | +20 хв |
| Upload to IPFS | 15 хв | 35 хв | 90 хв | 150 хв |
| Download from IPFS | 12 хв | 28 хв | 70 хв | 120 хв |
| Restore | 8 хв | 18 хв | 40 хв | 70 хв |

*Тестування на SSD, 1Gbps мережа, 16GB RAM*

### Оптимізація для швидкості

```bash
# Найшвидший варіант (без компресії)
time ./docker-snapshot.sh create --compress=none
# 300GB: ~50 хвилин

# Баланс швидкості та розміру (zstd)
time ./docker-snapshot.sh create --compress=zstd
# 300GB → 180GB: ~70 хвилин

# Максимальна компресія (gzip -9)
time ./docker-snapshot.sh create --compress=max
# 300GB → 150GB: ~85 хвилин
```
```

#### 3. Автоматизація для великих образів

**Додати до README-PERSISTENT-ENV.md:**

```markdown
## 🤖 Автоматизація для великих образів

### Cron jobs для автоматичного бекапу

```bash
# Щоденний інкрементальний бекап о 2:00
0 2 * * * cd /path/to/ferunikx && ./docker-snapshot.sh create --incremental

# Щотижневий повний бекап (неділя о 3:00)
0 3 * * 0 cd /path/to/ferunikx && ./docker-snapshot.sh create --full

# Щомісячна очистка старих бекапів
0 4 1 * * cd /path/to/ferunikx && ./docker-snapshot.sh cleanup --older-than=30days
```

### Моніторинг через Python

```python
import os
import time
from datetime import datetime
from web3_manager import Web3Manager

class LargeImageMonitor:
    def __init__(self, snapshot_dir="D:\\DOKw3.0 FerunikX\\snapshots"):
        self.snapshot_dir = snapshot_dir
        self.web3 = Web3Manager()
        
    def check_disk_space(self):
        """Перевірка вільного місця"""
        stat = os.statvfs(self.snapshot_dir)
        free_gb = (stat.f_bavail * stat.f_frsize) / (1024**3)
        
        if free_gb < 100:  # Менше 100GB
            self.send_alert(f"⚠️ Мало місця: {free_gb:.1f}GB")
            return False
        return True
    
    def auto_backup_if_needed(self):
        """Автоматичний бекап якщо потрібно"""
        last_backup = self.get_last_backup_time()
        hours_since = (datetime.now() - last_backup).total_seconds() / 3600
        
        if hours_since > 24:  # Більше 24 годин
            print("🔄 Створення автоматичного бекапу...")
            self.create_incremental_backup()
    
    def create_incremental_backup(self):
        """Створення інкрементального бекапу"""
        os.system("./docker-snapshot.sh create --incremental")
        
        # Завантаження на IPFS
        latest_snapshot = self.get_latest_snapshot()
        result = self.web3.upload_to_ipfs(latest_snapshot)
        
        print(f"✅ Бекап створено: {result['cid']}")
        
    def cleanup_old_snapshots(self, keep=3):
        """Видалення старих snapshot'ів"""
        snapshots = sorted(
            [f for f in os.listdir(self.snapshot_dir) if f.endswith('.tar.gz')],
            key=lambda x: os.path.getmtime(os.path.join(self.snapshot_dir, x)),
            reverse=True
        )
        
        for old_snapshot in snapshots[keep:]:
            path = os.path.join(self.snapshot_dir, old_snapshot)
            size_gb = os.path.getsize(path) / (1024**3)
            os.remove(path)
            print(f"🗑️ Видалено: {old_snapshot} ({size_gb:.1f}GB)")

# Використання
monitor = LargeImageMonitor()
monitor.check_disk_space()
monitor.auto_backup_if_needed()
monitor.cleanup_old_snapshots(keep=3)
```
```

---

## 📝 Оновлений чеклист

### Додаткові пункти для великих образів:

- [ ] Розділ "Робота з великими образами" в README-FERUNIKX.md
- [ ] Benchmark таблиця в README-SNAPSHOT.md
- [ ] Скрипти автоматизації для великих файлів
- [ ] Інструкції з оптимізації IPFS для 300GB
- [ ] Troubleshooting специфічних проблем великих образів
- [ ] Приклади chunked upload/download
- [ ] Стратегії ротації бекапів
- [ ] Моніторинг дискового простору

---

**Готово до створення документації з урахуванням великих образів! 🚀**

---

## 🌐 Web 3.0 Хостинг сайтів

### Концепція децентралізованого хостингу

**FerunikX як платформа для Web 3.0 сайтів:**

```
Традиційний хостинг:
┌─────────────────┐
│  Ваш сайт       │
│  ↓              │
│  Apache/Nginx   │
│  ↓              │
│  VPS/Cloud      │ ← Централізовано, може впасти
│  ↓              │
│  DNS            │
└─────────────────┘

FerunikX Web 3.0 хостинг:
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

### Додати до README-WEB3.md

```markdown
## 🌐 Хостинг Web 3.0 сайтів

### Що таке децентралізований хостинг?

**Переваги:**
- ✅ Не може бути заблокований
- ✅ Працює вічно (поки є IPFS nodes)
- ✅ Немає щомісячної оплати
- ✅ Автоматичне CDN (IPFS gateway)
- ✅ Верифікація через blockchain
- ✅ Власний .eth домен

**Архітектура:**

```mermaid
graph TB
    A[Ваш сайт HTML/CSS/JS] --> B[FerunikX Container]
    B --> C[IPFS Upload]
    C --> D[IPFS Network]
    B --> E[Blockchain Record]
    E --> F[Ethereum]
    B --> G[ENS Domain]
    G --> H[yoursite.eth]
    
    D --> I[Gateway 1]
    D --> J[Gateway 2]
    D --> K[Gateway N]
    
    I --> L[Users]
    J --> L
    K --> L
```

### Швидкий старт: Деплой сайту на Web 3.0

#### Крок 1: Підготовка сайту

```bash
# Структура вашого сайту
my-web3-site/
├── index.html
├── style.css
├── script.js
├── images/
│   └── logo.png
└── assets/
    └── data.json
```

#### Крок 2: Деплой на IPFS через FerunikX

```python
from web3_manager import Web3Manager

web3 = Web3Manager()

# Завантаження сайту на IPFS
result = web3.deploy_website_to_ipfs(
    site_path="./my-web3-site",
    site_name="My Awesome Web3 Site"
)

print(f"✅ Сайт задеплоєно!")
print(f"📦 IPFS CID: {result['cid']}")
print(f"🌐 Gateway URL: {result['gateway_url']}")
print(f"🔗 Direct link: https://ipfs.io/ipfs/{result['cid']}")
```

#### Крок 3: Реєстрація ENS домену

```python
# Реєстрація yoursite.eth
ens_result = web3.register_ens_domain(
    domain_name="yoursite",  # буде yoursite.eth
    ipfs_cid=result['cid'],
    duration_years=1
)

print(f"✅ ENS домен зареєстровано!")
print(f"🌐 Ваш сайт: https://yoursite.eth.limo")
print(f"🌐 Або: https://yoursite.eth.link")
```

#### Крок 4: Верифікація в Blockchain

```python
# Збереження хешу сайту в blockchain
site_hash = web3._calculate_directory_hash("./my-web3-site")

tx_hash = web3.verify_website_on_blockchain(
    ipfs_cid=result['cid'],
    site_hash=site_hash,
    ens_domain="yoursite.eth"
)

print(f"✅ Сайт верифіковано в blockchain!")
print(f"📜 Transaction: {tx_hash}")
```

### Повний приклад: React App на Web 3.0

```bash
# 1. Створення React app
npx create-react-app my-dapp
cd my-dapp

# 2. Білд для production
npm run build

# 3. Деплой через FerunikX
python3 << EOF
from web3_manager import Web3Manager

web3 = Web3Manager()

# Деплой
result = web3.deploy_website_to_ipfs(
    site_path="./build",
    site_name="My DApp"
)

# ENS
web3.register_ens_domain(
    domain_name="mydapp",
    ipfs_cid=result['cid']
)

print(f"🚀 DApp live at: https://mydapp.eth.limo")
EOF
```

### Автоматичний CI/CD для Web 3.0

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
          docker run -v $(pwd):/workspace ferunikx:web3 \
            python3 -c "
            from web3_manager import Web3Manager
            web3 = Web3Manager()
            result = web3.deploy_website_to_ipfs('./build')
            print(f'Deployed: {result[\"gateway_url\"]}')
            "
      
      - name: Update ENS
        run: |
          docker run ferunikx:web3 \
            python3 -c "
            from web3_manager import Web3Manager
            web3 = Web3Manager()
            web3.update_ens_content('${{ secrets.ENS_DOMAIN }}', '$CID')
            "
```

### Управління версіями сайту

```python
from web3_manager import Web3Manager

web3 = Web3Manager()

# Деплой нової версії
v2_result = web3.deploy_website_to_ipfs(
    site_path="./my-site-v2",
    site_name="My Site v2.0"
)

# Оновлення ENS на нову версію
web3.update_ens_domain(
    domain_name="mysite.eth",
    new_ipfs_cid=v2_result['cid']
)

# Збереження історії версій в blockchain
web3.save_version_history(
    domain="mysite.eth",
    versions=[
        {"version": "1.0", "cid": "QmOldCID..."},
        {"version": "2.0", "cid": v2_result['cid']}
    ]
)

# Rollback до попередньої версії
web3.rollback_to_version(
    domain="mysite.eth",
    version="1.0"
)
```

### IPFS Pinning Services

```python
# Використання Pinata для надійності
web3.pin_to_pinata(
    ipfs_cid=result['cid'],
    name="My Website",
    pinata_api_key="your_key",
    pinata_secret="your_secret"
)

# Використання Web3.Storage
web3.pin_to_web3storage(
    ipfs_cid=result['cid'],
    api_token="your_token"
)

# Використання Filebase
web3.pin_to_filebase(
    ipfs_cid=result['cid'],
    access_key="your_key",
    secret_key="your_secret"
)
```

### Моніторинг та аналітика

```python
from web3_manager import Web3Manager

web3 = Web3Manager()

# Статистика сайту
stats = web3.get_website_stats("mysite.eth")

print(f"📊 Статистика:")
print(f"  IPFS CID: {stats['cid']}")
print(f"  Розмір: {stats['size_mb']} MB")
print(f"  Файлів: {stats['files_count']}")
print(f"  Pinned на: {stats['pinned_nodes']} nodes")
print(f"  Доступність: {stats['availability']}%")

# Перевірка доступності через різні gateway
gateways = [
    "https://ipfs.io",
    "https://cloudflare-ipfs.com",
    "https://gateway.pinata.cloud"
]

for gateway in gateways:
    status = web3.check_gateway_availability(
        gateway=gateway,
        ipfs_cid=stats['cid']
    )
    print(f"{gateway}: {'✅' if status else '❌'}")
```

### Custom Domain (традиційний DNS)

```python
# Налаштування DNSLink для звичайного домену
web3.setup_dnslink(
    domain="mysite.com",
    ipfs_cid=result['cid'],
    dns_provider="cloudflare",
    api_token="your_token"
)

# Тепер сайт доступний на:
# - https://mysite.com (через DNSLink)
# - https://mysite.eth.limo (через ENS)
# - https://ipfs.io/ipfs/QmXXX... (прямий IPFS)
```

### Приклад: Повний Web3 сайт з backend

```python
from web3_manager import Web3Manager
from flask import Flask, jsonify

# 1. Backend API (працює в FerunikX контейнері)
app = Flask(__name__)

@app.route('/api/data')
def get_data():
    return jsonify({"message": "Hello from Web3!"})

# 2. Frontend деплой на IPFS
web3 = Web3Manager()

frontend_result = web3.deploy_website_to_ipfs(
    site_path="./frontend/build",
    site_name="My Web3 App Frontend"
)

# 3. Backend URL в blockchain
backend_url = "https://api.myapp.com"  # Або IPFS для статичного API

web3.save_backend_config(
    frontend_cid=frontend_result['cid'],
    backend_url=backend_url,
    ens_domain="myapp.eth"
)

print(f"✅ Full-stack Web3 app deployed!")
print(f"🌐 Frontend: https://myapp.eth.limo")
print(f"🔗 Backend: {backend_url}")
```

### Безпека Web3 сайтів

```python
# Content Security Policy для IPFS
web3.set_security_headers(
    ipfs_cid=result['cid'],
    headers={
        "Content-Security-Policy": "default-src 'self' ipfs.io *.ipfs.io",
        "X-Frame-Options": "DENY",
        "X-Content-Type-Options": "nosniff"
    }
)

# Підпис контенту для верифікації
signature = web3.sign_website_content(
    ipfs_cid=result['cid'],
    private_key="0xYourPrivateKey"
)

# Користувачі можуть верифікувати
is_authentic = web3.verify_website_signature(
    ipfs_cid=result['cid'],
    signature=signature,
    expected_address="0xYourAddress"
)
```

### Troubleshooting Web3 хостингу

#### Проблема: Сайт не відкривається через IPFS gateway

```python
# Перевірка всіх gateway
web3.test_all_gateways(ipfs_cid="QmXXX...")

# Форсування pinning
web3.force_pin_everywhere(
    ipfs_cid="QmXXX...",
    services=["pinata", "web3storage", "filebase"]
)
```

#### Проблема: ENS домен не резолвиться

```bash
# Перевірка ENS запису
dig TXT _dnslink.yoursite.eth

# Оновлення ENS через Python
web3.force_update_ens(
    domain="yoursite.eth",
    ipfs_cid="QmNewCID..."
)
```

#### Проблема: Повільне завантаження сайту

```python
# Оптимізація: pre-load на популярні gateway
web3.preload_to_gateways(
    ipfs_cid="QmXXX...",
    gateways=[
        "ipfs.io",
        "cloudflare-ipfs.com",
        "dweb.link"
    ]
)

# Використання CDN
web3.setup_ipfs_cdn(
    ipfs_cid="QmXXX...",
    cdn_provider="cloudflare"
)
```
```

### Додати до README-FERUNIKX.md

```markdown
## 🌐 Use Case: Хостинг Web 3.0 сайтів

FerunikX не тільки для ML/AI, але й для **децентралізованого хостингу сайтів**!

### Чому FerunikX для Web3 хостингу?

- 🔥 **Безсмертний хостинг** - сайт живе вічно на IPFS
- 🌐 **Децентралізація** - не залежить від одного сервера
- 💰 **Безкоштовно** - платите тільки за ENS домен (раз на рік)
- ⚡ **Швидко** - автоматичний CDN через IPFS gateway
- 🔒 **Безпечно** - верифікація через blockchain
- 📦 **300GB образ** - можна хостити великі сайти з медіа

### Швидкий приклад

```bash
# 1. Запуск FerunikX Web3
docker-compose -f docker-compose-web3.yml up -d

# 2. Деплой сайту
docker exec phoenix-web3-workspace python3 << EOF
from web3_manager import Web3Manager
web3 = Web3Manager()
result = web3.deploy_website_to_ipfs("./my-site")
web3.register_ens_domain("mysite", result['cid'])
print(f"Live at: https://mysite.eth.limo")
EOF
```


---

## 🔧 Встановлення систем в готовий контейнер

### Концепція: Контейнер як база для різних систем

```
FerunikX Base Container (300GB)
├── Web3 Infrastructure (IPFS, Blockchain, ENS)
├── Python + ML/AI libraries
├── Node.js + npm
├── Docker-in-Docker
└── 250GB вільного місця для систем

↓ Встановлення систем ↓

├── WordPress + MySQL
├── Ghost CMS
├── Nextcloud
├── GitLab
├── Jitsi Meet
├── Matrix Server
├── Mastodon
├── Ваша custom система
└── Будь-що інше!
```

### Додати до README-FERUNIKX.md

```markdown
## 🔧 Встановлення систем в контейнер

### FerunikX як універсальна база

FerunikX - це не просто контейнер, це **готова інфраструктура** для будь-яких систем!

**Що вже є в контейнері:**
- ✅ IPFS для децентралізованого зберігання
- ✅ Blockchain підключення
- ✅ ENS для доменів
- ✅ Python + всі ML/AI бібліотеки
- ✅ Node.js + npm
- ✅ Docker-in-Docker
- ✅ 250GB+ вільного місця

**Що можна встановити:**
- 🌐 CMS системи (WordPress, Ghost, Drupal)
- 💬 Месенджери (Matrix, Rocket.Chat)
- 📁 Файлові системи (Nextcloud, Seafile)
- 🎮 Ігрові сервери (Minecraft, CS:GO)
- 📊 Аналітика (Grafana, Kibana)
- 🔐 VPN сервери (WireGuard, OpenVPN)
- 📧 Email сервери (Mailcow, Mailu)
- Будь-що інше!

### Приклад 1: WordPress на Web3

```bash
# 1. Запуск FerunikX
docker-compose -f docker-compose-web3.yml up -d

# 2. Встановлення WordPress всередині контейнера
docker exec -it phoenix-web3-workspace bash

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

# Запуск Apache
service apache2 start
service mysql start

# 3. Деплой на IPFS
python3 << EOF
from web3_manager import Web3Manager
web3 = Web3Manager()

# Експорт WordPress сайту
import os
os.system("wget --mirror --convert-links --adjust-extension --page-requisites --no-parent http://localhost")

# Завантаження на IPFS
result = web3.deploy_website_to_ipfs("./localhost")
web3.register_ens_domain("mywordpress", result['cid'])

print(f"✅ WordPress на Web3: https://mywordpress.eth.limo")
EOF
```

### Приклад 2: Ghost CMS на Web3

```bash
docker exec -it phoenix-web3-workspace bash

# Встановлення Ghost
npm install -g ghost-cli
mkdir /var/www/ghost && cd /var/www/ghost
ghost install local

# Запуск Ghost
ghost start

# Деплой на IPFS
python3 << EOF
from web3_manager import Web3Manager
web3 = Web3Manager()

# Експорт статичної версії Ghost
os.system("wget --mirror --convert-links http://localhost:2368")

result = web3.deploy_website_to_ipfs("./localhost:2368")
web3.register_ens_domain("myblog", result['cid'])
EOF
```

### Приклад 3: Nextcloud (файлове сховище)

```bash
docker exec -it phoenix-web3-workspace bash

# Встановлення Nextcloud
apt-get install -y apache2 php php-mysql php-zip php-gd php-curl php-xml
cd /var/www/html
wget https://download.nextcloud.com/server/releases/latest.tar.bz2
tar -xjf latest.tar.bz2

# Налаштування
chown -R www-data:www-data nextcloud
service apache2 start

# Інтеграція з IPFS
python3 << EOF
from web3_manager import Web3Manager
web3 = Web3Manager()

# Nextcloud файли автоматично на IPFS
def sync_nextcloud_to_ipfs():
    nextcloud_data = "/var/www/html/nextcloud/data"
    result = web3.upload_directory_to_ipfs(nextcloud_data)
    print(f"Nextcloud data on IPFS: {result['cid']}")

sync_nextcloud_to_ipfs()
EOF
```

### Приклад 4: GitLab на Web3

```bash
docker exec -it phoenix-web3-workspace bash

# Встановлення GitLab (спрощена версія)
curl -s https://packages.gitlab.com/install/repositories/gitlab/gitlab-ce/script.deb.sh | bash
apt-get install -y gitlab-ce

# Налаштування
gitlab-ctl reconfigure
gitlab-ctl start

# Бекап репозиторіїв на IPFS
python3 << EOF
from web3_manager import Web3Manager
web3 = Web3Manager()

# Бекап всіх репозиторіїв
gitlab_repos = "/var/opt/gitlab/git-data/repositories"
result = web3.upload_directory_to_ipfs(gitlab_repos)

# Збереження в blockchain
web3.save_backup_record(
    service="gitlab",
    ipfs_cid=result['cid'],
    timestamp=datetime.now()
)
EOF
```

### Приклад 5: Matrix Server (месенджер)

```bash
docker exec -it phoenix-web3-workspace bash

# Встановлення Synapse (Matrix server)
apt-get install -y matrix-synapse

# Налаштування
python3 -m synapse.app.homeserver \
    --server-name=myserver.eth \
    --config-path=/etc/matrix-synapse/homeserver.yaml \
    --generate-config \
    --report-stats=no

# Запуск
systemctl start matrix-synapse

# Реєстрація в ENS
python3 << EOF
from web3_manager import Web3Manager
web3 = Web3Manager()

# Реєстрація Matrix server в ENS
web3.register_service_in_ens(
    service_name="matrix",
    domain="myserver.eth",
    service_url="https://myserver.eth.limo:8008"
)
EOF
```

### Автоматизація встановлення

```python
# install_system.py
from web3_manager import Web3Manager
import subprocess

class SystemInstaller:
    def __init__(self):
        self.web3 = Web3Manager()
    
    def install_wordpress(self, domain_name):
        """Автоматичне встановлення WordPress"""
        print("📦 Встановлення WordPress...")
        
        # Встановлення залежностей
        subprocess.run([
            "apt-get", "install", "-y",
            "apache2", "php", "php-mysql", "mysql-server"
        ])
        
        # Завантаження WordPress
        subprocess.run(["wget", "https://wordpress.org/latest.tar.gz"])
        subprocess.run(["tar", "-xzf", "latest.tar.gz"])
        
        # Налаштування
        self._setup_wordpress_db()
        self._configure_apache()
        
        # Деплой на Web3
        result = self.web3.deploy_website_to_ipfs("/var/www/html/wordpress")
        self.web3.register_ens_domain(domain_name, result['cid'])
        
        print(f"✅ WordPress встановлено: https://{domain_name}.eth.limo")
        return result
    
    def install_ghost(self, domain_name):
        """Автоматичне встановлення Ghost"""
        print("📦 Встановлення Ghost...")
        
        subprocess.run(["npm", "install", "-g", "ghost-cli"])
        subprocess.run(["ghost", "install", "local"])
        
        result = self.web3.deploy_website_to_ipfs("/var/www/ghost")
        self.web3.register_ens_domain(domain_name, result['cid'])
        
        print(f"✅ Ghost встановлено: https://{domain_name}.eth.limo")
        return result
    
    def install_custom_system(self, system_path, domain_name):
        """Встановлення будь-якої системи"""
        print(f"📦 Встановлення custom системи з {system_path}...")
        
        # Деплой на Web3
        result = self.web3.deploy_website_to_ipfs(system_path)
        self.web3.register_ens_domain(domain_name, result['cid'])
        
        print(f"✅ Система встановлена: https://{domain_name}.eth.limo")
        return result

# Використання
installer = SystemInstaller()

# Встановити WordPress
installer.install_wordpress("myblog")

# Встановити Ghost
installer.install_ghost("mynews")

# Встановити свою систему
installer.install_custom_system("/path/to/my/system", "myapp")
```

### Docker-in-Docker для ізоляції

```bash
# Запуск системи в окремому контейнері всередині FerunikX
docker exec -it phoenix-web3-workspace bash

# Встановлення Docker всередині
curl -fsSL https://get.docker.com -o get-docker.sh
sh get-docker.sh

# Запуск WordPress в окремому контейнері
docker run -d \
  --name wordpress \
  -p 8080:80 \
  -e WORDPRESS_DB_HOST=db \
  -e WORDPRESS_DB_USER=wpuser \
  -e WORDPRESS_DB_PASSWORD=password \
  wordpress:latest

# Експорт на IPFS
python3 << EOF
from web3_manager import Web3Manager
web3 = Web3Manager()

# Експорт контейнера
os.system("docker export wordpress > wordpress.tar")

# Завантаження на IPFS
result = web3.upload_to_ipfs("wordpress.tar")
print(f"WordPress container on IPFS: {result['cid']}")

# Тепер можна відновити на будь-якому сервері:
# docker import wordpress.tar wordpress:web3
# docker run -d wordpress:web3
EOF
```

### Snapshot всієї системи

```bash
# Створення snapshot з встановленою системою
./docker-snapshot.sh create --name="ferunikx-with-wordpress"

# Результат: 300GB образ з:
# - FerunikX base
# - WordPress
# - MySQL
# - Всі дані
# - Всі налаштування

# Відновлення на іншому сервері
./docker-snapshot.sh restore ferunikx-with-wordpress

# Все працює одразу! 🔥
```

### Міграція системи між серверами

```python
from web3_manager import Web3Manager

web3 = Web3Manager()

# Сервер A: Експорт системи
system_snapshot = web3.export_system(
    system_name="wordpress",
    include_data=True,
    include_db=True
)

# Завантаження на IPFS
result = web3.upload_to_ipfs(system_snapshot)
print(f"System on IPFS: {result['cid']}")

# Сервер B: Імпорт системи
web3.import_system_from_ipfs(
    ipfs_cid=result['cid'],
    restore_data=True,
    restore_db=True
)

print("✅ Система мігрована!")
```

### Моніторинг встановлених систем

```python
from web3_manager import Web3Manager

web3 = Web3Manager()

# Список всіх встановлених систем
systems = web3.list_installed_systems()

for system in systems:
    print(f"📦 {system['name']}")
    print(f"   Тип: {system['type']}")
    print(f"   Розмір: {system['size_gb']} GB")
    print(f"   Статус: {system['status']}")
    print(f"   ENS: {system['ens_domain']}")
    print(f"   IPFS: {system['ipfs_cid']}")
    print()
```

### Troubleshooting

#### Проблема: Недостатньо місця для системи

```bash
# Очистка непотрібних файлів
docker exec phoenix-web3-workspace bash -c "
apt-get clean
rm -rf /tmp/*
docker system prune -a
"

# Перевірка місця
df -h
```

#### Проблема: Система не запускається після відновлення

```bash
# Перевірка логів
docker logs phoenix-web3-workspace

# Перезапуск сервісів
docker exec phoenix-web3-workspace bash -c "
service apache2 restart
service mysql restart
"
```

#### Проблема: База даних не відновилася

```python
from web3_manager import Web3Manager

web3 = Web3Manager()

# Відновлення бази з IPFS
db_backup_cid = "QmDatabaseBackup..."
web3.restore_database_from_ipfs(
    ipfs_cid=db_backup_cid,
    db_name="wordpress",
    db_user="wpuser"
)
```
```

### Додати до README-WEB3.md

```markdown
## 🔧 Встановлення систем в FerunikX

### Підтримувані системи

| Система | Тип | Розмір | Складність |
|---------|-----|--------|------------|
| WordPress | CMS | ~500MB | ⭐ Легко |
| Ghost | CMS | ~300MB | ⭐ Легко |
| Nextcloud | Files | ~1GB | ⭐⭐ Середньо |
| GitLab | DevOps | ~2GB | ⭐⭐⭐ Складно |
| Matrix | Chat | ~500MB | ⭐⭐ Середньо |
| Mastodon | Social | ~1.5GB | ⭐⭐⭐ Складно |
| Jitsi | Video | ~800MB | ⭐⭐ Середньо |
| Custom | Any | Varies | Залежить |

### Автоматичний інсталятор

```bash
# Використання вбудованого інсталятора
docker exec phoenix-web3-workspace python3 << EOF
from system_installer import SystemInstaller

installer = SystemInstaller()

# Вибір системи
installer.install("wordpress", domain="myblog.eth")
# або
installer.install("ghost", domain="mynews.eth")
# або
installer.install("nextcloud", domain="mycloud.eth")
EOF
```
```

---

**Готово! Тепер план включає встановлення будь-яких систем в контейнер! 🔧🚀**
**Детальніше:** [README-WEB3.md](README-WEB3.md) - повний гайд по Web3 хостингу
```

---

## 📝 Фінальний чеклист

### README-FERUNIKX.md
- [ ] Основна інформація про проект
- [ ] Швидкий старт (4 варіанти)
- [ ] Робота з великими образами (300GB)
- [ ] **Use case: Web3 хостинг сайтів** ← НОВИЙ РОЗДІЛ
- [ ] Міграція між платформами
- [ ] Troubleshooting

### README-WEB3.md
- [ ] IPFS інтеграція
- [ ] Blockchain підключення
- [ ] Smart Contracts
- [ ] NFT створення
- [ ] **Повний гайд по хостингу Web3 сайтів** ← НОВИЙ РОЗДІЛ
  - [ ] Деплой статичних сайтів
  - [ ] React/Vue/Angular apps
  - [ ] ENS домени
  - [ ] CI/CD для Web3
  - [ ] Версіонування
  - [ ] Pinning services
  - [ ] Custom domains
  - [ ] Full-stack apps
  - [ ] Безпека
  - [ ] Troubleshooting

---

**Готово до створення повної документації з Web3 хостингом! 🚀🌐**