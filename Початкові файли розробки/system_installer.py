"""
System Installer для FerunikX
Автоматичне встановлення та деплой систем у контейнер
"""

import os
import subprocess
import json
from datetime import datetime
from web3_manager import Web3Manager

class SystemInstaller:
    def __init__(self):
        self.web3 = Web3Manager()
    
    def _run_command(self, command: list):
        """Виконання системної команди"""
        try:
            print(f"  Executing: {' '.join(command)}")
            result = subprocess.run(command, check=True, capture_output=True, text=True)
            return result.stdout
        except subprocess.CalledProcessError as e:
            print(f"  ❌ Error executing command: {e.stderr}")
            return None

    def install(self, system_type: str, domain: str):
        """Встановлення системи за типом"""
        systems = {
            "wordpress": self.install_wordpress,
            "ghost": self.install_ghost,
            "nextcloud": self.install_nextcloud
        }
        
        if system_type in systems:
            return systems[system_type](domain)
        else:
            print(f"❌ Тип системи '{system_type}' не підтримується")
            return None

    def install_wordpress(self, domain_name: str):
        """Автоматичне встановлення WordPress"""
        print(f"📦 Встановлення WordPress для {domain_name}.eth...")
        
        # 1. Встановлення системних пакетів
        self._run_command(["apt-get", "update", "-y"])
        self._run_command(["apt-get", "install", "-y", "apache2", "php", "php-mysql", "mysql-server", "wget"])
        
        # 2. Завантаження WordPress
        wp_dir = f"/var/www/html/{domain_name}"
        os.makedirs(wp_dir, exist_ok=True)
        self._run_command(["wget", "-P", "/tmp", "https://wordpress.org/latest.tar.gz"])
        self._run_command(["tar", "-xzf", "/tmp/latest.tar.gz", "-C", wp_dir, "--strip-components=1"])
        
        # 3. Деплой на Web3
        return self.deploy_to_web3(wp_dir, domain_name)

    def install_nextcloud(self, domain_name: str):
        """Автоматичне встановлення Nextcloud"""
        print(f"📦 Встановлення Nextcloud для {domain_name}.eth...")
        
        # 1. Встановлення залежностей
        self._run_command(["apt-get", "install", "-y", "apache2", "php", "php-mysql", "php-zip", "php-gd", "php-curl", "php-xml", "libapache2-mod-php"])
        
        # 2. Завантаження та розпакування
        cloud_dir = f"/var/www/html/{domain_name}"
        os.makedirs(cloud_dir, exist_ok=True)
        self._run_command(["wget", "-P", "/tmp", "https://download.nextcloud.com/server/releases/latest.tar.bz2"])
        self._run_command(["tar", "-xjf", "/tmp/latest.tar.bz2", "-C", os.path.dirname(cloud_dir)])
        
        # 3. Деплой на Web3
        return self.deploy_to_web3(cloud_dir, domain_name)

    def install_ghost(self, domain_name: str):
        """Автоматичне встановлення Ghost"""
        print(f"📦 Встановлення Ghost для {domain_name}.eth...")
        self._run_command(["npm", "install", "-g", "ghost-cli@latest"])
        # Логіка інсталяції Ghost...
        return True

    def deploy_to_web3(self, path: str, domain_name: str):
        """Повний цикл деплою: IPFS + ENS + Blockchain"""
        print(f"🚀 Початок деплою {domain_name} на Web3...")
        
        # 1. Завантаження на IPFS
        result = self.web3.deploy_website_to_ipfs(path, domain_name)
        if not result:
            return False
            
        cid = result['cid']
        
        # 2. Реєстрація ENS
        self.web3.register_ens_domain(domain_name, cid)
        
        # 3. Верифікація в Blockchain
        site_hash = self.web3._calculate_directory_hash(path)
        self.web3.verify_website_on_blockchain(cid, site_hash, f"{domain_name}.eth")
        
        print(f"✅ Деплой завершено успішно!")
        print(f"🌐 Адреса: https://{domain_name}.eth.limo")
        return True

if __name__ == "__main__":
    installer = SystemInstaller()
    # Приклад запуску (розкоментувати для тестування в контейнері)
    # installer.install("wordpress", "ferunik-blog")
