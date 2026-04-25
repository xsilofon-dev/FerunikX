"""
Model Manager для FerunikX
Автоматичне завантаження та управління AI моделями (LLaMA, SDXL, Whisper)
"""

import os
import hashlib
import json
import requests
from tqdm import tqdm
from datetime import datetime

class ModelManager:
    def __init__(self, models_dir="./models"):
        self.models_dir = models_dir
        self.config_path = "./config/models_config.json"
        os.makedirs(self.models_dir, exist_ok=True)
        self.models = self._load_config()

    def _load_config(self):
        """Завантаження конфігурації моделей"""
        default_config = {
            "llama-13b": {
                "url": "https://huggingface.co/TheBloke/Llama-2-13B-Chat-GGUF/resolve/main/llama-2-13b-chat.Q4_K_M.gguf",
                "path": "llama-13b/llama-2-13b-chat.gguf",
                "size": "7.8GB",
                "description": "Основна мовна модель для чату"
            },
            "codellama-7b": {
                "url": "https://huggingface.co/TheBloke/CodeLlama-7B-GGUF/resolve/main/codellama-7b.Q4_K_M.gguf",
                "path": "codellama-7b/codellama-7b.gguf",
                "size": "4.1GB",
                "description": "Модель для генерації коду"
            },
            "sdxl-base": {
                "url": "https://huggingface.co/stabilityai/stable-diffusion-xl-base-1.0/resolve/main/sd_xl_base_1.0.safetensors",
                "path": "sdxl/sd_xl_base_1.0.safetensors",
                "size": "6.9GB",
                "description": "Генерація зображень високої якості"
            },
            "whisper-large": {
                "url": "https://openaipublic.azureedge.net/main/whisper/models/e4b87e704f35c38b18bc6248103f05e04826914188339176499806f3693e506d/large-v2.pt",
                "path": "whisper/large-v2.pt",
                "size": "3.1GB",
                "description": "Розпізнавання мовлення"
            }
        }
        
        if os.path.exists(self.config_path):
            with open(self.config_path, 'r') as f:
                return json.load(f)
        return default_config

    def download_model(self, model_id):
        """Завантаження моделі з прогрес-баром"""
        if model_id not in self.models:
            print(f"❌ Модель {model_id} не знайдена в конфігурації")
            return False
            
        model = self.models[model_id]
        output_path = os.path.join(self.models_dir, model['path'])
        os.makedirs(os.path.dirname(output_path), exist_ok=True)
        
        if os.path.exists(output_path):
            print(f"✅ Модель {model_id} вже завантажена")
            return True
            
        print(f"📥 Завантаження {model_id} ({model['size']})...")
        try:
            response = requests.get(model['url'], stream=True)
            total_size = int(response.headers.get('content-length', 0))
            
            with open(output_path, 'wb') as f, tqdm(
                total=total_size, unit='iB', unit_scale=True, desc=model_id
            ) as pbar:
                for data in response.iter_content(chunk_size=1024):
                    size = f.write(data)
                    pbar.update(size)
            
            print(f"✅ Модель {model_id} успішно завантажена!")
            return True
        except Exception as e:
            print(f"❌ Помилка завантаження: {e}")
            return False

    def list_models(self):
        """Список доступних та завантажених моделей"""
        print("\n📊 Статус AI моделей:")
        for mid, info in self.models.items():
            exists = os.path.exists(os.path.join(self.models_dir, info['path']))
            status = "✅ Завантажено" if exists else "⏳ Немає"
            print(f"  - {mid} [{info['size']}]: {status} ({info['description']})")

if __name__ == "__main__":
    manager = ModelManager()
    manager.list_models()
    # Приклад: manager.download_model("whisper-large")
