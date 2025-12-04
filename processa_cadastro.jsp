<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    String nome = request.getParameter("nome");
    String email = request.getParameter("email");
    String senha = request.getParameter("senha");

    
    String driver = "com.mysql.cj.jdbc.Driver";
    String url = "jdbc:mysql://localhost:3306/arquitetura?useTimezone=true&serverTimezone=UTC";
    String user = "root";
  

    try {
        Class.forName(driver);
        Connection conn = DriverManager.getConnection(url, user, password);
        
        String sql = "INSERT INTO usuarios (nome, email, senha) VALUES (?, ?, ?)";
        PreparedStatement stmt = conn.prepareStatement(sql);
        stmt.setString(1, nome);
        stmt.setString(2, email);
        stmt.setString(3, senha);
        
        stmt.execute();
        conn.close();
        
        response.sendRedirect("login.jsp?msg=sucesso");
        
    } catch (Exception e) {
        
        e.printStackTrace();
        response.sendRedirect("cadastro.jsp?erro=erro_banco");
    }
%>
