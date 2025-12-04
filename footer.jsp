<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

   
    <footer class="bg-primary text-white py-12 border-t border-gray-800 mt-auto">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 flex flex-col md:flex-row justify-between items-center">
            <div class="mb-6 md:mb-0">
                <span class="font-serif text-xl font-semibold">DN<span class="text-accent">.</span>Arquitetura</span>
            </div>
            
            <div class="flex space-x-6 mb-6 md:mb-0">
                <a href="#" class="text-gray-400 hover:text-white transition-colors"><i data-lucide="instagram" class="w-5 h-5"></i></a>
                <a href="#" class="text-gray-400 hover:text-white transition-colors"><i data-lucide="facebook" class="w-5 h-5"></i></a>
                <a href="#" class="text-gray-400 hover:text-white transition-colors"><i data-lucide="linkedin" class="w-5 h-5"></i></a>
            </div>

            <div class="text-gray-500 text-xs text-center md:text-right">
                &copy; 2024 Danielle Nogueira Arquitetura. Todos os direitos reservados.
            </div>
        </div>
    </footer>

    
    <script>
        
        lucide.createIcons();

        
        const btn = document.getElementById('mobile-menu-btn');
        const menu = document.getElementById('mobile-menu');
        const closeBtn = document.getElementById('close-menu-btn');
        const links = document.querySelectorAll('.mobile-link');

        function toggleMenu() {
            if(!menu) return;
            const isClosed = menu.classList.contains('translate-x-full');
            if (isClosed) {
                menu.classList.remove('translate-x-full');
            } else {
                menu.classList.add('translate-x-full');
            }
        }

        if(btn) btn.addEventListener('click', toggleMenu);
        if(closeBtn) closeBtn.addEventListener('click', toggleMenu);
        
        links.forEach(link => {
            link.addEventListener('click', toggleMenu);
        });

        
        const navbar = document.getElementById('navbar');
        window.addEventListener('scroll', () => {
            if(!navbar) return;
            if (window.scrollY > 50) {
                navbar.classList.add('shadow-md');
            } else {
                navbar.classList.remove('shadow-md');
            }
        });
    </script>
</body>
</html>