<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="header.jsp" %>


<section class="relative h-[80vh] flex items-center justify-center overflow-hidden bg-primary">
    <!-- Imagem de Fundo (Se a imagem do gato não existir, ficará um fundo escuro elegante) -->
    <div class="absolute inset-0 z-0">
        <img src="./img/FotoPRINCIPAL.jpg" alt="Background" class="w-full h-full object-cover opacity-60">
        <div class="absolute inset-0 bg-black/40"></div>
    </div>

    
    <div class="relative z-10 text-center text-white px-4 max-w-4xl">
        <p class="text-sm md:text-base uppercase tracking-[0.3em] mb-4 opacity-90 fade-in-up" style="animation-delay: 0.1s;">Portfólio Digital</p>
        <h2 class="font-serif text-5xl md:text-7xl leading-tight mb-6 fade-in-up" style="animation-delay: 0.3s;">
            Transformando sonhos <br> <span class="italic font-light text-accent">em espaços.</span>
        </h2>
        <p class="text-lg font-light mb-8 fade-in-up max-w-2xl mx-auto" style="animation-delay: 0.5s;">
            Bem-vindo ao portfólio digital da Arquiteta Danielle Nogueira.
        </p>
        <div class="fade-in-up" style="animation-delay: 0.7s;">
            <a href="#contato" class="inline-block border border-white px-8 py-3 text-sm uppercase tracking-widest hover:bg-white hover:text-primary transition-all duration-300">
                Entrar em Contato
            </a>
        </div>
    </div>
</section>


<section class="py-20 bg-white">
    <div class="max-w-4xl mx-auto px-4 sm:px-6 text-center">
        <span class="text-accent text-sm uppercase tracking-widest font-semibold block mb-2">Quem sou</span>
        <h3 class="font-serif text-4xl mb-8 text-primary">Sobre Mim</h3>
        <p class="text-secondary leading-relaxed text-lg font-light">
            Com mais de 10 anos de experiência, foco em arquitetura sustentável e moderna. Meus projetos buscam a harmonia entre funcionalidade e estética para criar ambientes únicos.
        </p>
    </div>
</section>


<section id="contato" class="py-20 bg-off-white relative">
    <div class="max-w-5xl mx-auto px-4 sm:px-6">
        <div class="glass-card p-10 md:p-16 rounded-sm shadow-xl text-center md:text-left grid md:grid-cols-2 gap-10 items-center">
            <div>
                <h3 class="font-serif text-3xl mb-4 text-primary">Vamos conversar?</h3>
                <p class="text-secondary mb-6">Entre em contato para agendar uma reunião ou solicitar um orçamento.</p>
            </div>
            <div class="space-y-4 text-left">
                <div class="flex items-center space-x-4">
                    <div class="w-10 h-10 rounded-full bg-primary flex items-center justify-center text-white">
                        <i data-lucide="mail" class="w-5 h-5"></i>
                    </div>
                    <div>
                        <p class="text-xs uppercase tracking-widest text-secondary">Email</p>
                        <p class="text-primary font-medium">contato@daniellenogueira.arq.br</p>
                    </div>
                </div>
                <div class="flex items-center space-x-4">
                    <div class="w-10 h-10 rounded-full bg-primary flex items-center justify-center text-white">
                        <i data-lucide="phone" class="w-5 h-5"></i>
                    </div>
                    <div>
                        <p class="text-xs uppercase tracking-widest text-secondary">Telefone</p>
                        <p class="text-primary font-medium">(11) 99999-8888</p>
                    </div>
                </div>
                <div class="flex items-center space-x-4">
                    <div class="w-10 h-10 rounded-full bg-primary flex items-center justify-center text-white">
                        <i data-lucide="map-pin" class="w-5 h-5"></i>
                    </div>
                    <div>
                        <p class="text-xs uppercase tracking-widest text-secondary">Endereço</p>
                        <p class="text-primary font-medium">Av. Paulista, 1000 - São Paulo/SP</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<%@ include file="footer.jsp" %>