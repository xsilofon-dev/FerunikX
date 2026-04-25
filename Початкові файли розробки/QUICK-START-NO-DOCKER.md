# 🚀 Швидкий старт БЕЗ Docker

## Встановлення IPFS

### Windows (Chocolatey)
```powershell
choco install ipfs
```

### Windows (вручну)
1. Завантажте: https://dist.ipfs.tech/#kubo
2. Розпакуйте
3. Запустіть `install.bat`

### Ініціалізація
```powershell
ipfs init
ipfs daemon
```

## Встановлення Python залежностей

```powershell
pip install web3 ipfshttpclient eth-account
```

## Використання

### 1. Запустіть IPFS (в окремому терміналі)
```powershell
ipfs daemon
```

### 2. Створіть приклад сайту
```powershell
python deploy-website-web3.py --example
```

### 3. Задеплойте
```powershell
python deploy-website-web3.py ./example-website mysite
```

### 4. Результат
```
✅ Сайт доступний на:
   • https://ipfs.io/ipfs/QmXXX...
   • https://cloudflare-ipfs.com/ipfs/QmXXX...
   • https://mysite.eth.limo
```

## Готово! 🎉

Ваш сайт на Web3 без Docker.