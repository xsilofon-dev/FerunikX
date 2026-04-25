# 🌐 FerunikX - Web 3.0 Integration & Decentralized Hosting

**Version:** 1.0.0  
**Date:** April 21, 2026  
**Container:** ferunikx-complete.tar (300GB)  
**Web3 Stack:** 30GB (IPFS + Blockchain + ENS)  

> *"Decentralized hosting for an immortal future. Your site lives as long as the network exists."*

---

## 📋 Table of Contents
1. [Web3 Features Overview](#web3-features-overview)
2. [IPFS Integration](#ipfs-integration)
3. [Blockchain Connectivity](#blockchain-connectivity)
4. [Smart Contracts](#smart-contracts)
5. [NFT Creation & Management](#nft-creation--management)
6. [Decentralized Hosting](#decentralized-hosting)
7. [Security & Best Practices](#security--best-practices)
8. [Troubleshooting](#troubleshooting)

---

## 🎯 Web3 Features Overview

FerunikX Web3 Edition provides a full stack for decentralized operations:
- ✅ **IPFS** - Permanent decentralized storage.
- ✅ **Ethereum** - Blockchain verification & logic.
- ✅ **ENS** - Readable .eth domains for your services.
- ✅ **Smart Contracts** - Automated state management.
- ✅ **NFT** - Tokenization of container snapshots.

---

## 📦 IPFS Integration

### Usage in Python
```python
from web3_manager import Web3Manager

web3 = Web3Manager()

# Upload file to IPFS
result = web3.upload_to_ipfs("./snapshot.tar.gz")
print(f"CID: {result['cid']}")

# Download from IPFS
web3.download_from_ipfs("QmXXX...", "./restored.tar.gz")
```

---

## 📜 Smart Contracts

The project includes pre-deployed contracts (or scripts for deployment):
- **PhoenixSnapshot.sol**: Stores state hashes on-chain.
- **PhoenixNFT.sol**: Mint snapshots as ERC-721 tokens.

### Deployment
```bash
truffle migrate --network sepolia
```

---

## 🌐 Decentralized Hosting

### Deploy Site to Web3
```python
# 1. Upload to IPFS
result = web3.deploy_website_to_ipfs("./my-site")

# 2. Link to ENS
web3.register_ens_domain("mysite", result['cid'])

print(f"✅ Live at: https://mysite.eth.limo")
```

---

## 🔒 Security

- **Never** share your `PRIVATE_KEY`.
- Use `.env` for all sensitive credentials.
- Encrypt your wallet using `web3.encrypt_private_key()`.

---

**🌐 FerunikX Web3 - The Decentralized Future!**

*Made with ❤️ by FerunikX Team*  
*Version 1.0.0 | April 2026*
