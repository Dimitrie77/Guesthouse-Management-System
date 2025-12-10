<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page language="java" import="java.lang.*,java.math.*,db.*,java.sql.*, java.io.*, java.util.*"%>
<!DOCTYPE html>
<html lang="ro">
<head>
    <meta charset="UTF-8">
    <title>Modifica Clienti</title>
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
                <i class="fa-solid fa-hotel text-primary"></i><span class="text-primary">Pensiune</span>
            </a>
            <a href="index.html" class="btn btn-outline-secondary btn-sm rounded-pill px-3">
                <i class="fa-solid fa-arrow-left"></i> Meniu Principal
            </a>
        </div>
    </nav>

    <div class="container">
        <div class="main-card">
            <div class="page-header">
                <div>
                    <h4 class="mb-0 fw-bold">Modifică Client</h4>
                    <small class="text-muted">Apasă pe butonul din stânga pentru a edita clientul</small>
                </div>
            </div>

            <div class="table-responsive">
                <table class="table mb-0">
                    <thead class="table-header-custom">
                        <tr>
                            <th class="text-center" style="width: 100px;">Acțiuni</th>
                            <th>ID</th>
                            <th>Nume Complet</th>
                            <th>Email</th>
                            <th>Telefon</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        jb.connect();
                        ResultSet rs = jb.vedeTabela("clienti");
                        long x;
                        while (rs.next()) {
                            x = rs.getInt("idclient");
                    %>
                    <tr>
                        <td class="text-center">
                            <a href="m1_Client.jsp?primarykey=<%= x %>" class="btn btn-info btn-sm text-white rounded-pill shadow-sm" title="Editează">
                                <i class="fa-solid fa-pen-to-square"></i> Editează
                            </a>
                        </td>
                        <td><span class="id-badge">#<%=x%></span></td>
                        <td>
                            <div class="fw-bold text-dark"><%=rs.getString("nume")%> <%=rs.getString("prenume")%></div>
                        </td>
                        <td><%=rs.getString("email")%></td>
                        <td><%=rs.getString("telefon")%></td>
                    </tr>
                    <%
                        }
                        rs.close();
                        jb.disconnect();
                    %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>