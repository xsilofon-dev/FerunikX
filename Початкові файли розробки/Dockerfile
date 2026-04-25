# Dockerfile для створення portable контейнера
# Можна запустити на будь-якій платформі з Docker

FROM python:3.10-slim

# Встановлення системних залежностей
RUN apt-get update && apt-get install -y \
    git \
    wget \
    curl \
    vim \
    tree \
    htop \
    && rm -rf /var/lib/apt/lists/*

# Створення робочої директорії
WORKDIR /workspace

# Копіювання setup скрипта
COPY colab-persistent-setup.py /workspace/
COPY requirements.txt /workspace/

# Встановлення Python пакетів
RUN pip install --no-cache-dir -r requirements.txt

# Створення структури директорій
RUN mkdir -p /workspace/data \
    /workspace/models \
    /workspace/backups \
    /workspace/config \
    /workspace/logs

# Налаштування Git
RUN git config --global user.name "Docker User" && \
    git config --global user.email "docker@example.com"

# Змінні середовища
ENV PYTHONUNBUFFERED=1
ENV WORKSPACE_DIR=/workspace

# Точка входу
COPY docker-entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

ENTRYPOINT ["docker-entrypoint.sh"]
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root"]