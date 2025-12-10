<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page language="java" import="java.lang.*,java.math.*,db.*,java.sql.*, java.io.*, java.util.*"%>
<!DOCTYPE html>
<html lang="ro">
<head>
    <meta charset="UTF-8">
    <title>Stergere Rezervare</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="table.css" rel="stylesheet" type="text/css" />
</head>

<jsp:useBean id="jb" scope="session" class="db.JavaBean" />
<jsp:setProperty name="jb" property="*" />

<body>
    <nav class="navbar navbar-light bg-white shadow-sm mb-4">
        <div class="container">
            <a class="navbar-brand fw-bold text-dark" href="index.html">
                <i class="fa-solid fa-hotel text-primary"></i> <span class="text-primary">Pensiune</span>
            </a>
        </div>
    </nav>

    <div class="container">
<%
    String[] s = request.getParameterValues("primarykey");

    if (s != null && s.length > 0) {
        jb.connect();
        jb.stergeDateTabela(s, "rezervari", "idrezervare");
        jb.disconnect();
%>
        <div class="main-card centered-card">
            <div class="state-icon icon-success"><i class="fa-regular fa-trash-can"></i></div>
            <h2 class="state-title">Rezervări Anulate!</h2>
            <p class="state-message">Rezervările selectate au fost șterse cu succes din sistem.</p>
            
            <div class="d-flex justify-content-center gap-3">
                <a href="tabela_Rezervari.jsp" class="btn btn-action">Înapoi la Listă</a>
            </div>
        </div>
<%
    } else {
%>
        <div class="main-card centered-card">
            <div class="state-icon icon-warning"><i class="fa-solid fa-triangle-exclamation"></i></div>
            <h2 class="state-title">Atenție!</h2>
            <p class="state-message">Nu ai selectat nicio rezervare pentru ștergere.</p>
            
            <div class="d-flex justify-content-center gap-3">
                <a href="tabela_Rezervari.jsp" class="btn btn-action">Mergi la Tabel</a>
            </div>
        </div>
<%
    }
%>
    </div>
</body>
</html>