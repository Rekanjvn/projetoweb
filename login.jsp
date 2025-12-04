<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="header.jsp" %>

<div class="flex-grow flex items-center justify-center py-12 px-4 sm:px-6 lg:px-8 bg-off-white relative overflow-hidden">
    
    <div class="absolute top-0 right-0 w-64 h-64 bg-accent/10 rounded-full filter blur-3xl translate-x-1/2 -translate-y-1/2"></div>
    
    <div class="max-w-md w-full space-y-8 glass-card p-10 rounded-xl relative z-10">
        <div class="text-center">
            <h2 class="font-serif text-3xl font-bold text-primary">Acesso Restrito</h2>
            <p class="mt-2 text-sm text-secondary">Acesse sua área exclusiva</p>
        </div>

        <% 
            String msg = request.getParameter("msg");
            String erro = request.getParameter("erro");
            if("sucesso".equals(msg)) {
        %>
            <div class="bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded relative text-center text-sm" role="alert">
                <strong class="font-bold">Sucesso!</strong> Cadastro realizado. Faça login.
            </div>
        <% } %>

        <% if("invalido".equals(erro)) { %>
            <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded relative text-center text-sm" role="alert">
                <strong class="font-bold">Erro:</strong> Email ou senha incorretos.
            </div>
        <% } %>

        <form class="mt-8 space-y-6" action="processa_login.jsp" method="post">
            <div class="rounded-md shadow-sm space-y-4">
                <div>
                    <label for="email" class="block text-xs uppercase tracking-widest mb-1 text-secondary">Email</label>
                    <input id="email" name="email" type="email" required class="appearance-none relative block w-full px-3 py-3 border border-gray-300 placeholder-gray-500 text-gray-900 rounded-md focus:outline-none focus:ring-accent focus:border-accent focus:z-10 sm:text-sm" placeholder="seu@email.com">
                </div>
                <div>
                    <label for="senha" class="block text-xs uppercase tracking-widest mb-1 text-secondary">Senha</label>
                    <input id="senha" name="senha" type="password" required class="appearance-none relative block w-full px-3 py-3 border border-gray-300 placeholder-gray-500 text-gray-900 rounded-md focus:outline-none focus:ring-accent focus:border-accent focus:z-10 sm:text-sm" placeholder="********">
                </div>
            </div>

            <div>
                <button type="submit" class="group relative w-full flex justify-center py-3 px-4 border border-transparent text-sm font-medium rounded-md text-white bg-primary hover:bg-black focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-primary transition-colors duration-300 uppercase tracking-widest">
                    Entrar
                </button>
            </div>
            
            <div class="text-center mt-4">
                <a href="cadastro.jsp" class="text-sm text-accent hover:text-primary transition-colors">Não tem conta? Cadastre-se.</a>
            </div>
        </form>
    </div>
</div>

<%@ include file="footer.jsp" %>