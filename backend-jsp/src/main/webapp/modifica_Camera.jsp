<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page language="java" import="java.lang.*,java.math.*,db.*,java.sql.*, java.io.*, java.util.*"%>
<!DOCTYPE html>
<html lang="ro">
<head>
    <meta charset="UTF-8">
    <title>Modifica Camere</title>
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
                    <h4 class="mb-0 fw-bold">Modifică Cameră</h4>
                    <small class="text-muted">Editează prețul sau numărul camerei direct din listă</small>
                </div>
            </div>

            <div class="table-responsive">
                <table class="table mb-0">
                    <thead class="table-header-custom">
                        <tr>
                            <th class="text-center" style="width: 100px;">Acțiuni</th>
                            <th>ID</th>
                            <th>Număr Cameră</th>
                            <th>Preț / Noapte</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        jb.connect();
                        ResultSet rs = jb.vedeTabela("camere");
                        long x;
                        while (rs.next()) {
                            x = rs.getInt("idcamera");
                    %>
                    <tr>
                        <td class="text-center">
                            <a href="m1_Camera.jsp?primarykey=<%= x %>" class="btn btn-info btn-sm text-white rounded-pill shadow-sm">
                                <i class="fa-solid fa-pen-to-square"></i> Editează
                            </a>
                        </td>
                        <td><span class="id-badge">#<%=x%></span></td>
                        <td>
                            <div class="fw-bold text-dark"><i class="fa-solid fa-door-open me-2 text-muted"></i> <%=rs.getString("numar")%></div>
                        </td>
                        <td>
                            <span class="price-tag"><%=rs.getString("pret")%> RON</span>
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