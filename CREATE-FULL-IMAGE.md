# 🐳 Створення повного Docker образу 300GB

## Проблема
Docker Desktop не працює на вашій Windows системі.

## Рішення: Використати WSL2 Ubuntu

### Крок 1: Встановити WSL2 Ubuntu
```powershell
# В PowerShell (адміністратор)
wsl --install -d Ubuntu-22.04
wsl --set-default-version 2
```

### Крок 2: Встановити Docker Engine в Ubuntu
```bash
# Увійти в Ubuntu
wsl -d Ubuntu-22.04

# Встановити Docker
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh

# Додати користувача в групу
sudo usermod -aG docker $USER

# Запустити Docker
sudo service docker start
```

### Крок 3: Скопіювати проєкт
```bash
# В WSL Ubuntu
cd /mnt/d/Users/XXX/Documents/DDER

# Перевірити Docker
docker --version
```

### Крок 4: Зібрати образ
```bash
# Білд образу
docker build -f Dockerfile.web3 -t ferunikx-web3:latest .

# Це займе 30-60 хвилин
# Розмір: ~3-5GB (базовий образ)
```

### Крок 5: Створити повний snapshot з даними
```bash
# Запустити контейнер
docker run -d --name ferunikx-full \
  -v /mnt/d/Users/XXX/Documents/DDER/data:/data \
  -v /mnt/d/Users/XXX/Documents/DDER/models:/models \
  ferunikx-web3:latest

# Зачекати завантаження всіх даних (моделі, датасети)
# Це може зайняти години залежно від розміру

# Створити snapshot контейнера
docker commit ferunikx-full ferunikx-full:300gb

# Експортувати в файл
docker save ferunikx-full:300gb | gzip > ferunikx-full-300gb.tar.gz
```

### Крок 6: Перенести на Windows
```bash
# Скопіювати образ на Windows диск
cp ferunikx-full-300gb.tar.gz /mnt/d/Users/XXX/Documents/
```

## Альтернатива: Хмарний білд

### GitHub Actions
```yaml
# .github/workflows/build-image.yml
name: Build Docker Image
on: workflow_dispatch
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - name: Build image
        run: docker build -f Dockerfile.web3 -t ferunikx-web3 .
      - name: Save image
        run: docker save ferunikx-web3 | gzip > image.tar.gz
      - name: Upload artifact
        uses: actions/upload-artifact@v2
        with:
          name: docker-image
          path: image.tar.gz
```

## Швидке рішення

```powershell
# 1. Встановити WSL2 Ubuntu
wsl --install -d Ubuntu-22.04

# 2. Перезавантажити комп'ютер

# 3. Запустити Ubuntu
wsl -d Ubuntu-22.04

# 4. В Ubuntu виконати:
curl -fsSL https://get.docker.com | sudo sh
sudo service docker start
cd /mnt/d/Users/XXX/Documents/DDER
docker build -f Dockerfile.web3 -t ferunikx-web3:latest .
```

Готово!