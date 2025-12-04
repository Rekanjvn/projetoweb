<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String usuarioNome = (String) session.getAttribute("usuario_nome");
    if (usuarioNome == null) {
        response.sendRedirect("login.jsp");
        return; 
    }
%>

<jsp:include page="header.jsp" />

<div class="flex-grow py-12 bg-off-white">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        <div class="mb-10 text-center md:text-left border-b border-gray-200 pb-6">
            <h2 class="font-serif text-3xl md:text-4xl text-primary">Área Exclusiva: <span class="text-accent italic">Meus Projetos</span></h2>
            <p class="mt-2 text-secondary font-light">
                Bem-vindo(a), <strong class="text-primary font-normal"><%= usuarioNome %></strong>! Acompanhe aqui o andamento dos seus sonhos.
            </p>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
            <!--xard 1 -->
            <div class="glass-card rounded-lg overflow-hidden group hover:shadow-xl transition-all duration-300">
                <div class="h-48 bg-gray-200 relative overflow-hidden">
                    
                    <div class="absolute inset-0 flex items-center justify-center text-gray-400">
                        <img src="./img/Imagem1.png" alt="">
                    </div>
                    
                    <div class="absolute inset-0 bg-black/20 opacity-0 group-hover:opacity-100 transition-opacity duration-300"></div>
                </div>
                <div class="p-6">
                    <div class="flex justify-between items-start mb-2">
                        <h3 class="font-serif text-xl font-bold text-primary">Residência Silva</h3>
                        <span class="bg-yellow-100 text-yellow-800 text-xs font-semibold px-2.5 py-0.5 rounded uppercase tracking-wider">Em Aprovação</span>
                    </div>
                    <p class="text-sm text-secondary mb-4">Projeto residencial unifamiliar com foco em sustentabilidade.</p>
                    </button>
                </div>
            </div>
            
            <!--xard 2 -->
            <div class="glass-card rounded-lg overflow-hidden group hover:shadow-xl transition-all duration-300">
                <div class="h-48 bg-gray-200 relative overflow-hidden">
                     <div class="absolute inset-0 flex items-center justify-center text-gray-400">
                        <img src="./img/Imagem2.png" alt="">
                    </div>
                     <div class="absolute inset-0 bg-black/20 opacity-0 group-hover:opacity-100 transition-opacity duration-300"></div>
                </div>
                <div class="p-6">
                    <div class="flex justify-between items-start mb-2">
                        <h3 class="font-serif text-xl font-bold text-primary">Edifício Horizonte</h3>
                        <span class="bg-blue-100 text-blue-800 text-xs font-semibold px-2.5 py-0.5 rounded uppercase tracking-wider">Execução</span>
                    </div>
                    <p class="text-sm text-secondary mb-4">Complexo comercial no centro da cidade.</p>
                    </button>
                </div>
            </div>
        </div>
        
    </div>
</div>

<jsp:include page="footer.jsp" />