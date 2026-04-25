// Анімація появи елементів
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
});