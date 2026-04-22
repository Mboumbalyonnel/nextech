from flask import Blueprint, render_template, request, redirect, url_for, session, flash, jsonify
from database import query_one, query_all, execute
import bcrypt

clients_bp = Blueprint('clients', __name__)


def client_connecte():
    return session.get('client_id')


def get_client(client_id):
    return query_one("SELECT * FROM clients WHERE id = %s AND est_actif = TRUE", (client_id,))


@clients_bp.route('/compte', methods=['GET'])
def compte():
    if not client_connecte():
        return redirect(url_for('clients.connexion'))
    client = get_client(session['client_id'])
    commandes = query_all("""
        SELECT c.*, 
               COUNT(lc.id) as nb_articles,
               array_agg(p.nom) as noms_produits
        FROM commandes c
        LEFT JOIN lignes_commande lc ON lc.id_commande = c.id
        LEFT JOIN produits p ON lc.id_produit = p.id
        WHERE c.id_client = %s
        GROUP BY c.id
        ORDER BY c.created_at DESC
    """, (session['client_id'],))
    adresses = query_all("SELECT * FROM adresses WHERE id_client = %s", (session['client_id'],))
    return render_template('compte.html', client=client, commandes=commandes, adresses=adresses)


@clients_bp.route('/connexion', methods=['GET', 'POST'])
def connexion():
    if client_connecte():
        return redirect(url_for('clients.compte'))

    if request.method == 'POST':
        email = request.form.get('email', '').strip()
        mdp = request.form.get('mot_de_passe', '')

        client = query_one(
            "SELECT * FROM clients WHERE email = %s AND est_actif = TRUE",
            (email,)
        )

        if client and bcrypt.checkpw(mdp.encode('utf-8'), client['mot_de_passe_hash'].encode('utf-8')):
            session['client_id'] = client['id']
            session['client_nom'] = f"{client['prenom']} {client['nom']}"
            flash('Connexion réussie. Bienvenue !', 'success')
            next_url = request.args.get('next', url_for('clients.compte'))
            return redirect(next_url)
        else:
            flash('Email ou mot de passe incorrect.', 'error')

    return render_template('compte.html', mode='connexion')


@clients_bp.route('/inscription', methods=['GET', 'POST'])
def inscription():
    if client_connecte():
        return redirect(url_for('clients.compte'))

    if request.method == 'POST':
        nom = request.form.get('nom', '').strip()
        prenom = request.form.get('prenom', '').strip()
        email = request.form.get('email', '').strip()
        mdp = request.form.get('mot_de_passe', '')
        telephone = request.form.get('telephone', '').strip()

        if not all([nom, prenom, email, mdp]):
            flash('Tous les champs obligatoires doivent être remplis.', 'error')
            return render_template('compte.html', mode='inscription')

        existant = query_one("SELECT id FROM clients WHERE email = %s", (email,))
        if existant:
            flash('Cette adresse email est déjà utilisée.', 'error')
            return render_template('compte.html', mode='inscription')

        hash_mdp = bcrypt.hashpw(mdp.encode('utf-8'), bcrypt.gensalt()).decode('utf-8')
        nouveau = execute("""
            INSERT INTO clients (nom, prenom, email, mot_de_passe_hash, telephone)
            VALUES (%s, %s, %s, %s, %s)
            RETURNING id, prenom, nom
        """, (nom, prenom, email, hash_mdp, telephone or None))

        session['client_id'] = nouveau['id']
        session['client_nom'] = f"{nouveau['prenom']} {nouveau['nom']}"
        flash('Compte créé avec succès. Bienvenue sur NexTech !', 'success')
        return redirect(url_for('clients.compte'))

    return render_template('compte.html', mode='inscription')


@clients_bp.route('/deconnexion')
def deconnexion():
    session.clear()
    flash('Vous avez été déconnecté.', 'info')
    return redirect(url_for('index'))


@clients_bp.route('/compte/commande/<int:commande_id>')
def detail_commande(commande_id):
    if not client_connecte():
        return redirect(url_for('clients.connexion'))

    commande = query_one("""
        SELECT c.*, a.rue, a.ville, a.code_postal, a.pays
        FROM commandes c
        LEFT JOIN adresses a ON c.id_adresse_livraison = a.id
        WHERE c.id = %s AND c.id_client = %s
    """, (commande_id, session['client_id']))

    if not commande:
        abort(404)

    lignes = query_all("""
        SELECT lc.*, p.nom, p.slug, p.image_principale
        FROM lignes_commande lc
        JOIN produits p ON lc.id_produit = p.id
        WHERE lc.id_commande = %s
    """, (commande_id,))

    return jsonify({
        'commande': dict(commande),
        'lignes': [dict(l) for l in lignes]
    })
