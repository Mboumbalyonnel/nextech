import os
from flask import Flask, render_template, session
from database import query_all, query_one

app = Flask(__name__)
app.secret_key = os.environ.get('SECRET_KEY', 'nextech-secret-key-dev-2024')

# Blueprints
from routes.produits import produits_bp
from routes.clients import clients_bp
from routes.panier import panier_bp
from routes.commandes import commandes_bp

app.register_blueprint(produits_bp)
app.register_blueprint(clients_bp)
app.register_blueprint(panier_bp)
app.register_blueprint(commandes_bp)


@app.context_processor
def inject_globals():
    """Variables disponibles dans tous les templates"""
    nb_panier = 0
    if session.get('client_id'):
        panier = query_one("SELECT id FROM panier WHERE id_client = %s", (session['client_id'],))
        if panier:
            result = query_one(
                "SELECT COALESCE(SUM(quantite), 0) as total FROM panier_items WHERE id_panier = %s",
                (panier['id'],)
            )
            nb_panier = int(result['total']) if result else 0

    categories = query_all("SELECT * FROM categories ORDER BY nom")
    return dict(
        nb_panier=nb_panier,
        categories_nav=categories,
        client_connecte=session.get('client_id'),
        client_nom=session.get('client_nom', '')
    )


@app.route('/')
def index():
    produits_featured = query_all("""
        SELECT p.*, m.nom as marque_nom,
               COALESCE(AVG(a.note), 0) as note_moyenne
        FROM produits p
        LEFT JOIN marques m ON p.id_marque = m.id
        LEFT JOIN avis a ON a.id_produit = p.id
        WHERE p.est_featured = TRUE AND p.est_actif = TRUE
        GROUP BY p.id, m.nom
        LIMIT 8
    """)

    categories = query_all("SELECT * FROM categories ORDER BY nom")

    nouveautes = query_all("""
        SELECT p.*, m.nom as marque_nom
        FROM produits p
        LEFT JOIN marques m ON p.id_marque = m.id
        WHERE p.est_actif = TRUE
        ORDER BY p.created_at DESC
        LIMIT 4
    """)

    return render_template('index.html',
        produits_featured=produits_featured,
        categories=categories,
        nouveautes=nouveautes
    )


@app.errorhandler(404)
def not_found(e):
    return render_template('404.html'), 404


@app.errorhandler(500)
def server_error(e):
    return render_template('500.html'), 500


if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0', port=5000)
