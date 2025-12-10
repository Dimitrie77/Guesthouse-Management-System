<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page language="java" import="java.lang.*,java.math.*,db.*,java.sql.*, java.io.*, java.util.*"%>
<!DOCTYPE html>
<html lang="ro">
<head>
    <meta charset="UTF-8">
    <title>Adauga Client</title>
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
            <a href="tabela_Clienti.jsp" class="btn btn-outline-secondary btn-sm rounded-pill px-3">
                <i class="fa-solid fa-list"></i> Lista Clienți
            </a>
        </div>
    </nav>

    <div class="container">

        <%
            // Verificam daca s-au trimis date prin formular
            String nume = request.getParameter("nume");
            String prenume = request.getParameter("prenume");
            String email = request.getParameter("email");
            String telefon = request.getParameter("telefon");

            // CAZUL 1: Datele au fost trimise (SUCCES)
            if (nume != null) {
                jb.connect();
                jb.adaugaClient(nume, prenume, email, telefon);
                jb.disconnect();
        %>
            <div class="main-card success-wrapper">
                <div class="success-icon">
                    <i class="fa-solid fa-circle-check"></i>
                </div>
                <h2 class="fw-bold text-dark mb-3">Client Adăugat!</h2>
                <p class="text-muted mb-4 fs-5">
                    Clientul <b><%= nume %> <%= prenume %></b> a fost înregistrat cu succes în baza de date.
                </p>
                <div class="d-flex justify-content-center gap-3">
                    <a href="tabela_Clienti.jsp" class="btn btn-outline-secondary rounded-pill px-4">
                        <i class="fa-solid fa-arrow-left me-2"></i> Înapoi la Listă
                    </a>
                    <a href="nou_Client.jsp" class="btn btn-primary rounded-pill px-4" style="background-color: #2c3e50; border: none;">
                        <i class="fa-solid fa-plus me-2"></i> Adaugă încă unul
                    </a>
                </div>
            </div>

        <%
            } else {
            // CAZUL 2: Formularul initial (GOL)
        %>
            <div class="main-card">
                <div class="page-header">
                    <h3 class="mb-2 fw-bold"><i class="fa-solid fa-user-plus me-2"></i>Adaugă Client Nou</h3>
                    <p class="mb-0 opacity-75">Completează detaliile de mai jos pentru a înregistra un client</p>
                </div>

                <div class="form-section">
                    <form action="nou_Client.jsp" method="post">
                        
                        <div class="row">
                            <div class="col-md-6 mb-4">
                                <label class="form-label">Nume</label>
                                <div class="input-group border rounded">
                                    <span class="input-group-text border-0"><i class="fa-solid fa-user"></i></span>
                                    <input type="text" name="nume" class="form-control border-0" placeholder="Ex: Popescu" required>
                                </div>
                            </div>

                            <div class="col-md-6 mb-4">
                                <label class="form-label">Prenume</label>
                                <div class="input-group border rounded">
                                    <span class="input-group-text border-0"><i class="fa-regular fa-user"></i></span>
                                    <input type="text" name="prenume" class="form-control border-0" placeholder="Ex: Andrei" required>
                                </div>
                            </div>
                        </div>

                        <div class="mb-4">
                            <label class="form-label">Adresă Email</label>
                            <div class="input-group border rounded">
                                <span class="input-group-text border-0"><i class="fa-solid fa-envelope"></i></span>
                                <input type="text" name="email" class="form-control border-0" placeholder="exemplu@email.com">
                            </div>
                        </div>

                        <div class="mb-5">
                            <label class="form-label">Număr Telefon</label>
                            <div class="input-group border rounded">
                                <span class="input-group-text border-0"><i class="fa-solid fa-phone"></i></span>
                                <input type="text" name="telefon" class="form-control border-0" placeholder="07xx xxx xxx">
                            </div>
                        </div>

                        <div class="d-flex justify-content-between align-items-center border-top pt-4">
                            <a href="tabela_Clienti.jsp" class="text-decoration-none text-muted">
                                <i class="fa-solid fa-xmark me-1"></i> Renunță
                            </a>
                            <button type="submit" class="btn btn-save shadow">
                                <i class="fa-solid fa-check me-2"></i> Salvează Clientul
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