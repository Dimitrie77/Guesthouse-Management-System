<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page language="java" import="java.lang.*,java.math.*,db.*,java.sql.*, java.io.*, java.util.*"%>
<!DOCTYPE html>
<html lang="ro">
<head>
    <meta charset="UTF-8">
    <title>Adauga Rezervare</title>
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
            <a href="tabela_Rezervari.jsp" class="btn btn-outline-secondary btn-sm rounded-pill px-3">
                <i class="fa-solid fa-list"></i> Lista Rezervări
            </a>
        </div>
    </nav>

    <div class="container">

        <%
            String idClient = request.getParameter("idclient");
            String idCamera = request.getParameter("idcamera");
            String dataRez = request.getParameter("data_rezervare");

            // CAZUL 1: Date Trimise (Insert)
            if (idClient != null) {
                jb.connect();
                // AICI A FOST MODIFICAREA: Convertim String in int
                int idClientInt = Integer.parseInt(idClient);
                int idCameraInt = Integer.parseInt(idCamera);
                
                jb.adaugaRezervare(idClientInt, idCameraInt, dataRez);
                jb.disconnect();
        %>
            <div class="main-card success-wrapper">
                <div class="success-icon">
                    <i class="fa-solid fa-calendar-check"></i>
                </div>
                <h2 class="fw-bold text-dark mb-3">Rezervare Confirmată!</h2>
                <p class="text-muted mb-4 fs-5">
                    Noua rezervare a fost înregistrată cu succes în sistem.
                </p>
                <div class="d-flex justify-content-center gap-3">
                    <a href="tabela_Rezervari.jsp" class="btn btn-outline-secondary rounded-pill px-4">
                        <i class="fa-solid fa-arrow-left me-2"></i> Înapoi la Listă
                    </a>
                    <a href="nou_Rezervare.jsp" class="btn btn-primary rounded-pill px-4" style="background-color: #2c3e50; border: none;">
                        <i class="fa-solid fa-plus me-2"></i> Adaugă încă una
                    </a>
                </div>
            </div>

        <%
            } else {
            // CAZUL 2: Formular Gol -> Trebuie sa incarcam listele din DB
                jb.connect();
                ResultSet rs1 = jb.vedeTabela("clienti");
                ResultSet rs2 = jb.vedeTabela("camere");
        %>
            <div class="main-card">
                <div class="page-header">
                    <h3 class="mb-2 fw-bold"><i class="fa-solid fa-calendar-plus me-2"></i>Rezervare Nouă</h3>
                    <p class="mb-0 opacity-75">Selectează clientul, camera și perioada</p>
                </div>

                <div class="form-section">
                    <form action="nou_Rezervare.jsp" method="post">
                        
                        <div class="row">
                            <div class="col-md-6 mb-4">
                                <label class="form-label">Client</label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="fa-solid fa-user"></i></span>
                                    <select name="idclient" class="form-select" required>
                                        <option value="" disabled selected>Alege un client...</option>
                                    <% while(rs1.next()){ %>
                                        <option value="<%= rs1.getInt("idclient") %>">
                                            <%= rs1.getString("nume") %> <%= rs1.getString("prenume") %>
                                        </option>
                                    <% } %>
                                    </select>
                                    <a href="nou_Client.jsp" class="btn btn-outline-success" title="Adaugă Client Nou">
                                        <i class="fa-solid fa-plus"></i>
                                    </a>
                                </div>
                            </div>

                            <div class="col-md-6 mb-4">
                                <label class="form-label">Cameră</label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="fa-solid fa-bed"></i></span>
                                    <select name="idcamera" class="form-select" required>
                                        <option value="" disabled selected>Alege o cameră...</option>
                                    <% while(rs2.next()){ %>
                                        <option value="<%= rs2.getInt("idcamera") %>">
                                            Camera <%= rs2.getString("numar") %> (<%= rs2.getString("pret") %> RON)
                                        </option>
                                    <% } %>
                                    </select>
                                </div>
                            </div>
                        </div>

                        <div class="mb-5">
                            <label class="form-label">Data Check-in (YYYY-MM-DD)</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="fa-solid fa-calendar-day"></i></span>
                                <input type="text" name="data_rezervare" class="form-control" placeholder="2025-05-20" required>
                            </div>
                            <div class="form-text">Formatul datei trebuie să fie An-Lună-Zi.</div>
                        </div>

                        <div class="d-flex justify-content-between align-items-center border-top pt-4">
                            <a href="tabela_Rezervari.jsp" class="text-decoration-none text-muted">
                                <i class="fa-solid fa-xmark me-1"></i> Renunță
                            </a>
                            <button type="submit" class="btn btn-save shadow">
                                <i class="fa-solid fa-check me-2"></i> Salvează Rezervarea
                            </button>
                        </div>

                    </form>
                </div>
            </div>
        <%
                rs1.close();
                rs2.close();
                jb.disconnect();
            }
        %>

    </div>
</body>
</html>