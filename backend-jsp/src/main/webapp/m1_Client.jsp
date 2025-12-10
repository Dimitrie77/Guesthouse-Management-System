<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page language="java" import="java.lang.*,java.math.*,db.*,java.sql.*, java.io.*, java.util.*"%>
<!DOCTYPE html>
<html lang="ro">
<head>
    <meta charset="UTF-8">
    <title>Editeaza Client</title>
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
            <% 
               String idString = request.getParameter("primarykey");
               if (idString != null) { 
            %>
            <a href="modifica_Client.jsp" class="btn btn-outline-secondary btn-sm rounded-pill px-3">
                <i class="fa-solid fa-arrow-left"></i> Anulează
            </a>
            <% } %>
        </div>
    </nav>

    <div class="container">
        
        <%
            // --- LOGICA DE PROTECTIE ---
            if (idString == null) {
        %>
            <div class="main-card warning-card">
                <div class="icon-warning">
                    <i class="fa-solid fa-triangle-exclamation"></i>
                </div>
                <h2 class="fw-bold text-dark mb-3">Atenție!</h2>
                <p class="text-muted mb-4 fs-5">
                    Nu ai selectat niciun client pentru modificare.<br>
                    Te rugăm să te întorci la listă și să apeși pe butonul <b>Editează</b> din dreptul clientului dorit.
                </p>
                <a href="modifica_Client.jsp" class="btn btn-primary rounded-pill px-5" style="background-color: #2c3e50; border: none;">
                    <i class="fa-solid fa-arrow-left me-2"></i> Înapoi la Listă
                </a>
            </div>

        <%
            } else {
                // LOGICA DE EXTRAGERE DATE
                jb.connect();
                int aux = Integer.parseInt(idString);
                ResultSet rs = jb.intoarceLinieDupaId("clienti", "idclient", aux);
                rs.first();
                String nume = rs.getString("nume");
                String prenume = rs.getString("prenume");
                String email = rs.getString("email");
                String telefon = rs.getString("telefon");
                rs.close();
                jb.disconnect();
        %>
        
        <div class="main-card">
            
            <div class="page-header">
                <h3 class="mb-2 fw-bold"><i class="fa-solid fa-user-pen me-2"></i>Editează Client</h3>
                <p class="mb-0 opacity-75">Modifică informațiile personale din formularul de mai jos</p>
            </div>

            <div class="form-section">
                <form action="m2_Client.jsp" method="post">
                    
                    <div class="mb-4">
                        <label class="form-label">ID Client (Sistem)</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fa-solid fa-hashtag"></i></span>
                            <input type="text" name="idclient" class="form-control" value="<%= aux%>" readonly style="background-color: #e9ecef; font-weight: bold;" />
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-4">
                            <label class="form-label">Nume</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="fa-solid fa-user"></i></span>
                                <input type="text" name="nume" class="form-control" value="<%= nume%>" required />
                            </div>
                        </div>

                        <div class="col-md-6 mb-4">
                            <label class="form-label">Prenume</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="fa-solid fa-user"></i></span>
                                <input type="text" name="prenume" class="form-control" value="<%= prenume%>" required />
                            </div>
                        </div>
                    </div>

                    <div class="mb-4">
                        <label class="form-label">Adresă Email</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fa-solid fa-envelope"></i></span>
                            <input type="text" name="email" class="form-control" value="<%= email%>" />
                        </div>
                    </div>

                    <div class="mb-5">
                        <label class="form-label">Număr Telefon</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fa-solid fa-phone"></i></span>
                            <input type="text" name="telefon" class="form-control" value="<%= telefon%>" />
                        </div>
                    </div>

                    <div class="text-center border-top pt-4">
                        <button type="submit" class="btn btn-save shadow">
                            <i class="fa-solid fa-floppy-disk me-2"></i> Salvează Modificările
                        </button>
                    </div>

                </form>
            </div>
        </div>

        <%
            } // Inchidere ELSE
        %>
    </div>

</body>
</html>