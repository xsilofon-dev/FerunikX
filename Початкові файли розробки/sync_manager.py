"""
Sync Manager для синхронізації стану між різними серверами
Забезпечує lock mechanism щоб уникнути конфліктів при одночасному запуску
"""

import os
import json
import time
import socket
import hashlib
from datetime import datetime
from pathlib import Path
import fcntl
import pickle

class SyncManager:
    def __init__(self, sync_dir="/shared/sync", project_name="my_project"):
        """
        sync_dir - спільна директорія (Google Drive, S3, NFS, etc.)
        project_name - назва проекту
        """
        self.sync_dir = Path(sync_dir)
        self.project_name = project_name
        self.project_dir = self.sync_dir / project_name
        self.lock_file = self.project_dir / ".lock"
        self.state_file = self.project_dir / "state.json"
        self.session_file = self.project_dir / "current_session.json"
        
        # Унікальний ID цієї сесії
        self.session_id = self._generate_session_id()
        self.hostname = socket.gethostname()
        
        # Створення структури
        self.project_dir.mkdir(parents=True, exist_ok=True)
        
    def _generate_session_id(self):
        """Генерація унікального ID сесії"""
        timestamp = str(time.time())
        hostname = socket.gethostname()
        unique_str = f"{hostname}_{timestamp}"
        return hashlib.md5(unique_str.encode()).hexdigest()[:12]
    
    def acquire_lock(self, timeout=300):
        """
        Отримання блокування для роботи
        timeout - максимальний час очікування в секундах
        """
        start_time = time.time()
        
        while True:
            try:
                # Спроба створити lock файл
                if not self.lock_file.exists():
                    # Створюємо lock
                    lock_data = {
                        "session_id": self.session_id,
                        "hostname": self.hostname,
                        "timestamp": datetime.now().isoformat(),
                        "pid": os.getpid()
                    }
                    
                    with open(self.lock_file, 'w') as f:
                        json.dump(lock_data, f, indent=2)
                    
                    # Перевірка що lock дійсно наш (race condition)
                    time.sleep(0.5)
                    with open(self.lock_file, 'r') as f:
                        current_lock = json.load(f)
                    
                    if current_lock['session_id'] == self.session_id:
                        print(f"🔒 Lock отримано: {self.session_id}")
                        self._update_session_info("active")
                        return True
                
                # Lock вже існує, перевіряємо чи він валідний
                with open(self.lock_file, 'r') as f:
                    lock_data = json.load(f)
                
                lock_time = datetime.fromisoformat(lock_data['timestamp'])
                age = (datetime.now() - lock_time).total_seconds()
                
                # Якщо lock старіший за 1 годину, вважаємо його застарілим
                if age > 3600:
                    print(f"⚠️ Видалення застарілого lock (вік: {age/60:.1f} хв)")
                    self.lock_file.unlink()
                    continue
                
                # Перевірка timeout
                if time.time() - start_time > timeout:
                    print(f"❌ Timeout при очікуванні lock")
                    return False
                
                # Очікування
                print(f"⏳ Очікування lock... (зайнято: {lock_data['hostname']})")
                time.sleep(10)
                
            except Exception as e:
                print(f"⚠️ Помилка при отриманні lock: {e}")
                time.sleep(5)
    
    def release_lock(self):
        """Звільнення блокування"""
        try:
            if self.lock_file.exists():
                with open(self.lock_file, 'r') as f:
                    lock_data = json.load(f)
                
                # Видаляємо тільки якщо це наш lock
                if lock_data['session_id'] == self.session_id:
                    self.lock_file.unlink()
                    self._update_session_info("completed")
                    print(f"🔓 Lock звільнено: {self.session_id}")
                    return True
                else:
                    print(f"⚠️ Lock належить іншій сесії")
                    return False
        except Exception as e:
            print(f"⚠️ Помилка при звільненні lock: {e}")
            return False
    
    def _update_session_info(self, status):
        """Оновлення інформації про поточну сесію"""
        session_info = {
            "session_id": self.session_id,
            "hostname": self.hostname,
            "status": status,
            "timestamp": datetime.now().isoformat(),
            "pid": os.getpid()
        }
        
        with open(self.session_file, 'w') as f:
            json.dump(session_info, f, indent=2)
    
    def save_state(self, state_dict):
        """Збереження стану з версіонуванням"""
        timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
        
        # Основний файл стану
        state_data = {
            "session_id": self.session_id,
            "hostname": self.hostname,
            "timestamp": datetime.now().isoformat(),
            "data": state_dict
        }
        
        with open(self.state_file, 'w') as f:
            json.dump(state_data, f, indent=2)
        
        # Версійований бекап
        backup_file = self.project_dir / f"state_{timestamp}_{self.session_id}.json"
        with open(backup_file, 'w') as f:
            json.dump(state_data, f, indent=2)
        
        print(f"💾 Стан збережено: {timestamp}")
    
    def load_state(self):
        """Завантаження останнього стану"""
        if self.state_file.exists():
            with open(self.state_file, 'r') as f:
                state_data = json.load(f)
            
            print(f"📂 Завантажено стан від {state_data['hostname']}")
            print(f"   Час: {state_data['timestamp']}")
            return state_data['data']
        else:
            print("⚠️ Попередній стан не знайдено")
            return {}
    
    def get_active_sessions(self):
        """Отримання списку активних сесій"""
        sessions = []
        
        # Перевірка lock файлу
        if self.lock_file.exists():
            with open(self.lock_file, 'r') as f:
                lock_data = json.load(f)
            sessions.append({
                "type": "locked",
                "session_id": lock_data['session_id'],
                "hostname": lock_data['hostname'],
                "timestamp": lock_data['timestamp']
            })
        
        # Перевірка поточної сесії
        if self.session_file.exists():
            with open(self.session_file, 'r') as f:
                session_data = json.load(f)
            sessions.append({
                "type": "current",
                "session_id": session_data['session_id'],
                "hostname": session_data['hostname'],
                "status": session_data['status'],
                "timestamp": session_data['timestamp']
            })
        
        return sessions
    
    def cleanup_old_states(self, keep_last=10):
        """Видалення старих станів"""
        state_files = sorted(self.project_dir.glob("state_*.json"))
        
        if len(state_files) > keep_last:
            for state_file in state_files[:-keep_last]:
                state_file.unlink()
                print(f"🗑️ Видалено старий стан: {state_file.name}")
    
    def sync_with_cloud(self, cloud_path):
        """
        Синхронізація з хмарним сховищем
        cloud_path - шлях до Google Drive, S3, etc.
        """
        # Тут можна додати логіку синхронізації з різними хмарами
        pass


