from flask import Blueprint, render_template, request, redirect, url_for, session, flash, jsonify
from database import query_one, query_all, execute, get_db

panier_bp = Blueprint('panier', __name__)


def get_ou_creer_panier(client_id):
    panier = query_one("SELECT * FROM panier WHERE id_client = %s", (client_id,))
    if not panier:
        panier = execute(
            "INSERT INTO panier (id_client) VALUES (%s) RETURNING *",
            (client_id,)
        )
    return panier


def get_items_panier(panier_id):
    return query_all("""
        SELECT pi.*, p.nom, p.slug, p.prix, p.image_principale, p.stock,
               m.nom as marque_nom,
               (pi.quantite * p.prix) as sous_total
        FROM panier_items pi
        JOIN produits p ON pi.id_produit = p.id
        LEFT JOIN marques m ON p.id_marque = m.id
        WHERE pi.id_panier = %s
    """, (panier_id,))


def calculer_totaux(items):
    sous_total = sum(float(i['sous_total']) for i in items)
    livraison = 0.0 if sous_total >= 100 else 5.99
    total = sous_total + livraison
    return {'sous_total': sous_total, 'livraison': livraison, 'total': total}


@panier_bp.route('/panier')
def voir_panier():
    items = []
    totaux = {'sous_total': 0, 'livraison': 0, 'total': 0}

    if session.get('client_id'):
        panier = get_ou_creer_panier(session['client_id'])
        items = get_items_panier(panier['id'])
        totaux = calculer_totaux(items)

    return render_template('panier.html', items=items, totaux=totaux)


@panier_bp.route('/panier/ajouter', methods=['POST'])
def ajouter():
    if not session.get('client_id'):
        return jsonify({'success': False, 'message': 'Connexion requise', 'redirect': url_for('clients.connexion')}), 401

    produit_id = request.json.get('produit_id')
    quantite = int(request.json.get('quantite', 1))

    if not produit_id:
        return jsonify({'success': False, 'message': 'Produit invalide'}), 400

    produit = query_one("SELECT * FROM produits WHERE id = %s AND est_actif = TRUE", (produit_id,))
    if not produit:
        return jsonify({'success': False, 'message': 'Produit introuvable'}), 404

    panier = get_ou_creer_panier(session['client_id'])

    item_existant = query_one(
        "SELECT * FROM panier_items WHERE id_panier = %s AND id_produit = %s",
        (panier['id'], produit_id)
    )

    if item_existant:
        new_qty = item_existant['quantite'] + quantite
        if new_qty > produit['stock']:
            return jsonify({'success': False, 'message': 'Stock insuffisant'}), 400
        execute(
            "UPDATE panier_items SET quantite = %s WHERE id = %s",
            (new_qty, item_existant['id'])
        )
    else:
        if quantite > produit['stock']:
            return jsonify({'success': False, 'message': 'Stock insuffisant'}), 400
        execute(
            "INSERT INTO panier_items (id_panier, id_produit, quantite) VALUES (%s, %s, %s)",
            (panier['id'], produit_id, quantite)
        )

    # Compte total articles
    nb_articles = query_one(
        "SELECT COALESCE(SUM(quantite), 0) as total FROM panier_items WHERE id_panier = %s",
        (panier['id'],)
    )

    return jsonify({
        'success': True,
        'message': f'"{produit["nom"]}" ajouté au panier',
        'nb_articles': int(nb_articles['total'])
    })


@panier_bp.route('/panier/modifier', methods=['POST'])
def modifier():
    if not session.get('client_id'):
        return jsonify({'success': False}), 401

    item_id = request.json.get('item_id')
    action = request.json.get('action')  # 'increment', 'decrement', 'supprimer'

    item = query_one("""
        SELECT pi.*, p.stock, p.prix
        FROM panier_items pi
        JOIN produits p ON pi.id_produit = p.id
        JOIN panier pan ON pi.id_panier = pan.id
        WHERE pi.id = %s AND pan.id_client = %s
    """, (item_id, session['client_id']))

    if not item:
        return jsonify({'success': False, 'message': 'Item introuvable'}), 404

    if action == 'supprimer':
        execute("DELETE FROM panier_items WHERE id = %s", (item_id,))
    elif action == 'increment':
        if item['quantite'] < item['stock']:
            execute("UPDATE panier_items SET quantite = quantite + 1 WHERE id = %s", (item_id,))
    elif action == 'decrement':
        if item['quantite'] <= 1:
            execute("DELETE FROM panier_items WHERE id = %s", (item_id,))
        else:
            execute("UPDATE panier_items SET quantite = quantite - 1 WHERE id = %s", (item_id,))

    # Recalcul totaux
    panier = get_ou_creer_panier(session['client_id'])
    items = get_items_panier(panier['id'])
    totaux = calculer_totaux(items)

    return jsonify({
        'success': True,
        'totaux': {k: round(v, 2) for k, v in totaux.items()},
        'nb_articles': sum(i['quantite'] for i in items)
    })


@panier_bp.route('/panier/appliquer-promo', methods=['POST'])
def appliquer_promo():
    if not session.get('client_id'):
        return jsonify({'success': False}), 401

    code = request.json.get('code', '').strip().upper()
    sous_total = float(request.json.get('sous_total', 0))

    from datetime import date
    promo = query_one("""
        SELECT * FROM codes_promo
        WHERE code = %s AND est_actif = TRUE
        AND (date_debut IS NULL OR date_debut <= %s)
        AND (date_fin IS NULL OR date_fin >= %s)
        AND (usage_maximum IS NULL OR usage_actuel < usage_maximum)
    """, (code, date.today(), date.today()))

    if not promo:
        return jsonify({'success': False, 'message': 'Code promo invalide ou expiré'})

    if sous_total < float(promo['montant_minimum']):
        return jsonify({
            'success': False,
            'message': f'Montant minimum requis : {promo["montant_minimum"]}€'
        })

    if promo['type_reduction'] == 'pourcentage':
        reduction = sous_total * float(promo['valeur']) / 100
    else:
        reduction = float(promo['valeur'])

    return jsonify({
        'success': True,
        'message': f'Code appliqué : -{promo["valeur"]}{"%" if promo["type_reduction"] == "pourcentage" else "€"}',
        'reduction': round(reduction, 2),
        'code': code
    })
