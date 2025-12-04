<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    String email = request.getParameter("email");
    String senha = request.getParameter("senha");

    String driver = "com.mysql.cj.jdbc.Driver";
    String url = "jdbc:mysql://localhost:3306/arquitetura?useTimezone=true&serverTimezone=UTC";
    String user = "root";
    String password = ""; 

    try {
        Class.forName(driver);
        Connection conn = DriverManager.getConnection(url, user, password);
        
        String sql = "SELECT * FROM usuarios WHERE email = ? AND senha = ?";
        PreparedStatement stmt = conn.prepareStatement(sql);
        stmt.setString(1, email);
        stmt.setString(2, senha);
        
        ResultSet rs = stmt.executeQuery();

        if (rs.next()) {
            
            session.setAttribute("usuario_nome", rs.getString("nome"));
            session.setAttribute("usuario_email", rs.getString("email"));
            
            conn.close();
            response.sendRedirect("meus-projetos.jsp");
        } else {
            conn.close();
            response.sendRedirect("login.jsp?erro=invalido");
        }
        
    } catch (Exception e) {
        e.printStackTrace();
        response.sendRedirect("login.jsp?erro=erro_interno");
    }
%>