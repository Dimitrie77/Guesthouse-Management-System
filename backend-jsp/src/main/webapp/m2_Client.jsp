<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page language="java" import="java.lang.*,java.math.*,db.*,java.sql.*, java.io.*, java.util.*"%>
<!DOCTYPE html>
<html lang="ro">
<head>
    <meta charset="UTF-8">
    <title>Confirmare Modificare</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="table.css" rel="stylesheet" type="text/css" />
</head>
<jsp:useBean id="jb" scope="session" class="db.JavaBean" />
<jsp:setProperty name="jb" property="*" />
<body>
    <div class="container">
        <%
            jb.connect();
            int aux = java.lang.Integer.parseInt(request.getParameter("idclient"));
            String nume = request.getParameter("nume");
            String prenume = request.getParameter("prenume");
            String email = request.getParameter("email");
            String telefon = request.getParameter("telefon");
            String[] valori = {nume, prenume, email, telefon};
            String[] campuri = {"nume", "prenume", "email", "telefon"};
            jb.modificaTabela("clienti", "idclient", aux, campuri, valori);
            jb.disconnect();
        %>
        <div class="main-card centered-card">
            <div class="success-icon"><i class="fa-solid fa-circle-check"></i></div>
            <h2 class="state-title">Modificare Reușită!</h2>
            <p class="state-message">
                Datele clientului <b><%= nume %> <%= prenume %></b> au fost actualizate.
            </p>
            <div class="d-flex justify-content-center gap-3">
                <a href="index.html" class="btn btn-outline-secondary btn-action" style="background: white; color: #6c757d; border: 1px solid #6c757d;">Acasă</a>
                <a href="tabela_Clienti.jsp" class="btn btn-action">Vezi Tabelul</a>
            </div>
        </div>
    </div>
</body>
</html>