from flask import Flask, render_template, request, redirect, url_for
from db import PensiuneBean

app = Flask(__name__)
db = PensiuneBean()

# ==========================
# PAGINA PRINCIPALA
# ==========================
@app.route('/')
def index():
    return render_template('index.html')

# ==========================
# RUTE CLIENTI
# ==========================
@app.route('/clienti')
def lista_clienti():
    return render_template('clienti.html', clienti=db.get_all_clienti())

@app.route('/client/adauga', methods=['GET', 'POST'])
def adauga_client():
    client = {} 
    if request.method == 'POST':
        db.save_client(None, request.form['nume'], request.form['prenume'], request.form['email'], request.form['telefon'])
        return redirect(url_for('lista_clienti'))
    return render_template('form_client.html', client=client, titlu="Adaugă Client")

@app.route('/client/editeaza/<int:id>', methods=['GET', 'POST'])
def editeaza_client(id):
    client = db.get_client_by_id(id)
    if request.method == 'POST':
        db.save_client(id, request.form['nume'], request.form['prenume'], request.form['email'], request.form['telefon'])
        return redirect(url_for('lista_clienti'))
    return render_template('form_client.html', client=client, titlu="Editează Client")

@app.route('/client/sterge/<int:id>')
def sterge_client(id):
    db.delete_client(id)
    return redirect(url_for('lista_clienti'))

# RUTA PENTRU STERGERE MULTIPLA CLIENTI (Rezolva eroarea 404)
@app.route('/clienti/sterge_multi', methods=['POST'])
def sterge_multi_clienti():
    ids = request.form.getlist('selected_ids') 
    db.delete_many_clienti(ids)
    return redirect(url_for('lista_clienti'))

# ==========================
# RUTE CAMERE
# ==========================
@app.route('/camere')
def lista_camere():
    return render_template('camere.html', camere=db.get_all_camere())

@app.route('/camera/adauga', methods=['GET', 'POST'])
def adauga_camera():
    camera = {}
    if request.method == 'POST':
        db.save_camera(None, request.form['numar'], request.form['pret'])
        return redirect(url_for('lista_camere'))
    return render_template('form_camera.html', camera=camera, titlu="Adaugă Cameră")

@app.route('/camera/editeaza/<int:id>', methods=['GET', 'POST'])
def editeaza_camera(id):
    camera = db.get_camera_by_id(id)
    if request.method == 'POST':
        db.save_camera(id, request.form['numar'], request.form['pret'])
        return redirect(url_for('lista_camere'))
    return render_template('form_camera.html', camera=camera, titlu="Editează Cameră")

@app.route('/camera/sterge/<int:id>')
def sterge_camera(id):
    db.delete_camera(id)
    return redirect(url_for('lista_camere'))

# RUTA PENTRU STERGERE MULTIPLA CAMERE
@app.route('/camere/sterge_multi', methods=['POST'])
def sterge_multi_camere():
    ids = request.form.getlist('selected_ids')
    db.delete_many_camere(ids)
    return redirect(url_for('lista_camere'))

# ==========================
# RUTE REZERVARI
# ==========================
@app.route('/rezervari')
def lista_rezervari():
    return render_template('rezervari.html', rezervari=db.get_all_rezervari())

@app.route('/rezervare/adauga', methods=['GET', 'POST'])
def adauga_rezervare():
    rezervare = {}
    clienti = db.get_all_clienti()
    camere = db.get_all_camere()
    
    if request.method == 'POST':
        db.save_rezervare(None, request.form['idclient'], request.form['idcamera'], request.form['data_rezervare'])
        return redirect(url_for('lista_rezervari'))
    
    return render_template('form_rezervare.html', rezervare=rezervare, clienti=clienti, camere=camere, titlu="Rezervare Nouă")

@app.route('/rezervare/editeaza/<int:id>', methods=['GET', 'POST'])
def editeaza_rezervare(id):
    rezervare = db.get_rezervare_by_id(id)
    clienti = db.get_all_clienti()
    camere = db.get_all_camere()
    
    if request.method == 'POST':
        db.save_rezervare(id, request.form['idclient'], request.form['idcamera'], request.form['data_rezervare'])
        return redirect(url_for('lista_rezervari'))
        
    return render_template('form_rezervare.html', rezervare=rezervare, clienti=clienti, camere=camere, titlu="Modifică Rezervare")

@app.route('/rezervare/sterge/<int:id>')
def sterge_rezervare(id):
    db.delete_rezervare(id)
    return redirect(url_for('lista_rezervari'))

# RUTA PENTRU STERGERE MULTIPLA REZERVARI
@app.route('/rezervari/sterge_multi', methods=['POST'])
def sterge_multi_rezervari():
    ids = request.form.getlist('selected_ids')
    db.delete_many_rezervari(ids)
    return redirect(url_for('lista_rezervari'))

# ==========================
# PORNIRE APLICATIE
# ==========================
if __name__ == '__main__':
    app.run(debug=True)