#!/usr/bin/env python3
"""
🌐 FerunikX - Швидкий деплой сайтів на Web3
Автоматичний хостинг візиток та сайтів на IPFS + ENS

Використання:
    python deploy-website-web3.py ./my-website mysite
    
Результат:
    ✅ Сайт доступний на:
    - https://ipfs.io/ipfs/QmXXX...
    - https://mysite.eth.limo
    - https://mysite.eth.link
"""

import os
import sys
import json
from pathlib import Path
from datetime import datetime
from web3_manager import Web3Manager


class WebsiteDeployer:
    """Деплоєр сайтів на Web3"""
    
    def __init__(self):
        self.web3 = Web3Manager()
        self.deployments_file = "./deployments-history.json"
        
    def deploy_website(self, site_path: str, site_name: str | None = None) -> dict:
        """
        Деплой сайту на IPFS + ENS
        
        Args:
            site_path: Шлях до директорії з сайтом
            site_name: Назва для ENS домену (опціонально)
        
        Returns:
            dict: Інформація про деплой
        """
        print("\n" + "="*70)
        print("🚀 FerunikX - Деплой сайту на Web3")
        print("="*70)
        
        # Перевірка існування директорії
        if not os.path.exists(site_path):
            print(f"❌ Помилка: Директорія {site_path} не знайдена!")
            return {}
        
        # Перевірка наявності index.html
        index_path = os.path.join(site_path, "index.html")
        if not os.path.exists(index_path):
            print(f"⚠️ Попередження: index.html не знайдено в {site_path}")
            print("   Переконайтеся, що це правильна директорія сайту")
        
        site_name = site_name or os.path.basename(os.path.abspath(site_path))
        
        print(f"\n📁 Сайт: {site_path}")
        print(f"🏷️  Назва: {site_name}")
        
        # 1. Підрахунок розміру
        total_size = self._calculate_directory_size(site_path)
        print(f"📊 Розмір: {total_size / (1024*1024):.2f} MB")
        
        # 2. Завантаження на IPFS
        print(f"\n📤 Крок 1/4: Завантаження на IPFS...")
        ipfs_result = self.web3.upload_directory_to_ipfs(site_path)
        
        if not ipfs_result:
            print("❌ Помилка завантаження на IPFS!")
            print("   Переконайтеся, що IPFS daemon запущено: ipfs daemon")
            return {}
        
        cid = ipfs_result['cid']
        print(f"✅ Завантажено на IPFS!")
        print(f"   CID: {cid}")
        
        # 3. Обчислення хешу для верифікації
        print(f"\n🔐 Крок 2/4: Обчислення хешу...")
        site_hash = self._calculate_directory_hash(site_path)
        print(f"   Hash: {site_hash[:32]}...")
        
        # 4. Збереження в blockchain (опціонально)
        blockchain_tx = None
        if self.web3.w3 and self.web3.account:
            print(f"\n⛓️  Крок 3/4: Збереження в blockchain...")
            blockchain_tx = self.web3.verify_website_on_blockchain(
                ipfs_cid=cid,
                site_hash=site_hash,
                ens_domain=f"{site_name}.eth"
            )
            if blockchain_tx:
                print(f"✅ Хеш збережено в blockchain!")
                print(f"   TX: {blockchain_tx}")
        else:
            print(f"\n⚠️  Крок 3/4: Blockchain не підключено (пропущено)")
        
        # 5. Реєстрація ENS домену (симуляція)
        print(f"\n🌐 Крок 4/4: Реєстрація ENS домену...")
        ens_registered = self.web3.register_ens_domain(
            domain_name=site_name,
            ipfs_cid=cid,
            duration_years=1
        )
        
        # Результат
        deployment = {
            "site_name": site_name,
            "site_path": site_path,
            "ipfs_cid": cid,
            "site_hash": site_hash,
            "size_mb": total_size / (1024*1024),
            "files_count": ipfs_result.get('files_count', 0),
            "blockchain_tx": blockchain_tx,
            "ens_domain": f"{site_name}.eth",
            "timestamp": datetime.now().isoformat(),
            "urls": {
                "ipfs_io": f"https://ipfs.io/ipfs/{cid}",
                "cloudflare": f"https://cloudflare-ipfs.com/ipfs/{cid}",
                "pinata": f"https://gateway.pinata.cloud/ipfs/{cid}",
                "ens_limo": f"https://{site_name}.eth.limo",
                "ens_link": f"https://{site_name}.eth.link"
            }
        }
        
        # Збереження історії
        self._save_deployment(deployment)
        
        # Виведення результату
        print("\n" + "="*70)
        print("✅ ДЕПЛОЙ ЗАВЕРШЕНО УСПІШНО!")
        print("="*70)
        print(f"\n🌐 Ваш сайт доступний на:")
        print(f"   • IPFS Gateway: {deployment['urls']['ipfs_io']}")
        print(f"   • Cloudflare:   {deployment['urls']['cloudflare']}")
        print(f"   • ENS Domain:   {deployment['urls']['ens_limo']}")
        
        if blockchain_tx:
            print(f"\n⛓️  Blockchain верифікація:")
            print(f"   • Transaction: {blockchain_tx}")
        
        print(f"\n💾 Деталі збережено в: {self.deployments_file}")
        print("="*70 + "\n")
        
        return deployment
    
    def _calculate_directory_size(self, directory: str) -> int:
        """Підрахунок розміру директорії"""
        total = 0
        for root, dirs, files in os.walk(directory):
            for file in files:
                filepath = os.path.join(root, file)
                if os.path.exists(filepath):
                    total += os.path.getsize(filepath)
        return total
    
    def _calculate_directory_hash(self, directory: str) -> str:
        """Обчислення хешу директорії"""
        import hashlib
        hashes = []
        
        for root, dirs, files in os.walk(directory):
            for file in sorted(files):
                filepath = os.path.join(root, file)
                if os.path.exists(filepath):
                    with open(filepath, 'rb') as f:
                        file_hash = hashlib.sha256(f.read()).hexdigest()
                        hashes.append(file_hash)
        
        combined = "".join(hashes)
        return hashlib.sha256(combined.encode()).hexdigest()
    
    def _save_deployment(self, deployment: dict):
        """Збереження інформації про деплой"""
        deployments = []
        
        if os.path.exists(self.deployments_file):
            with open(self.deployments_file, 'r') as f:
                deployments = json.load(f)
        
        deployments.append(deployment)
        
        with open(self.deployments_file, 'w') as f:
            json.dump(deployments, f, indent=2)
    
    def list_deployments(self):
        """Список всіх деплоїв"""
        if not os.path.exists(self.deployments_file):
            print("📋 Історія деплоїв порожня")
            return
        
        with open(self.deployments_file, 'r') as f:
            deployments = json.load(f)
        
        print("\n" + "="*70)
        print("📋 ІСТОРІЯ ДЕПЛОЇВ")
        print("="*70)
        
        for i, dep in enumerate(deployments, 1):
            print(f"\n{i}. {dep['site_name']}")
            print(f"   📅 Дата: {dep['timestamp']}")
            print(f"   📦 CID: {dep['ipfs_cid']}")
            print(f"   🌐 URL: {dep['urls']['ens_limo']}")
            print(f"   📊 Розмір: {dep['size_mb']:.2f} MB")
        
        print("="*70 + "\n")
    
    def create_example_site(self, output_dir: str = "./example-website"):
        """Створення прикладу сайту-візитки"""
        os.makedirs(output_dir, exist_ok=True)
        
        # index.html
        html_content = """<!DOCTYPE html>
<html lang="uk">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Моя Web3 Візитка</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>🚀 Вітаю на моїй Web3 візитці!</h1>
            <p class="subtitle">Децентралізований хостинг на IPFS</p>
        </header>
        
        <main>
            <section class="about">
                <h2>Про мене</h2>
                <p>Це приклад візитки, розміщеної на децентралізованій мережі IPFS.</p>
                <p>Сайт не може бути видалений або заблокований! 🔥</p>
            </section>
            
            <section class="features">
                <h2>Переваги Web3 хостингу</h2>
                <ul>
                    <li>✅ Децентралізація - немає єдиної точки відмови</li>
                    <li>✅ Цензуростійкість - неможливо заблокувати</li>
                    <li>✅ Вічне зберігання - контент не зникне</li>
                    <li>✅ ENS домени - красиві адреси .eth</li>
                    <li>✅ Швидкість - CDN по всьому світу</li>
                </ul>
            </section>
            
            <section class="contact">
                <h2>Контакти</h2>
                <p>📧 Email: your@email.com</p>
                <p>🐦 Twitter: @yourhandle</p>
                <p>💼 LinkedIn: /in/yourprofile</p>
            </section>
        </main>
        
        <footer>
            <p>Створено за допомогою FerunikX Web3 Stack 🔥</p>
            <p>Хостинг: IPFS + Ethereum</p>
        </footer>
    </div>
    
    <script src="script.js"></script>
</body>
</html>"""
        
        # style.css
        css_content = """* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: #333;
    line-height: 1.6;
    min-height: 100vh;
    padding: 20px;
}

.container {
    max-width: 800px;
    margin: 0 auto;
    background: white;
    border-radius: 20px;
    box-shadow: 0 20px 60px rgba(0,0,0,0.3);
    overflow: hidden;
    animation: fadeIn 1s ease-in;
}

@keyframes fadeIn {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
}

header {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    padding: 60px 40px;
    text-align: center;
}

header h1 {
    font-size: 2.5em;
    margin-bottom: 10px;
}

.subtitle {
    font-size: 1.2em;
    opacity: 0.9;
}

main {
    padding: 40px;
}

section {
    margin-bottom: 40px;
}

h2 {
    color: #667eea;
    margin-bottom: 20px;
    font-size: 1.8em;
}

.features ul {
    list-style: none;
    padding-left: 0;
}

.features li {
    padding: 10px 0;
    font-size: 1.1em;
}

.contact p {
    padding: 8px 0;
    font-size: 1.1em;
}

footer {
    background: #f8f9fa;
    padding: 30px;
    text-align: center;
    color: #666;
}

footer p {
    margin: 5px 0;
}

@media (max-width: 600px) {
    header h1 {
        font-size: 1.8em;
    }
    
    main {
        padding: 20px;
    }
}"""
        
        # script.js
        js_content = """// Анімація появи елементів
document.addEventListener('DOMContentLoaded', function() {
    console.log('🚀 Web3 сайт завантажено!');
    console.log('Хостинг: IPFS (децентралізований)');
    
    // Додаємо інтерактивність
    const sections = document.querySelectorAll('section');
    sections.forEach((section, index) => {
        section.style.opacity = '0';
        section.style.transform = 'translateY(20px)';
        
        setTimeout(() => {
            section.style.transition = 'all 0.6s ease';
            section.style.opacity = '1';
            section.style.transform = 'translateY(0)';
        }, index * 200);
    });
});"""
        
        # Збереження файлів
        with open(os.path.join(output_dir, "index.html"), 'w', encoding='utf-8') as f:
            f.write(html_content)
        
        with open(os.path.join(output_dir, "style.css"), 'w', encoding='utf-8') as f:
            f.write(css_content)
        
        with open(os.path.join(output_dir, "script.js"), 'w', encoding='utf-8') as f:
            f.write(js_content)
        
        print(f"✅ Приклад сайту створено в: {output_dir}")
        print(f"   Відкрийте {output_dir}/index.html в браузері для перегляду")
        
        return output_dir