class DistributedEnvironment:
    """Обгортка для роботи з розподіленим середовищем"""
    
    def __init__(self, sync_dir, project_name):
        self.sync_manager = SyncManager(sync_dir, project_name)
        self.is_locked = False
    
    def __enter__(self):
        """Context manager для автоматичного lock/unlock"""
        if self.sync_manager.acquire_lock():
            self.is_locked = True
            return self.sync_manager
        else:
            raise RuntimeError("Не вдалося отримати lock")
    
    def __exit__(self, exc_type, exc_val, exc_tb):
        """Автоматичне звільнення lock"""
        if self.is_locked:
            self.sync_manager.release_lock()


# Приклад використання
if __name__ == "__main__":
    # Використання з context manager (рекомендовано)
    with DistributedEnvironment(
        sync_dir="/content/drive/MyDrive/sync",  # Для Colab
        # sync_dir="/shared/sync",  # Для Docker з NFS
        project_name="my_ai_project"
    ) as sync:
        
        # Завантаження попереднього стану
        state = sync.load_state()
        
        # Ваша робота тут
        print("🚀 Робота з даними...")
        
        # Збереження стану
        sync.save_state({
            "epoch": 10,
            "loss": 0.5,
            "model_path": "/models/checkpoint.pth"
        })
        
        # Очищення старих станів
        sync.cleanup_old_states(keep_last=5)
    
    # Lock автоматично звільниться після виходу з контексту
    print("✅ Робота завершена, lock звільнено")

# Made with Bob
