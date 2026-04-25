"""
Persistent Colab Environment Setup
Автоматичне налаштування та відновлення середовища з бекапом
"""

import os
import pickle
import json
from datetime import datetime
from pathlib import Path
import subprocess

class PersistentColabEnvironment:
    def __init__(self, project_name="my_project"):
        self.project_name = project_name
        self.drive_path = f"/content/drive/MyDrive/{project_name}"
        self.backup_path = f"{self.drive_path}/backups"
        self.config_path = f"{self.drive_path}/config"
        self.state_file = f"{self.drive_path}/session_state.pkl"
        self.requirements_file = f"{self.drive_path}/requirements.txt"
        
    def mount_drive(self):
        """Монтування Google Drive"""
        print("🔗 Монтування Google Drive...")
        from google.colab import drive
        drive.mount('/content/drive', force_remount=True)
        print("✅ Drive змонтовано")
        
    def create_structure(self):
        """Створення структури директорій"""
        print("📁 Створення структури директорій...")
        os.makedirs(self.drive_path, exist_ok=True)
        os.makedirs(self.backup_path, exist_ok=True)
        os.makedirs(self.config_path, exist_ok=True)
        os.makedirs(f"{self.drive_path}/data", exist_ok=True)
        os.makedirs(f"{self.drive_path}/models", exist_ok=True)
        os.makedirs(f"{self.drive_path}/logs", exist_ok=True)
        print("✅ Структура створена")
        
    def save_requirements(self):
        """Збереження встановлених пакетів"""
        print("💾 Збереження requirements...")
        result = subprocess.run(
            ["pip", "freeze"],
            capture_output=True,
            text=True
        )
        with open(self.requirements_file, 'w') as f:
            f.write(result.stdout)
        print(f"✅ Requirements збережено: {self.requirements_file}")
        
    def install_requirements(self):
        """Встановлення пакетів з requirements"""
        if os.path.exists(self.requirements_file):
            print("📦 Встановлення пакетів...")
            subprocess.run(
                ["pip", "install", "-q", "-r", self.requirements_file],
                check=True
            )
            print("✅ Пакети встановлено")
        else:
            print("⚠️ requirements.txt не знайдено")
            
    def save_state(self, state_dict):
        """Збереження стану сесії"""
        timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
        backup_file = f"{self.backup_path}/state_{timestamp}.pkl"
        
        print(f"💾 Збереження стану...")
        # Основний файл стану
        with open(self.state_file, 'wb') as f:
            pickle.dump(state_dict, f)
        # Бекап
        with open(backup_file, 'wb') as f:
            pickle.dump(state_dict, f)
        print(f"✅ Стан збережено: {self.state_file}")
        print(f"✅ Бекап створено: {backup_file}")
        
    def load_state(self):
        """Завантаження стану сесії"""
        if os.path.exists(self.state_file):
            print("📂 Завантаження попереднього стану...")
            with open(self.state_file, 'rb') as f:
                state = pickle.load(f)
            print("✅ Стан відновлено")
            return state
        else:
            print("⚠️ Попередній стан не знайдено")
            return {}
            
    def save_config(self, config_dict):
        """Збереження конфігурації"""
        config_file = f"{self.config_path}/config.json"
        with open(config_file, 'w') as f:
            json.dump(config_dict, f, indent=2)
        print(f"✅ Конфігурація збережена: {config_file}")
        
    def load_config(self):
        """Завантаження конфігурації"""
        config_file = f"{self.config_path}/config.json"
        if os.path.exists(config_file):
            with open(config_file, 'r') as f:
                return json.load(f)
        return {}
        
    def setup_git(self, repo_url=None, token=None):
        """Налаштування Git"""
        if repo_url:
            print("🔧 Налаштування Git...")
            repo_name = repo_url.split('/')[-1].replace('.git', '')
            repo_path = f"{self.drive_path}/{repo_name}"
            
            if not os.path.exists(repo_path):
                if token:
                    # Клонування з токеном
                    auth_url = repo_url.replace('https://', f'https://{token}@')
                    subprocess.run(["git", "clone", auth_url, repo_path])
                else:
                    subprocess.run(["git", "clone", repo_url, repo_path])
                print(f"✅ Репозиторій клоновано: {repo_path}")
            else:
                # Оновлення існуючого репозиторію
                os.chdir(repo_path)
                subprocess.run(["git", "pull"])
                print(f"✅ Репозиторій оновлено: {repo_path}")
                
    def auto_backup(self, interval_minutes=30):
        """Автоматичний бекап кожні N хвилин"""
        print(f"⏰ Налаштування автобекапу кожні {interval_minutes} хвилин...")
        # Використовуємо IPython для періодичного виконання
        from IPython.display import Javascript
        js_code = f"""
        setInterval(function() {{
            console.log('Виконання автобекапу...');
            IPython.notebook.kernel.execute('env.create_backup()');
        }}, {interval_minutes * 60 * 1000});
        """
        return Javascript(js_code)
        
    def create_backup(self):
        """Створення повного бекапу"""
        timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
        print(f"💾 Створення бекапу {timestamp}...")
        
        # Збереження requirements
        self.save_requirements()
        
        # Архівування важливих файлів
        backup_archive = f"{self.backup_path}/backup_{timestamp}.tar.gz"
        subprocess.run([
            "tar", "-czf", backup_archive,
            "-C", self.drive_path,
            "data", "models", "config", "requirements.txt"
        ])
        print(f"✅ Бекап створено: {backup_archive}")
        
    def cleanup_old_backups(self, keep_last=5):
        """Видалення старих бекапів"""
        backups = sorted(Path(self.backup_path).glob("backup_*.tar.gz"))
        if len(backups) > keep_last:
            for backup in backups[:-keep_last]:
                backup.unlink()
                print(f"🗑️ Видалено старий бекап: {backup.name}")
                
    def initialize(self, config=None):
        """Повна ініціалізація середовища"""
        print("=" * 60)
        print("🚀 ІНІЦІАЛІЗАЦІЯ PERSISTENT COLAB ENVIRONMENT")
        print("=" * 60)
        
        # 1. Монтування Drive
        self.mount_drive()
        
        # 2. Створення структури
        self.create_structure()
        
        # 3. Завантаження конфігурації
        saved_config = self.load_config()
        if config:
            saved_config.update(config)
            self.save_config(saved_config)
        
        # 4. Встановлення пакетів
        self.install_requirements()
        
        # 5. Налаштування Git (якщо є в конфігурації)
        if saved_config.get('git_repo'):
            self.setup_git(
                saved_config['git_repo'],
                saved_config.get('git_token')
            )
        
        # 6. Завантаження попереднього стану
        state = self.load_state()
        
        # 7. Перехід до робочої директорії
        os.chdir(self.drive_path)
        
        print("=" * 60)
        print("✅ СЕРЕДОВИЩЕ ГОТОВЕ ДО РОБОТИ")
        print(f"📂 Робоча директорія: {self.drive_path}")
        print("=" * 60)
        
        return state, saved_config


# Приклад використання
if __name__ == "__main__":
    # Створення екземпляру
    env = PersistentColabEnvironment(project_name="my_ai_project")
    
    # Конфігурація (опціонально)
    config = {
        "git_repo": "https://github.com/username/repo.git",
        "git_token": "your_github_token_here",  # Опціонально
        "auto_backup_interval": 30  # хвилини
    }
    
    # Ініціалізація
    state, config = env.initialize(config)
    
    # Відновлення змінних з попередньої сесії
    if state:
        print("\n📦 Відновлені змінні:")
        for key in state.keys():
            print(f"  - {key}")
    
    # Налаштування автобекапу
    # display(env.auto_backup(interval_minutes=30))
    
    print("\n" + "=" * 60)
    print("💡 КОРИСНІ КОМАНДИ:")
    print("=" * 60)
    print("# Збереження стану:")
    print("env.save_state({'model': model, 'data': data, 'epoch': epoch})")
    print("\n# Завантаження стану:")
    print("state = env.load_state()")
    print("\n# Створення бекапу:")
    print("env.create_backup()")
    print("\n# Збереження requirements:")
    print("env.save_requirements()")
    print("=" * 60)

# Made with Bob
