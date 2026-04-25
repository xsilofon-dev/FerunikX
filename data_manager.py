"""
Data Manager для FerunikX
Управління даними користувача, бекапами БД та інтеграція зі сховищем
"""

import os
import subprocess
import json
from datetime import datetime
from pathlib import Path

class DataManager:
    def __init__(self, workspace_dir="/workspace"):
        self.workspace = workspace_dir
        self.data_dir = os.path.join(workspace_dir, "data")
        self.backup_dir = os.path.join(workspace_dir, "backups")
        self.db_backup_path = os.path.join(self.backup_dir, "databases")
        
        os.makedirs(self.data_dir, exist_ok=True)
        os.makedirs(self.backup_dir, exist_ok=True)
        os.makedirs(self.db_backup_path, exist_ok=True)

    def backup_mysql(self, db_name, user, password):
        """Створення дампу MySQL бази даних"""
        timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
        filename = f"mysql_{db_name}_{timestamp}.sql"
        output_file = os.path.join(self.db_backup_path, filename)
        
        print(f"💾 Бекап бази {db_name}...")
        try:
            # Команда для MySQL дампу
            cmd = ["mysqldump", "-u", user, f"-p{password}", db_name]
            with open(output_file, 'w') as f:
                subprocess.run(cmd, stdout=f, check=True)
            
            print(f"✅ Бекап збережено: {output_file}")
            return output_file
        except Exception as e:
            print(f"❌ Помилка бекапу MySQL: {e}")
            return None

    def archive_user_data(self, folder_name="user_data"):
        """Архівування даних користувача для snapshot"""
        timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
        archive_name = f"{folder_name}_{timestamp}.tar.gz"
        archive_path = os.path.join(self.backup_dir, archive_name)
        
        print(f"📦 Архівування даних з {self.data_dir}...")
        try:
            subprocess.run(["tar", "-czf", archive_path, "-C", self.data_dir, "."], check=True)
            print(f"✅ Архів створено: {archive_path}")
            return archive_path
        except Exception as e:
            print(f"❌ Помилка архівування: {e}")
            return None

    def get_data_stats(self):
        """Аналіз використання місця (Layer 6)"""
        print("\n📊 Статистика даних (Layer 6):")
        total_size = 0
        for path in Path(self.data_dir).rglob('*'):
            if path.is_file():
                total_size += path.stat().st_size
        
        gb_size = total_size / (1024**3)
        print(f"  - Використано: {gb_size:.2f} GB / 120 GB")
        return gb_size

if __name__ == "__main__":
    manager = DataManager(workspace_dir="./") # Локально для тесту
    manager.get_data_stats()
