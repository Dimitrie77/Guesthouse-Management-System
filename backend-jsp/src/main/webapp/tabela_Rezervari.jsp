<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page language="java" import="java.lang.*,java.math.*,db.*,java.sql.*, java.io.*, java.util.*"%>
<!DOCTYPE html>
<html lang="ro">
<head>
    <meta charset="UTF-8">
    <title>Lista Rezervari</title>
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
                    <h4 class="mb-0 fw-bold" style="color: #2c3e50;">Listă Rezervări</h4>
                    <small class="text-muted">Gestionează intrările și ieșirile</small>
                </div>
                <div>
                    <a href="nou_Rezervare.jsp" class="btn btn-custom-add shadow-sm">
                        <i class="fa-solid fa-calendar-plus me-2"></i> Rezervare Nouă
                    </a>
                </div>
            </div>

            <form action="sterge_Rezervare.jsp" method="post">
                <div class="table-responsive">
                    <table class="table mb-0">
                        <thead class="table-header-custom">
                            <tr>
                                <th class="text-center" style="width: 60px;"><i class="fa-solid fa-check-double"></i></th>
                                <th>ID</th>
                                <th>Client</th>
                                <th>Camera</th>
                                <th>Preț</th>
                                <th>Data Rezervării</th>
                            </tr>
                        </thead>
                        <tbody>
                        <%
                            jb.connect();
                            ResultSet rs = jb.vedeRezervare(); // Metoda cu JOIN
                            long x;
                            while (rs.next()) {
                                x = rs.getInt("idrezervare");
                        %>
                        <tr>
                            <td class="text-center">
                                <input class="form-check-input" type="checkbox" name="primarykey" value="<%= x%>" style="cursor: pointer; transform: scale(1.2);">
                            </td>
                            <td><span class="id-badge">#<%=x%></span></td>
                            <td>
                                <div class="fw-bold text-dark"><i class="fa-regular fa-user me-2"></i><%=rs.getString("nume")%> <%=rs.getString("prenume")%></div>
                            </td>
                            <td>
                                <span class="badge bg-info text-dark"><i class="fa-solid fa-bed me-1"></i> <%=rs.getString("numar")%></span>
                            </td>
                            <td>
                                <%=rs.getString("pret")%> RON
                            </td>
                            <td>
                                <span class="text-muted"><i class="fa-regular fa-calendar me-2"></i><%=rs.getDate("data_rezervare")%></span>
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