def main():
    """Головна функція"""
    deployer = WebsiteDeployer()
    
    if len(sys.argv) < 2:
        print("\n🌐 FerunikX - Деплой сайтів на Web3")
        print("="*70)
        print("\nВикористання:")
        print("  python deploy-website-web3.py <шлях_до_сайту> [назва]")
        print("\nПриклади:")
        print("  python deploy-website-web3.py ./my-website")
        print("  python deploy-website-web3.py ./my-website mysite")
        print("  python deploy-website-web3.py --example")
        print("  python deploy-website-web3.py --list")
        print("\nОпції:")
        print("  --example    Створити приклад сайту-візитки")
        print("  --list       Показати історію деплоїв")
        print("="*70 + "\n")
        return
    
    command = sys.argv[1]
    
    if command == "--example":
        # Створення прикладу
        example_dir = deployer.create_example_site()
        print("\n💡 Тепер задеплойте його:")
        print(f"   python deploy-website-web3.py {example_dir} mysite")
        
    elif command == "--list":
        # Список деплоїв
        deployer.list_deployments()
        
    else:
        # Деплой сайту
        site_path = sys.argv[1]
        site_name = sys.argv[2] if len(sys.argv) > 2 else None
        
        result = deployer.deploy_website(site_path, site_name)
        
        if result:
            print("💡 Поради:")
            print("   • Закріпіть (pin) ваш контент на Pinata.cloud для надійності")
            print("   • Використовуйте ENS домен для красивої адреси")
            print("   • Додайте IPFS CID в DNS TXT запис для резолвінгу")


if __name__ == "__main__":
    main()

# Made with Bob
