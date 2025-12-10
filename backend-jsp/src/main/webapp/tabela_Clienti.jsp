<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page language="java" import="java.lang.*,java.math.*,db.*,java.sql.*, java.io.*, java.util.*"%>
<!DOCTYPE html>
<html lang="ro">
<head>
    <meta charset="UTF-8">
    <title>Lista Clienti</title>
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
                    <h4 class="mb-0 fw-bold" style="color: #2c3e50;">Listă Clienți</h4>
                    <small class="text-muted">Gestionează baza de date a clienților</small>
                </div>
                <div>
                    <a href="nou_Client.jsp" class="btn btn-custom-add shadow-sm">
                        <i class="fa-solid fa-user-plus me-2"></i> Adaugă Client
                    </a>
                </div>
            </div>

            <form action="sterge_Client.jsp" method="post">
                <div class="table-responsive">
                    <table class="table mb-0">
                        <thead class="table-header-custom">
                            <tr>
                                <th class="text-center" style="width: 60px;"><i class="fa-solid fa-check-double"></i></th>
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
                                <input class="form-check-input" type="checkbox" name="primarykey" value="<%= x%>" style="cursor: pointer; transform: scale(1.2);">
                            </td>
                            <td><span class="id-badge">#<%=x%></span></td>
                            <td>
                                <div class="fw-bold text-dark"><%=rs.getString("nume")%> <%=rs.getString("prenume")%></div>
                            </td>
                            <td>
                                <span class="text-muted"><i class="fa-regular fa-envelope me-2"></i><%=rs.getString("email")%></span>
                            </td>
                            <td>
                                <span class="text-muted"><i class="fa-solid fa-phone me-2"></i><%=rs.getString("telefon")%></span>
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

                <div class="p-4 bg-light d-flex justify-content-end border-top">
                    <button type="submit" class="btn btn-danger px-4 shadow-sm">
                        <i class="fa-solid fa-trash-can me-2"></i> Șterge Selectate
                    </button>
                </div>
            </form>
        </div>
    </div>

</body>
</html>