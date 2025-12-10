package db;
import java.sql.*;

public class JavaBean {
    String error;
    Connection con;

    public JavaBean() {
    }

    public void connect() throws ClassNotFoundException, SQLException, Exception {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/pensiune?useSSL=false&allowPublicKeyRetrieval=true", "root", "DB_PASSWORD_HERE");
        } catch (ClassNotFoundException cnfe) {
            error = "ClassNotFoundException: Nu s-a gasit driverul bazei de date.";
            throw new ClassNotFoundException(error);
        } catch (SQLException cnfe) {
            error = "SQLException: Nu se poate conecta la baza de date.";
            throw new SQLException(error);
        } catch (Exception e) {
            error = "Exception: A aparut o exceptie neprevazuta in timp ce se stabilea legatura la baza de date.";
            throw new Exception(error);
        }
    }

    public void disconnect() throws SQLException {
        try {
            if (con != null) {
                con.close();
            }
        } catch (SQLException sqle) {
            error = "SQLException: Nu se poate inchide conexiunea la baza de date.";
            throw new SQLException(error);
        }
    }

    // 1. ADAUGARE CLIENT
    public void adaugaClient(String nume, String prenume, String email, String telefon) throws SQLException, Exception {
        if (con != null) {
            try {
                String query = "INSERT INTO clienti (nume, prenume, email, telefon) VALUES (?, ?, ?, ?)";
                PreparedStatement pstmt = con.prepareStatement(query);
                pstmt.setString(1, nume);
                pstmt.setString(2, prenume);
                pstmt.setString(3, email);
                pstmt.setString(4, telefon);
                pstmt.executeUpdate();
                pstmt.close();
            } catch (SQLException sqle) {
                error = "ExceptieSQL: Reactualizare nereusita; este posibil sa existe duplicate.";
                throw new SQLException(error);
            }
        } else {
            error = "Exceptie: Conexiunea cu baza de date a fost pierduta.";
            throw new Exception(error);
        }
    }

    // 2. ADAUGARE CAMERA
    public void adaugaCamera(String numar, String pret) throws SQLException, Exception {
        if (con != null) {
            try {
                String query = "INSERT INTO camere (numar, pret) VALUES (?, ?)";
                PreparedStatement pstmt = con.prepareStatement(query);
                pstmt.setString(1, numar);
                pstmt.setString(2, pret);
                pstmt.executeUpdate();
                pstmt.close();
            } catch (SQLException sqle) {
                error = "ExceptieSQL: Reactualizare nereusita; este posibil sa existe duplicate.";
                throw new SQLException(error);
            }
        } else {
            error = "Exceptie: Conexiunea cu baza de date a fost pierduta.";
            throw new Exception(error);
        }
    }

    // 3. ADAUGARE REZERVARE
    public void adaugaRezervare(int idclient, int idcamera, String data_rezervare) throws SQLException, Exception {
        if (con != null) {
            try {
                String query = "INSERT INTO rezervari (idclient, idcamera, data_rezervare) VALUES (?, ?, ?)";
                PreparedStatement pstmt = con.prepareStatement(query);
                pstmt.setInt(1, idclient);
                pstmt.setInt(2, idcamera);
                pstmt.setString(3, data_rezervare);
                pstmt.executeUpdate();
                pstmt.close();
            } catch (SQLException sqle) {
                error = "ExceptieSQL: Reactualizare nereusita; este posibil sa existe duplicate.";
                throw new SQLException(error);
            }
        } else {
            error = "Exceptie: Conexiunea cu baza de date a fost pierduta.";
            throw new Exception(error);
        }
    }

    // 4. VIZUALIZARE TABELA)
    public ResultSet vedeTabela(String tabel) throws SQLException, Exception {
        ResultSet rs = null;
        try {
            String queryString = "SELECT * FROM " + tabel + ";";
            Statement stmt = con.createStatement();
            rs = stmt.executeQuery(queryString);
        } catch (SQLException sqle) {
            error = "SQLException: Interogarea nu a fost posibila.";
            throw new SQLException(error);
        } catch (Exception e) {
            error = "A aparut o exceptie in timp ce se extrageau datele.";
            throw new Exception(error);
        }
        return rs;
    }

    // 5. VIZUALIZARE REZERVARE
    public ResultSet vedeRezervare() throws SQLException, Exception {
        ResultSet rs = null;
        try {
            String queryString = "select rezervari.idrezervare, rezervari.idclient, rezervari.idcamera, rezervari.data_rezervare, " +
                                 "clienti.nume, clienti.prenume, " +
                                 "camere.numar, camere.pret " +
                                 "from rezervari, clienti, camere " +
                                 "where rezervari.idclient = clienti.idclient and rezervari.idcamera = camere.idcamera;";
            Statement stmt = con.createStatement();
            rs = stmt.executeQuery(queryString);
        } catch (SQLException sqle) {
            error = "SQLException: Interogarea nu a fost posibila.";
            throw new SQLException(error);
        } catch (Exception e) {
            error = "A aparut o exceptie in timp ce se extrageau datele.";
            throw new Exception(error);
        }
        return rs;
    }

    // 6. STERGERE DATE
    public void stergeDateTabela(String[] primaryKeys, String tabela, String dupaID) throws SQLException, Exception {
        if (con != null) {
            try {
                long aux;
                PreparedStatement delete = con.prepareStatement("DELETE FROM " + tabela + " WHERE " + dupaID + "=?;");
                for (int i = 0; i < primaryKeys.length; i++) {
                    aux = java.lang.Long.parseLong(primaryKeys[i]);
                    delete.setLong(1, aux);
                    delete.execute();
                }
                delete.close();
            } catch (SQLException sqle) {
                error = "ExceptieSQL: Stergere nereusita; este posibil sa existe duplicate.";
                throw new SQLException(error);
            } catch (Exception e) {
                error = "A aparut o exceptie in timp ce erau sterse inregistrarile.";
                throw new Exception(error);
            }
        } else {
            error = "Exceptie: Conexiunea cu baza de date a fost pierduta.";
            throw new Exception(error);
        }
    }

    // 7. INTOARCE LINIE DUPA ID
    public ResultSet intoarceLinieDupaId(String tabela, String denumireId, int ID) throws SQLException, Exception {
        ResultSet rs = null;
        try {
            String queryString = "SELECT * FROM " + tabela + " WHERE " + denumireId + "=" + ID + ";";
            Statement stmt = con.createStatement(ResultSet.TYPE_SCROLL_INSENSITIVE, ResultSet.CONCUR_READ_ONLY);
            rs = stmt.executeQuery(queryString);
        } catch (SQLException sqle) {
            error = "SQLException: Interogarea nu a fost posibila.";
            throw new SQLException(error);
        } catch (Exception e) {
            error = "A aparut o exceptie in timp ce se extrageau datele.";
            throw new Exception(error);
        }
        return rs;
    }

    // 8. MODIFICA TABELA
    public void modificaTabela(String tabela, String IDTabela, int ID, String[] campuri, String[] valori) throws SQLException, Exception {
        String update = "UPDATE " + tabela + " SET ";
        String temp = "";
        if (con != null) {
            try {
                for (int i = 0; i < campuri.length; i++) {
                    if (i != (campuri.length - 1)) {
                        temp = temp + campuri[i] + "='" + valori[i] + "', ";
                    } else {
                        temp = temp + campuri[i] + "='" + valori[i] + "' WHERE " + IDTabela + " = '" + ID + "';";
                    }
                }
                update = update + temp;
                Statement stmt = con.createStatement();
                stmt.executeUpdate(update);
                stmt.close();
            } catch (SQLException sqle) {
                error = "ExceptieSQL: Reactualizare nereusita; este posibil sa existe duplicate.";
                throw new SQLException(error);
            }
        } else {
            error = "Exceptie: Conexiunea cu baza de date a fost pierduta.";
            throw new Exception(error);
        }
    }
}