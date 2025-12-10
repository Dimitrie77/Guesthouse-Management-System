<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page language="java" import="java.lang.*,java.math.*,db.*,java.sql.*, java.io.*, java.util.*"%>
<!DOCTYPE html>
<html lang="ro">
<head>
    <meta charset="UTF-8">
    <title>Adauga Camera</title>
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
            <a href="tabela_Camere.jsp" class="btn btn-outline-secondary btn-sm rounded-pill px-3">
                <i class="fa-solid fa-list"></i> Lista Camere
            </a>
        </div>
    </nav>

    <div class="container">

        <%
            String numar = request.getParameter("numar");
            String pret = request.getParameter("pret");

            // CAZUL 1: SUCCES (Datele au fost trimise)
            if (numar != null) {
                jb.connect();
                jb.adaugaCamera(numar, pret);
                jb.disconnect();
        %>
            <div class="main-card success-wrapper">
                <div class="success-icon">
                    <i class="fa-solid fa-circle-check"></i>
                </div>
                <h2 class="fw-bold text-dark mb-3">Cameră Adăugată!</h2>
                <p class="text-muted mb-4 fs-5">
                    Camera numărul <b><%= numar %></b> (Preț: <%= pret %> RON) a fost salvată.
                </p>
                <div class="d-flex justify-content-center gap-3">
                    <a href="tabela_Camere.jsp" class="btn btn-outline-secondary rounded-pill px-4">
                        <i class="fa-solid fa-arrow-left me-2"></i> Înapoi la Listă
                    </a>
                    <a href="nou_Camera.jsp" class="btn btn-primary rounded-pill px-4" style="background-color: #2c3e50; border: none;">
                        <i class="fa-solid fa-plus me-2"></i> Adaugă încă una
                    </a>
                </div>
            </div>

        <%
            } else {
            // CAZUL 2: FORMULAR (Prima accesare)
        %>
            <div class="main-card">
                <div class="page-header">
                    <h3 class="mb-2 fw-bold"><i class="fa-solid fa-bed me-2"></i>Adaugă Cameră Nouă</h3>
                    <p class="mb-0 opacity-75">Completează detaliile pentru a înregistra o nouă cameră</p>
                </div>

                <div class="form-section">
                    <form action="nou_Camera.jsp" method="post">
                        
                        <div class="mb-4">
                            <label class="form-label">Număr Cameră</label>
                            <div class="input-group border rounded">
                                <span class="input-group-text border-0"><i class="fa-solid fa-door-open"></i></span>
                                <input type="text" name="numar" class="form-control border-0" placeholder="Ex: 101, 204B" required>
                            </div>
                        </div>

                        <div class="mb-5">
                            <label class="form-label">Preț pe noapte (RON)</label>
                            <div class="input-group border rounded">
                                <span class="input-group-text border-0"><i class="fa-solid fa-tag"></i></span>
                                <input type="text" name="pret" class="form-control border-0" placeholder="Ex: 250" required>
                            </div>
                        </div>

                        <div class="d-flex justify-content-between align-items-center border-top pt-4">
                            <a href="tabela_Camere.jsp" class="text-decoration-none text-muted">
                                <i class="fa-solid fa-xmark me-1"></i> Renunță
                            </a>
                            <button type="submit" class="btn btn-save shadow">
                                <i class="fa-solid fa-check me-2"></i> Salvează Camera
                            </button>
                        </div>

                    </form>
                </div>
            </div>
        <%
            }
        %>

    </div>

</body>
</html>