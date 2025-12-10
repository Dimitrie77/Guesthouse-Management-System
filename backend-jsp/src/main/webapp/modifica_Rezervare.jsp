<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page language="java" import="java.lang.*,java.math.*,db.*,java.sql.*, java.io.*, java.util.*"%>
<!DOCTYPE html>
<html lang="ro">
<head>
    <meta charset="UTF-8">
    <title>Modifica Rezervare</title>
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
            <a href="index.html" class="btn btn-outline-secondary btn-sm rounded-pill px-3">
                <i class="fa-solid fa-arrow-left"></i> Meniu Principal
            </a>
        </div>
    </nav>

    <div class="container">
        <div class="main-card">
            <div class="page-header">
                <div>
                    <h4 class="mb-0 fw-bold">Modifică Rezervare</h4>
                    <small class="text-muted">Apasă pe Editează pentru a schimba detaliile rezervării</small>
                </div>
            </div>

            <div class="table-responsive">
                <table class="table mb-0">
                    <thead class="table-header-custom">
                        <tr>
                            <th class="text-center" style="width: 100px;">Acțiuni</th>
                            <th>ID</th>
                            <th>Client</th>
                            <th>Camera</th>
                            <th>Data Rezervării</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        jb.connect();
                        ResultSet rs = jb.vedeRezervare();
                        long x;
                        while (rs.next()) {
                            x = rs.getInt("idrezervare");
                    %>
                    <tr>
                        <td class="text-center">
                            <a href="m1_Rezervare.jsp?primarykey=<%= x %>" class="btn btn-info btn-sm text-white rounded-pill shadow-sm">
                                <i class="fa-solid fa-pen-to-square"></i> Editează
                            </a>
                        </td>
                        <td><span class="id-badge">#<%=x%></span></td>
                        <td>
                            <div class="fw-bold text-dark"><i class="fa-regular fa-user me-2"></i> <%=rs.getString("nume")%> <%=rs.getString("prenume")%></div>
                        </td>
                        <td>
                            <span class="badge bg-info text-dark bg-opacity-25 border border-info"><i class="fa-solid fa-bed me-1"></i> Camera <%=rs.getString("numar")%></span>
                        </td>
                        <td>
                            <span class="text-muted"><i class="fa-solid fa-calendar-day me-2"></i><%=rs.getDate("data_rezervare")%></span>
                        </td>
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