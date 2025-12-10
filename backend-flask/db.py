import mysql.connector

class PensiuneBean:
    def __init__(self):
        self.host = "localhost"
        self.user = "root"
        self.password = "DB_PASSWORD_HERE"
        self.database = "pensiune"

    def get_connection(self):
        """Creeaza conexiunea la baza de date."""
        try:
            return mysql.connector.connect(
                host=self.host,
                user=self.user,
                password=self.password,
                database=self.database
            )
        except mysql.connector.Error as e:
            print(f"Eroare conectare DB: {e}")
            return None

    # ==========================
    # ZONA CLIENTI
    # ==========================
    def get_all_clienti(self):
        conn = self.get_connection()
        if not conn: return []
        cursor = conn.cursor(dictionary=True)
        cursor.execute("SELECT * FROM clienti")
        result = cursor.fetchall()
        conn.close()
        return result

    def get_client_by_id(self, id):
        conn = self.get_connection()
        if not conn: return None
        cursor = conn.cursor(dictionary=True)
        cursor.execute("SELECT * FROM clienti WHERE idclient=%s", (id,))
        result = cursor.fetchone()
        conn.close()
        return result

    def save_client(self, id_client, nume, prenume, email, telefon):
        conn = self.get_connection()
        if not conn: return
        cursor = conn.cursor()
        if id_client: # UPDATE
            sql = "UPDATE clienti SET nume=%s, prenume=%s, email=%s, telefon=%s WHERE idclient=%s"
            cursor.execute(sql, (nume, prenume, email, telefon, id_client))
        else: # INSERT
            sql = "INSERT INTO clienti (nume, prenume, email, telefon) VALUES (%s, %s, %s, %s)"
            cursor.execute(sql, (nume, prenume, email, telefon))
        conn.commit()
        conn.close()

    def delete_client(self, id_client):
        conn = self.get_connection()
        if not conn: return
        cursor = conn.cursor()
        cursor.execute("DELETE FROM clienti WHERE idclient=%s", (id_client,))
        conn.commit()
        conn.close()

    def delete_many_clienti(self, id_list):
        if not id_list: return
        conn = self.get_connection()
        if not conn: return
        cursor = conn.cursor()
        # Generam un string de tipul "%s, %s, %s"
        format_strings = ','.join(['%s'] * len(id_list))
        sql = f"DELETE FROM clienti WHERE idclient IN ({format_strings})"
        cursor.execute(sql, tuple(id_list))
        conn.commit()
        conn.close()

    # ==========================
    # ZONA CAMERE
    # ==========================
    def get_all_camere(self):
        conn = self.get_connection()
        if not conn: return []
        cursor = conn.cursor(dictionary=True)
        cursor.execute("SELECT * FROM camere")
        result = cursor.fetchall()
        conn.close()
        return result

    def get_camera_by_id(self, id):
        conn = self.get_connection()
        if not conn: return None
        cursor = conn.cursor(dictionary=True)
        cursor.execute("SELECT * FROM camere WHERE idcamera=%s", (id,))
        result = cursor.fetchone()
        conn.close()
        return result

    def save_camera(self, id_camera, numar, pret):
        conn = self.get_connection()
        if not conn: return
        cursor = conn.cursor()
        if id_camera: # UPDATE
            sql = "UPDATE camere SET numar=%s, pret=%s WHERE idcamera=%s"
            cursor.execute(sql, (numar, pret, id_camera))
        else: # INSERT
            sql = "INSERT INTO camere (numar, pret) VALUES (%s, %s)"
            cursor.execute(sql, (numar, pret))
        conn.commit()
        conn.close()

    def delete_camera(self, id_camera):
        conn = self.get_connection()
        if not conn: return
        cursor = conn.cursor()
        cursor.execute("DELETE FROM camere WHERE idcamera=%s", (id_camera,))
        conn.commit()
        conn.close()

    def delete_many_camere(self, id_list):
        if not id_list: return
        conn = self.get_connection()
        if not conn: return
        cursor = conn.cursor()
        format_strings = ','.join(['%s'] * len(id_list))
        sql = f"DELETE FROM camere WHERE idcamera IN ({format_strings})"
        cursor.execute(sql, tuple(id_list))
        conn.commit()
        conn.close()

    # ==========================
    # ZONA REZERVARI
    # ==========================
    def get_all_rezervari(self):
        conn = self.get_connection()
        if not conn: return []
        cursor = conn.cursor(dictionary=True)
        # JOIN pentru a aduce Numele Clientului si Numarul Camerei
        sql = """
            SELECT r.idrezervare, r.data_rezervare, 
                   c.nume, c.prenume, 
                   cam.numar as camera_nr, cam.pret
            FROM rezervari r
            JOIN clienti c ON r.idclient = c.idclient
            JOIN camere cam ON r.idcamera = cam.idcamera
            ORDER BY r.data_rezervare DESC
        """
        cursor.execute(sql)
        result = cursor.fetchall()
        conn.close()
        return result
    
    def get_rezervare_by_id(self, id):
        conn = self.get_connection()
        if not conn: return None
        cursor = conn.cursor(dictionary=True)
        cursor.execute("SELECT * FROM rezervari WHERE idrezervare=%s", (id,))
        result = cursor.fetchone()
        conn.close()
        return result

    def save_rezervare(self, id_rez, id_client, id_camera, data_rez):
        conn = self.get_connection()
        if not conn: return
        cursor = conn.cursor()
        if id_rez: # UPDATE
             sql = "UPDATE rezervari SET idclient=%s, idcamera=%s, data_rezervare=%s WHERE idrezervare=%s"
             cursor.execute(sql, (id_client, id_camera, data_rez, id_rez))
        else: # INSERT
            sql = "INSERT INTO rezervari (idclient, idcamera, data_rezervare) VALUES (%s, %s, %s)"
            cursor.execute(sql, (id_client, id_camera, data_rez))
        conn.commit()
        conn.close()

    def delete_rezervare(self, id_rez):
        conn = self.get_connection()
        if not conn: return
        cursor = conn.cursor()
        cursor.execute("DELETE FROM rezervari WHERE idrezervare=%s", (id_rez,))
        conn.commit()
        conn.close()

    def delete_many_rezervari(self, id_list):
        if not id_list: return
        conn = self.get_connection()
        if not conn: return
        cursor = conn.cursor()
        format_strings = ','.join(['%s'] * len(id_list))
        sql = f"DELETE FROM rezervari WHERE idrezervare IN ({format_strings})"
        cursor.execute(sql, tuple(id_list))
        conn.commit()
        conn.close()