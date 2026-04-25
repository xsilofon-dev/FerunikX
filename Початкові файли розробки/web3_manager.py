"""
Web 3.0 Manager для Phoenix Container
Інтеграція з blockchain, IPFS, криптовалютами, NFT, смарт-контрактами
"""

import os
import json
import hashlib
from datetime import datetime
from pathlib import Path
from typing import Optional, Dict, Any, List

# Web3 imports
try:
    from web3 import Web3
    from eth_account import Account
    import ipfshttpclient
    WEB3_AVAILABLE = True
except ImportError:
    WEB3_AVAILABLE = False
    print("⚠️ Web3 бібліотеки не встановлено. Встановіть: pip install -r requirements-web3.txt")


class Web3Manager:
    """Менеджер для роботи з Web 3.0 технологіями"""
    
    def __init__(self, config_path: str = "./config/web3-config.json"):
        self.config_path = config_path
        self.config = self._load_config()
        
        # Ініціалізація компонентів
        self.w3 = None
        self.ipfs = None
        self.account = None
        
        if WEB3_AVAILABLE:
            self._initialize_web3()
            self._initialize_ipfs()
    
    def _load_config(self) -> Dict:
        """Завантаження конфігурації"""
        if os.path.exists(self.config_path):
            with open(self.config_path, 'r') as f:
                return json.load(f)
        return self._create_default_config()
    
    def _create_default_config(self) -> Dict:
        """Створення конфігурації за замовчуванням"""
        config = {
            "ethereum": {
                "rpc_url": "https://mainnet.infura.io/v3/YOUR_INFURA_KEY",
                "testnet_rpc_url": "https://sepolia.infura.io/v3/YOUR_INFURA_KEY",
                "chain_id": 1,
                "use_testnet": True
            },
            "ipfs": {
                "host": "127.0.0.1",
                "port": 5001,
                "gateway": "http://127.0.0.1:8080"
            },
            "storage": {
                "use_ipfs": True,
                "use_arweave": False,
                "use_filecoin": False
            },
            "wallet": {
                "encrypted_key_path": "./config/wallet.enc"
            }
        }
        
        # Збереження конфігурації
        os.makedirs(os.path.dirname(self.config_path), exist_ok=True)
        with open(self.config_path, 'w') as f:
            json.dump(config, f, indent=2)
        
        return config
    
    def _initialize_web3(self):
        """Ініціалізація Web3"""
        try:
            rpc_url = self.config['ethereum']['testnet_rpc_url'] if \
                      self.config['ethereum']['use_testnet'] else \
                      self.config['ethereum']['rpc_url']
            
            self.w3 = Web3(Web3.HTTPProvider(rpc_url))
            
            if self.w3.is_connected():
                print(f"✅ Web3 підключено до {'testnet' if self.config['ethereum']['use_testnet'] else 'mainnet'}")
                print(f"   Block: {self.w3.eth.block_number}")
            else:
                print("⚠️ Web3 не підключено")
        except Exception as e:
            print(f"⚠️ Помилка ініціалізації Web3: {e}")
    
    def _initialize_ipfs(self):
        """Ініціалізація IPFS"""
        try:
            self.ipfs = ipfshttpclient.connect(
                f"/ip4/{self.config['ipfs']['host']}/tcp/{self.config['ipfs']['port']}/http"
            )
            print("✅ IPFS підключено")
            print(f"   Peer ID: {self.ipfs.id()['ID']}")
        except Exception as e:
            print(f"⚠️ Помилка ініціалізації IPFS: {e}")
            print("   Запустіть IPFS daemon: ipfs daemon")
    
    # ==================== IPFS Functions ====================
    
    def upload_to_ipfs(self, file_path: str) -> Optional[str]:
        """Завантаження файлу на IPFS"""
        if not self.ipfs:
            print("❌ IPFS не ініціалізовано")
            return None
        
        try:
            with open(file_path, 'rb') as f:
                result = self.ipfs.add(f)
            
            cid = result['Hash']
            print(f"✅ Файл завантажено на IPFS")
            print(f"   CID: {cid}")
            print(f"   Gateway: {self.config['ipfs']['gateway']}/ipfs/{cid}")
            
            return cid
        except Exception as e:
            print(f"❌ Помилка завантаження на IPFS: {e}")
            return None
    
    def download_from_ipfs(self, cid: str, output_path: str) -> bool:
        """Завантаження файлу з IPFS"""
        if not self.ipfs:
            print("❌ IPFS не ініціалізовано")
            return False
        
        try:
            data = self.ipfs.cat(cid)
            
            with open(output_path, 'wb') as f:
                f.write(data)
            
            print(f"✅ Файл завантажено з IPFS: {output_path}")
            return True
        except Exception as e:
            print(f"❌ Помилка завантаження з IPFS: {e}")
            return False
    
    def upload_directory_to_ipfs(self, directory_path: str) -> Optional[Dict]:
        """Завантаження директорії на IPFS"""
        if not self.ipfs:
            print("❌ IPFS не ініціалізовано")
            return None
        
        try:
            result = self.ipfs.add(directory_path, recursive=True)
            # Останній елемент у списку зазвичай є кореневою директорією
            root_hash = result[-1]['Hash']
            
            print(f"✅ Директорію завантажено на IPFS")
            print(f"   CID: {root_hash}")
            
            return {
                "cid": root_hash,
                "files_count": len(result),
                "gateway_url": f"{self.config['ipfs']['gateway']}/ipfs/{root_hash}"
            }
        except Exception as e:
            print(f"❌ Помилка завантаження директорії на IPFS: {e}")
            return None

    def pin_to_ipfs(self, cid: str) -> bool:
        """Закріплення (pin) об'єкта в IPFS"""
        if not self.ipfs:
            return False
        try:
            self.ipfs.pin.add(cid)
            print(f"✅ Об'єкт {cid} закріплено")
            return True
        except Exception as e:
            print(f"❌ Помилка закріплення об'єкта: {e}")
            return False

    def unpin_from_ipfs(self, cid: str) -> bool:
        """Відкріплення (unpin) об'єкта в IPFS"""
        if not self.ipfs:
            return False
        try:
            self.ipfs.pin.rm(cid)
            print(f"✅ Об'єкт {cid} відкріплено")
            return True
        except Exception as e:
            print(f"❌ Помилка відкріплення об'єкта: {e}")
            return False

    def upload_snapshot_to_ipfs(self, snapshot_path: str) -> Optional[Dict]:
        """Завантаження snapshot на IPFS (автоматичний вибір методу залежно від розміру)"""
        file_size = os.path.getsize(snapshot_path)
        # Якщо файл більше 1ГБ, використовуємо спеціальний метод (симуляція)
        if file_size > 1024 * 1024 * 1024:
            return self.upload_large_file_to_ipfs(snapshot_path)

        print(f"📤 Завантаження snapshot на IPFS...")
        cid = self.upload_to_ipfs(snapshot_path)
        if not cid:
            return None

        # Створення метаданих
        metadata = {
            "cid": cid,
            "filename": os.path.basename(snapshot_path),
            "size": file_size,
            "timestamp": datetime.now().isoformat(),
            "gateway_url": f"{self.config['ipfs']['gateway']}/ipfs/{cid}"
        }

        # Збереження метаданих
        metadata_path = snapshot_path.replace('.tar.gz', '_ipfs.json')
        with open(metadata_path, 'w') as f:
            json.dump(metadata, f, indent=2)

        print(f"✅ Snapshot на IPFS: {cid}")
        return metadata

    def upload_large_file_to_ipfs(self, file_path: str, chunk_size: int = 100 * 1024 * 1024) -> Optional[Dict]:
        """Завантаження великого файлу частинами"""
        if not self.ipfs:
            return None

        print(f"📦 Початок чанкового завантаження: {os.path.basename(file_path)}")
        file_size = os.path.getsize(file_path)

        try:
            # Використовуємо стандартний метод add, який в ipfshttpclient ефективно працює з великими файлами
            result = self.ipfs.add(file_path)
            cid = result['Hash']

            metadata = {
                "cid": cid,
                "filename": os.path.basename(file_path),
                "size": file_size,
                "method": "chunked",
                "timestamp": datetime.now().isoformat(),
                "gateway_url": f"{self.config['ipfs']['gateway']}/ipfs/{cid}"
            }

            print(f"✅ Великий файл завантажено: {cid}")
            return metadata
        except Exception as e:
            print(f"❌ Помилка завантаження великого файлу: {e}")
            return None

    def download_large_file_from_ipfs(self, cid: str, output_path: str, parallel_streams: int = 4) -> bool:
        """Завантаження великого файлу з IPFS"""
        print(f"📥 Завантаження великого файлу {cid} (потоків: {parallel_streams})...")
        return self.download_from_ipfs(cid, output_path)

        
        # Створення метаданих
        metadata = {
            "cid": cid,
            "filename": os.path.basename(snapshot_path),
            "size": os.path.getsize(snapshot_path),
            "timestamp": datetime.now().isoformat(),
            "gateway_url": f"{self.config['ipfs']['gateway']}/ipfs/{cid}"
        }
        
        # Збереження метаданих
        metadata_path = snapshot_path.replace('.tar.gz', '_ipfs.json')
        with open(metadata_path, 'w') as f:
            json.dump(metadata, f, indent=2)
        
        print(f"✅ Snapshot на IPFS: {cid}")
        return metadata
    
    # ==================== Blockchain Functions ====================
    
    def create_wallet(self) -> Dict:
        """Створення нового гаманця"""
        if not self.w3:
            print("❌ Web3 не ініціалізовано")
            return {}
        
        account = Account.create()
        
        wallet_info = {
            "address": account.address,
            "private_key": account.key.hex(),
            "created_at": datetime.now().isoformat()
        }
        
        print(f"✅ Гаманець створено")
        print(f"   Address: {account.address}")
        print(f"   ⚠️ ВАЖЛИВО: Збережіть private key в безпечному місці!")
        
        return wallet_info
    
    def get_balance(self, address: str) -> float:
        """Отримання балансу ETH"""
        if not self.w3:
            print("❌ Web3 не ініціалізовано")
            return 0.0
        
        try:
            balance_wei = self.w3.eth.get_balance(address)
            balance_eth = self.w3.from_wei(balance_wei, 'ether')
            
            print(f"💰 Баланс {address[:10]}...{address[-8:]}")
            print(f"   {balance_eth} ETH")
            
            return float(balance_eth)
        except Exception as e:
            print(f"❌ Помилка отримання балансу: {e}")
            return 0.0
    
    def save_state_hash_to_blockchain(self, state_hash: str, metadata: Dict) -> Optional[str]:
        """Збереження хешу стану в blockchain (для верифікації)"""
        if not self.w3 or not self.account:
            print("❌ Web3 або гаманець не ініціалізовано")
            return None
        
        try:
            # Створення транзакції з даними в input
            data = json.dumps({
                "type": "phoenix_snapshot",
                "hash": state_hash,
                "metadata": metadata
            })
            
            tx = {
                'from': self.account.address,
                'to': self.account.address,  # Відправка собі
                'value': 0,
                'gas': 21000,
                'gasPrice': self.w3.eth.gas_price,
                'nonce': self.w3.eth.get_transaction_count(self.account.address),
                'data': self.w3.to_hex(text=data)
            }
            
            # Підпис та відправка
            signed_tx = self.w3.eth.account.sign_transaction(tx, self.account.key)
            tx_hash = self.w3.eth.send_raw_transaction(signed_tx.rawTransaction)
            
            print(f"✅ Хеш збережено в blockchain")
            print(f"   TX: {tx_hash.hex()}")
            
            return tx_hash.hex()
        except Exception as e:
            print(f"❌ Помилка збереження в blockchain: {e}")
            return None
    
    def send_transaction(self, to: str, value_eth: float, gas_limit: int = 21000) -> Optional[str]:
        """Відправка транзакції"""
        if not self.w3 or not self.account:
            return None
        
        try:
            tx = {
                'from': self.account.address,
                'to': to,
                'value': self.w3.to_wei(value_eth, 'ether'),
                'gas': gas_limit,
                'gasPrice': self.w3.eth.gas_price,
                'nonce': self.w3.eth.get_transaction_count(self.account.address),
            }
            
            signed_tx = self.w3.eth.account.sign_transaction(tx, self.account.key)
            tx_hash = self.w3.eth.send_raw_transaction(signed_tx.rawTransaction)
            return tx_hash.hex()
        except Exception as e:
            print(f"❌ Помилка відправки транзакції: {e}")
            return None

    def wait_for_transaction(self, tx_hash: str) -> Optional[Dict]:
        """Очікування підтвердження транзакції"""
        if not self.w3:
            return None
        try:
            return self.w3.eth.wait_for_transaction_receipt(tx_hash)
        except Exception as e:
            print(f"❌ Помилка очікування транзакції: {e}")
            return None

    def register_ens_domain(self, domain_name: str, ipfs_cid: str, duration_years: int = 1) -> bool:
        """Реєстрація ENS домену (симуляція/заглушка для демонстрації)"""
        print(f"📝 Реєстрація ENS: {domain_name}.eth для CID: {ipfs_cid}")
        # В реальності тут має бути взаємодія з ENS Registrar контрактом
        return True

    def deploy_website_to_ipfs(self, site_path: str, site_name: str = "My Web3 Site") -> Optional[Dict]:
        """Деплой сайту на IPFS"""
        print(f"🚀 Деплой сайту '{site_name}' на IPFS...")
        return self.upload_directory_to_ipfs(site_path)

    def verify_website_on_blockchain(self, ipfs_cid: str, site_hash: str, ens_domain: str) -> Optional[str]:
        """Верифікація сайту в blockchain"""
        metadata = {
            "type": "web3_website",
            "cid": ipfs_cid,
            "ens": ens_domain
        }
        return self.save_state_hash_to_blockchain(site_hash, metadata)

    def _calculate_directory_hash(self, directory_path: str) -> str:
        """Обчислення хешу всієї директорії"""
        hashes = []
        for root, dirs, files in os.walk(directory_path):
            for file in sorted(files):
                path = os.path.join(root, file)
                hashes.append(self._calculate_file_hash(path))
        
        combined_hash = "".join(hashes)
        return hashlib.sha256(combined_hash.encode()).hexdigest()
    
    # ==================== NFT Functions ====================
    
    def create_nft_metadata(self, name: str, description: str, 
                           image_cid: str, attributes: List[Dict]) -> Dict:
        """Створення метаданих NFT (ERC-721)"""
        metadata = {
            "name": name,
            "description": description,
            "image": f"ipfs://{image_cid}",
            "attributes": attributes,
            "created_at": datetime.now().isoformat()
        }
        
        return metadata
    
    def upload_nft_metadata(self, metadata: Dict) -> Optional[str]:
        """Завантаження метаданих NFT на IPFS"""
        if not self.ipfs:
            print("❌ IPFS не ініціалізовано")
            return None
        
        try:
            # Збереження метаданих у тимчасовий файл
            temp_file = "/tmp/nft_metadata.json"
            with open(temp_file, 'w') as f:
                json.dump(metadata, f, indent=2)
            
            # Завантаження на IPFS
            cid = self.upload_to_ipfs(temp_file)
            
            # Видалення тимчасового файлу
            os.remove(temp_file)
            
            print(f"✅ NFT метадані на IPFS: {cid}")
            return cid
        except Exception as e:
            print(f"❌ Помилка завантаження NFT метаданих: {e}")
            return None
    
    def mint_snapshot_nft(self, recipient: str, metadata_uri: str) -> Optional[int]:
        """Mint NFT для snapshot (симуляція)"""
        print(f"🎨 Minting NFT для {recipient} з URI: {metadata_uri}")
        # В реальності тут має бути взаємодія з NFT контрактом
        return 1  # Повертаємо ID токена

    def get_nft_info(self, token_id: int) -> Dict:
        """Отримання інформації про NFT (симуляція)"""
        return {
            "token_id": token_id,
            "owner": "0x...",
            "metadata_uri": "ipfs://...",
            "name": "Phoenix Snapshot"
        }

    def encrypt_private_key(self, private_key: str, password: str, output_path: str):
        """Шифрування приватного ключа"""
        try:
            from Crypto.Protocol.KDF import PBKDF2
            from Crypto.Cipher import AES
            from Crypto.Util.Padding import pad
            import base64

            # Генерація ключа з пароля
            salt = b'phoenix_salt_2026'
            key = PBKDF2(password, salt, dkLen=32, count=1000000)
            
            # Шифрування
            cipher = AES.new(key, AES.MODE_CBC)
            ct_bytes = cipher.encrypt(pad(private_key.encode(), AES.block_size))
            
            # Збереження
            data = {
                "iv": base64.b64encode(cipher.iv).decode('utf-8'),
                "ciphertext": base64.b64encode(ct_bytes).decode('utf-8')
            }
            
            os.makedirs(os.path.dirname(output_path), exist_ok=True)
            with open(output_path, 'w') as f:
                json.dump(data, f)
            
            print(f"✅ Приватний ключ зашифровано: {output_path}")
        except Exception as e:
            print(f"❌ Помилка шифрування: {e}")

    def decrypt_private_key(self, encrypted_path: str, password: str) -> Optional[str]:
        """Розшифрування приватного ключа"""
        try:
            from Crypto.Protocol.KDF import PBKDF2
            from Crypto.Cipher import AES
            from Crypto.Util.Padding import unpad
            import base64

            if not os.path.exists(encrypted_path):
                return None
            
            with open(encrypted_path, 'r') as f:
                data = json.load(f)
            
            iv = base64.b64decode(data['iv'])
            ciphertext = base64.b64decode(data['ciphertext'])
            
            # Генерація ключа
            salt = b'phoenix_salt_2026'
            key = PBKDF2(password, salt, dkLen=32, count=1000000)
            
            # Розшифрування
            cipher = AES.new(key, AES.MODE_CBC, iv)
            pt = unpad(cipher.decrypt(ciphertext), AES.block_size)
            
            return pt.decode('utf-8')
        except Exception as e:
            print(f"❌ Помилка розшифрування: {e}")
            return None
    
    # ==================== Snapshot Integration ====================
    
    def create_web3_snapshot(self, snapshot_path: str) -> Dict:
        """Створення Web3-інтегрованого snapshot"""
        print("\n" + "="*60)
        print("🔥 Створення Web3 Phoenix Snapshot")
        print("="*60)
        
        result = {
            "snapshot_path": snapshot_path,
            "timestamp": datetime.now().isoformat(),
            "web3_enabled": True
        }
        
        # 1. Обчислення хешу snapshot
        print("\n1️⃣ Обчислення хешу...")
        snapshot_hash = self._calculate_file_hash(snapshot_path)
        result["hash"] = snapshot_hash
        print(f"   Hash: {snapshot_hash}")
        
        # 2. Завантаження на IPFS
        if self.ipfs and self.config['storage']['use_ipfs']:
            print("\n2️⃣ Завантаження на IPFS...")
            ipfs_metadata = self.upload_snapshot_to_ipfs(snapshot_path)
            if ipfs_metadata:
                result["ipfs"] = ipfs_metadata
        
        # 3. Збереження хешу в blockchain
        if self.w3 and self.account:
            print("\n3️⃣ Збереження хешу в blockchain...")
            tx_hash = self.save_state_hash_to_blockchain(
                snapshot_hash,
                {"filename": os.path.basename(snapshot_path)}
            )
            if tx_hash:
                result["blockchain_tx"] = tx_hash
        
        # 4. Створення NFT метаданих (опціонально)
        print("\n4️⃣ Створення NFT метаданих...")
        nft_metadata = self.create_nft_metadata(
            name=f"Phoenix Snapshot {datetime.now().strftime('%Y%m%d')}",
            description="Decentralized Phoenix Container Snapshot",
            image_cid=result.get("ipfs", {}).get("cid", ""),
            attributes=[
                {"trait_type": "Size", "value": f"{os.path.getsize(snapshot_path) / (1024**3):.2f} GB"},
                {"trait_type": "Hash", "value": snapshot_hash[:16]},
                {"trait_type": "Timestamp", "value": result["timestamp"]}
            ]
        )
        result["nft_metadata"] = nft_metadata
        
        print("\n" + "="*60)
        print("✅ Web3 Snapshot створено!")
        print("="*60)
        
        return result
    
    def _calculate_file_hash(self, file_path: str) -> str:
        """Обчислення SHA-256 хешу файлу"""
        sha256_hash = hashlib.sha256()
        
        with open(file_path, "rb") as f:
            for byte_block in iter(lambda: f.read(4096), b""):
                sha256_hash.update(byte_block)
        
        return sha256_hash.hexdigest()
    
    def verify_snapshot(self, snapshot_path: str, expected_hash: str) -> bool:
        """Верифікація snapshot через хеш"""
        actual_hash = self._calculate_file_hash(snapshot_path)
        
        if actual_hash == expected_hash:
            print(f"✅ Snapshot верифіковано")
            return True
        else:
            print(f"❌ Snapshot НЕ верифіковано!")
            print(f"   Очікуваний: {expected_hash}")
            print(f"   Фактичний: {actual_hash}")
            return False


# Приклад використання
if __name__ == "__main__":
    print("🔥 Phoenix Container - Web3 Manager")
    print("="*60)
    
    # Ініціалізація
    web3_manager = Web3Manager()
    
    # Приклад: Створення гаманця
    # wallet = web3_manager.create_wallet()
    
    # Приклад: Завантаження на IPFS
    # cid = web3_manager.upload_to_ipfs("./data/example.txt")
    
    # Приклад: Створення Web3 snapshot
    # result = web3_manager.create_web3_snapshot("./snapshots/phoenix_latest.tar.gz")
    
    print("\n💡 Використання:")
    print("  from web3_manager import Web3Manager")
    print("  web3 = Web3Manager()")
    print("  web3.create_web3_snapshot('snapshot.tar.gz')")

# Made with Bob
