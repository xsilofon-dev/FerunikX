"""
Demo Web3 Workflow для FerunikX
Демонстрація повного циклу: Snapshot -> IPFS -> Blockchain -> NFT
"""

import os
import time
from web3_manager import Web3Manager
from openclaw_assistant import OpenClawAssistant

def run_demo():
    print("🔥 FerunikX - Повна Web3 Демонстрація")
    print("=" * 60)
    
    # 1. Ініціалізація
    web3 = Web3Manager()
    assistant = OpenClawAssistant()
    
    print(f"\n🤖 OpenClaw Status: {assistant.get_status()['status']}")
    
    # 2. Створення тестового файлу snapshot
    snapshot_path = "./snapshots/demo_snapshot.tar.gz"
    os.makedirs("./snapshots", exist_ok=True)
    with open(snapshot_path, "w") as f:
        f.write("Demo snapshot content for FerunikX Web3")
    
    print(f"\n📦 1. Створено snapshot: {snapshot_path}")
    
    # 3. Завантаження на IPFS через OpenClaw
    print("\n🤖 OpenClaw: Допомагаю із завантаженням на IPFS...")
    ipfs_result = web3.upload_snapshot_to_ipfs(snapshot_path)
    
    if ipfs_result:
        cid = ipfs_result['cid']
        print(f"✅ Завантажено на IPFS. CID: {cid}")
    else:
        print("⚠️ IPFS не знайдено, використовуємо тестовий CID")
        cid = "QmDemoHash1234567890"
        
    # 4. Збереження в Blockchain
    print("\n⛓️ 2. Збереження хешу в Blockchain для верифікації...")
    file_hash = web3._calculate_file_hash(snapshot_path)
    tx_hash = web3.save_state_hash_to_blockchain(
        file_hash, 
        {"filename": "demo_snapshot.tar.gz", "cid": cid}
    )
    
    if tx_hash:
        print(f"✅ Транзакція в блокчейні: {tx_hash}")
    else:
        print("⚠️ Блокчейн не підключено (Simulated)")
        
    # 5. Створення NFT (Tokenization)
    print("\n🎨 3. Токенізація snapshot як NFT...")
    metadata = web3.create_nft_metadata(
        name="FerunikX Demo Snapshot #1",
        description="First automated snapshot of FerunikX container",
        image_cid=cid,
        attributes=[
            {"trait_type": "Version", "value": "1.0.0"},
            {"trait_type": "Type", "value": "Demo"}
        ]
    )
    
    metadata_cid = web3.upload_nft_metadata(metadata)
    token_id = web3.mint_snapshot_nft("0xYourWalletAddress", f"ipfs://{metadata_cid}")
    
    print(f"✅ NFT Створено! Token ID: {token_id}")
    
    # 6. Консультація від OpenClaw
    print("\n" + "=" * 60)
    print("🤖 Порада від OpenClaw Assistant:")
    print(assistant.search_knowledge(" Tell me about ipfs optimization for large containers"))
    print("=" * 60)
    
    print("\n🔥 Демонстрація завершена успішно!")

if __name__ == "__main__":
    run_demo()
