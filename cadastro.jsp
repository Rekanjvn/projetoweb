<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="header.jsp" %>

<div class="flex-grow flex items-center justify-center py-12 px-4 sm:px-6 lg:px-8 bg-off-white relative overflow-hidden">
     <div class="absolute bottom-0 left-0 w-64 h-64 bg-accent/10 rounded-full filter blur-3xl -translate-x-1/2 translate-y-1/2"></div>

    <div class="max-w-md w-full space-y-8 glass-card p-10 rounded-xl relative z-10">
        <div class="text-center">
            <h2 class="font-serif text-3xl font-bold text-primary">Criar Conta</h2>
            <p class="mt-2 text-sm text-secondary">Junte-se a nós</p>
        </div>

        <% String erro = request.getParameter("erro"); %>
        <% if("erro_banco".equals(erro)) { %>
            <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded relative text-center text-sm" role="alert">
                <strong class="font-bold">Atenção:</strong> O email já pode estar em uso ou houve erro no sistema.
            </div>
        <% } %>

        <form class="mt-8 space-y-6" action="processa_cadastro.jsp" method="post">
            <div class="rounded-md shadow-sm space-y-4">
                <div>
                    <label class="block text-xs uppercase tracking-widest mb-1 text-secondary">Nome Completo</label>
                    <input type="text" name="nome" required class="appearance-none relative block w-full px-3 py-3 border border-gray-300 placeholder-gray-500 text-gray-900 rounded-md focus:outline-none focus:ring-accent focus:border-accent sm:text-sm">
                </div>
                
                <div>
                    <label class="block text-xs uppercase tracking-widest mb-1 text-secondary">Email</label>
                    <input type="email" name="email" required class="appearance-none relative block w-full px-3 py-3 border border-gray-300 placeholder-gray-500 text-gray-900 rounded-md focus:outline-none focus:ring-accent focus:border-accent sm:text-sm">
                </div>
                
                <div>
                    <label class="block text-xs uppercase tracking-widest mb-1 text-secondary">Senha</label>
                    <input type="password" name="senha" required class="appearance-none relative block w-full px-3 py-3 border border-gray-300 placeholder-gray-500 text-gray-900 rounded-md focus:outline-none focus:ring-accent focus:border-accent sm:text-sm">
                </div>
            </div>

            <div>
                <button type="submit" class="group relative w-full flex justify-center py-3 px-4 border border-transparent text-sm font-medium rounded-md text-white bg-accent hover:bg-opacity-90 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-accent transition-colors duration-300 uppercase tracking-widest">
                    Cadastrar
                </button>
            </div>
        </form>
    </div>
</div>

<%@ include file="footer.jsp" %>