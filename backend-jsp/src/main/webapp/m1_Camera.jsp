<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page language="java" import="java.lang.*,java.math.*,db.*,java.sql.*, java.io.*, java.util.*"%>
<!DOCTYPE html>
<html lang="ro">
<head>
    <meta charset="UTF-8">
    <title>Editeaza Camera</title>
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
            <% 
               String idString = request.getParameter("primarykey");
               if (idString != null) { 
            %>
            <a href="modifica_Camera.jsp" class="btn btn-outline-secondary btn-sm rounded-pill px-3">
                <i class="fa-solid fa-arrow-left"></i> Anulează
            </a>
            <% } %>
        </div>
    </nav>

    <div class="container">
        
        <%
            // --- PROTECTIE ---
            // Verificam daca am primit un ID valid din pagina anterioara
            if (idString == null) {
        %>
            <div class="main-card warning-card">
                <div class="icon-warning">
                    <i class="fa-solid fa-triangle-exclamation"></i>
                </div>
                <h2 class="fw-bold text-dark mb-3">Atenție!</h2>
                <p class="text-muted mb-4 fs-5">
                    Nu ai selectat nicio cameră pentru modificare.<br>
                    Te rugăm să te întorci la listă și să apeși pe butonul <b>Editează</b> din dreptul camerei dorite.
                </p>
                <a href="modifica_Camera.jsp" class="btn btn-primary rounded-pill px-5" style="background-color: #2c3e50; border: none;">
                    <i class="fa-solid fa-arrow-left me-2"></i> Înapoi la Listă
                </a>
            </div>

        <%
            } else {
                // --- LOGICA DE PRELUARE DATE ---
                jb.connect();
                int aux = Integer.parseInt(idString);
                // Aducem datele curente ale camerei pentru a le pune in casute
                ResultSet rs = jb.intoarceLinieDupaId("camere", "idcamera", aux);
                rs.first();
                String numar = rs.getString("numar");
                String pret = rs.getString("pret");
                rs.close();
                jb.disconnect();
        %>
        
        <div class="main-card">
            
            <div class="page-header">
                <h3 class="mb-2 fw-bold"><i class="fa-solid fa-pen-to-square me-2"></i>Editează Cameră</h3>
                <p class="mb-0 opacity-75">Actualizează numărul sau prețul camerei</p>
            </div>

            <div class="form-section">
                <form action="m2_Camera.jsp" method="post">
                    
                    <div class="mb-4">
                        <label class="form-label">ID Cameră (Sistem)</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fa-solid fa-hashtag"></i></span>
                            <input type="text" name="idcamera" class="form-control" value="<%= aux%>" readonly style="background-color: #e9ecef; font-weight: bold;" />
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-4">
                            <label class="form-label">Număr Cameră</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="fa-solid fa-door-open"></i></span>
                                <input type="text" name="numar" class="form-control" value="<%= numar%>" required />
                            </div>
                        </div>

                        <div class="col-md-6 mb-4">
                            <label class="form-label">Preț (RON)</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="fa-solid fa-tag"></i></span>
                                <input type="text" name="pret" class="form-control" value="<%= pret%>" required />
                            </div>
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