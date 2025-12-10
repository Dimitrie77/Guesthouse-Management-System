<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page language="java" import="java.lang.*,java.math.*,db.*,java.sql.*, java.io.*, java.util.*"%>
<!DOCTYPE html>
<html lang="ro">
<head>
    <meta charset="UTF-8">
    <title>Editeaza Rezervare</title>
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
            <a href="modifica_Rezervare.jsp" class="btn btn-outline-secondary btn-sm rounded-pill px-3">
                <i class="fa-solid fa-arrow-left"></i> Anulează
            </a>
            <% } %>
        </div>
    </nav>

    <div class="container">
        
        <%
            // --- PROTECTIE NULL ---
            if (idString == null) {
        %>
            <div class="main-card warning-card">
                <div class="icon-warning">
                    <i class="fa-solid fa-triangle-exclamation"></i>
                </div>
                <h2 class="fw-bold text-dark mb-3">Atenție!</h2>
                <p class="text-muted mb-4 fs-5">
                    Nu ai selectat nicio rezervare pentru modificare.<br>
                    Te rugăm să te întorci la listă și să bifezi căsuța din dreptul rezervării dorite.
                </p>
                <a href="modifica_Rezervare.jsp" class="btn btn-primary rounded-pill px-5" style="background-color: #2c3e50; border: none;">
                    <i class="fa-solid fa-arrow-left me-2"></i> Înapoi la Listă
                </a>
            </div>

        <%
            } else {
                // LOGICA DE BAZA DE DATE
                jb.connect();
                
                // 1. Luam datele rezervarii curente
                int idRezervare = Integer.parseInt(idString);
                ResultSet rsCurrent = jb.intoarceLinieDupaId("rezervari", "idrezervare", idRezervare);
                rsCurrent.first();
                int currentIdClient = rsCurrent.getInt("idclient");
                int currentIdCamera = rsCurrent.getInt("idcamera");
                String currentDate = rsCurrent.getString("data_rezervare");
                rsCurrent.close();

                // 2. Luam listele pentru dropdown-uri
                ResultSet rsClienti = jb.vedeTabela("clienti");
                ResultSet rsCamere = jb.vedeTabela("camere");
        %>
        
        <div class="main-card">
            
            <div class="page-header">
                <h3 class="mb-2 fw-bold"><i class="fa-solid fa-calendar-days me-2"></i>Editează Rezervare</h3>
                <p class="mb-0 opacity-75">Modifică perioada, clientul sau camera alocată</p>
            </div>

            <div class="form-section">
                <form action="m2_Rezervare.jsp" method="post">
                    
                    <div class="mb-4">
                        <label class="form-label">ID Rezervare</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fa-solid fa-hashtag"></i></span>
                            <input type="text" name="idrezervare" class="form-control form-control-with-icon" value="<%= idRezervare%>" readonly style="background-color: #e9ecef; font-weight: bold;" />
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-4">
                            <label class="form-label">Client</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="fa-solid fa-user-tag"></i></span>
                                <select name="idclient" class="form-select">
                                <% while(rsClienti.next()){ 
                                    int idC = rsClienti.getInt("idclient");
                                    String selected = (idC == currentIdClient) ? "selected" : "";
                                %>
                                    <option value="<%= idC %>" <%= selected %>>
                                        <%= rsClienti.getString("nume") %> <%= rsClienti.getString("prenume") %>
                                    </option>
                                <% } %>
                                </select>
                            </div>
                        </div>

                        <div class="col-md-6 mb-4">
                            <label class="form-label">Camera</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="fa-solid fa-bed"></i></span>
                                <select name="idcamera" class="form-select">
                                <% while(rsCamere.next()){ 
                                    int idCam = rsCamere.getInt("idcamera");
                                    String selected = (idCam == currentIdCamera) ? "selected" : "";
                                %>
                                    <option value="<%= idCam %>" <%= selected %>>
                                        Camera <%= rsCamere.getString("numar") %> (Pret: <%= rsCamere.getString("pret") %>)
                                    </option>
                                <% } %>
                                </select>
                            </div>
                        </div>
                    </div>

                    <div class="mb-5">
                        <label class="form-label">Data Rezervării (YYYY-MM-DD)</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fa-solid fa-calendar-check"></i></span>
                            <input type="text" name="data_rezervare" class="form-control form-control-with-icon" value="<%= currentDate%>" required />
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
                // Inchidere resurse si conexiune
                rsClienti.close();
                rsCamere.close();
                jb.disconnect();
            } // Inchidere ELSE
        %>
    </div>

</body>
</html>