<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Recupera o nome da sessão (se existir)
    String nomeUsuario = (String) session.getAttribute("usuario_nome");
%>
<!DOCTYPE html>
<html lang="pt-BR" class="scroll-smooth">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danielle Nogueira | Arquitetura</title>
    
    
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    fontFamily: {
                        sans: ['Lato', 'sans-serif'],
                        serif: ['Playfair Display', 'serif'],
                    },
                    colors: {
                        primary: '#1a1a1a',
                        secondary: '#8c8c8c',
                        accent: '#c5a47e',
                        'off-white': '#f9f9f9',
                    }
                }
            }
        }
    </script>
    
    
    <script src="https://unpkg.com/lucide@latest"></script>
    
    
    <link rel="stylesheet" href="style.css">
</head>
<body class="antialiased flex flex-col min-h-screen">

    
    <nav class="fixed w-full z-50 glass-nav transition-all duration-300" id="navbar">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="flex justify-between items-center h-20">
                
                <div class="flex-shrink-0 flex items-center">
                    <a href="index.jsp" class="font-serif text-2xl font-semibold tracking-wide text-primary">
                        DN<span class="text-accent">.</span>Arquitetura
                    </a>
                </div>

                
                <div class="hidden md:flex space-x-8 items-center">
                    <a href="index.jsp" class="text-sm uppercase tracking-widest hover:text-accent transition-colors duration-300">Início</a>
                    <a href="meus-projetos.jsp" class="text-sm uppercase tracking-widest hover:text-accent transition-colors duration-300">Meus Projetos</a>
                    
                    <% if(nomeUsuario == null) { %>
                        <a href="login.jsp" class="text-sm uppercase tracking-widest hover:text-accent transition-colors duration-300">Login</a>
                        <a href="cadastro.jsp" class="bg-primary text-white px-6 py-2 rounded-full text-sm uppercase tracking-wider hover:bg-accent transition-colors duration-300">Cadastre-se</a>
                    <% } else { %>
                        <span class="text-sm text-secondary">Olá, <%= nomeUsuario %></span>
                        <a href="logout.jsp" class="text-sm uppercase tracking-widest text-red-500 hover:text-red-700 transition-colors duration-300">Sair</a>
                    <% } %>
                </div>

                
                <div class="md:hidden flex items-center">
                    <button id="mobile-menu-btn" class="text-primary hover:text-accent focus:outline-none">
                        <i data-lucide="menu" class="w-8 h-8"></i>
                    </button>
                </div>
            </div>
        </div>

        
        <div id="mobile-menu" class="fixed inset-0 z-40 bg-white/95 backdrop-blur-xl transform translate-x-full transition-transform duration-300 ease-in-out md:hidden flex flex-col justify-center items-center space-y-8">
            <button id="close-menu-btn" class="absolute top-6 right-6 text-primary">
                <i data-lucide="x" class="w-8 h-8"></i>
            </button>
            <a href="index.jsp" class="mobile-link text-2xl font-serif text-primary hover:text-accent">Início</a>
            <a href="meus-projetos.jsp" class="mobile-link text-2xl font-serif text-primary hover:text-accent">Meus Projetos</a>
            
            <% if(nomeUsuario == null) { %>
                <a href="login.jsp" class="mobile-link text-2xl font-serif text-primary hover:text-accent">Login</a>
                <a href="cadastro.jsp" class="mobile-link text-2xl font-serif text-primary hover:text-accent">Cadastre-se</a>
            <% } else { %>
                <span class="text-lg text-secondary">Olá, <%= nomeUsuario %></span>
                <a href="logout.jsp" class="mobile-link text-2xl font-serif text-red-500">Sair</a>
            <% } %>
        </div>
    </nav>
    
    
    <div class="h-20"></div>