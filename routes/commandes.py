from flask import Blueprint, render_template, request, redirect, url_for, session, flash, jsonify
from database import query_one, query_all, execute, get_db

commandes_bp = Blueprint('commandes', __name__)


@commandes_bp.route('/checkout', methods=['GET', 'POST'])
def checkout():
    if not session.get('client_id'):
        return redirect(url_for('clients.connexion', next=url_for('commandes.checkout')))

    from routes.panier import get_ou_creer_panier, get_items_panier, calculer_totaux
    panier = get_ou_creer_panier(session['client_id'])
    items = get_items_panier(panier['id'])

    if not items:
        flash('Votre panier est vide.', 'error')
        return redirect(url_for('panier.voir_panier'))

    totaux = calculer_totaux(items)
    adresses = query_all(
        "SELECT * FROM adresses WHERE id_client = %s",
        (session['client_id'],)
    )

    if request.method == 'POST':
        # Récupérer ou créer adresse
        adresse_id = request.form.get('adresse_id')

        if not adresse_id:
            # Nouvelle adresse
            rue = request.form.get('rue', '').strip()
            ville = request.form.get('ville', '').strip()
            code_postal = request.form.get('code_postal', '').strip()
            pays = request.form.get('pays', 'France').strip()

            if not all([rue, ville, code_postal]):
                flash('Veuillez remplir tous les champs d\'adresse.', 'error')
                return render_template('checkout.html', items=items, totaux=totaux, adresses=adresses)

            adresse = execute("""
                INSERT INTO adresses (id_client, type_adresse, rue, ville, code_postal, pays, est_defaut)
                VALUES (%s, 'livraison', %s, %s, %s, %s, FALSE)
                RETURNING id
            """, (session['client_id'], rue, ville, code_postal, pays))
            adresse_id = adresse['id']

        mode_paiement = request.form.get('mode_paiement', 'carte_bancaire')
        note_client = request.form.get('note_client', '').strip() or None
        reduction = float(request.form.get('reduction', 0))
        code_promo = request.form.get('code_promo', '').strip() or None

        montant_total = totaux['total'] - reduction

        with get_db() as conn:
            with conn.cursor() as cur:
                # Créer la commande
                cur.execute("""
                    INSERT INTO commandes
                        (id_client, id_adresse_livraison, statut,
                         montant_sous_total, montant_livraison, montant_total,
                         mode_paiement, note_client)
                    VALUES (%s, %s, 'confirmee', %s, %s, %s, %s, %s)
                    RETURNING id
                """, (
                    session['client_id'], adresse_id,
                    totaux['sous_total'], totaux['livraison'],
                    round(montant_total, 2),
                    mode_paiement, note_client
                ))
                commande_id = cur.fetchone()['id']

                # Ajouter les lignes
                for item in items:
                    cur.execute("""
                        INSERT INTO lignes_commande
                            (id_commande, id_produit, quantite, prix_unitaire, sous_total)
                        VALUES (%s, %s, %s, %s, %s)
                    """, (
                        commande_id, item['id_produit'], item['quantite'],
                        item['prix'], item['sous_total']
                    ))
                    # Décrémenter le stock
                    cur.execute(
                        "UPDATE produits SET stock = stock - %s WHERE id = %s",
                        (item['quantite'], item['id_produit'])
                    )

                # Incrémenter l'usage du code promo
                if code_promo:
                    cur.execute(
                        "UPDATE codes_promo SET usage_actuel = usage_actuel + 1 WHERE code = %s",
                        (code_promo,)
                    )

                # Vider le panier
                cur.execute("DELETE FROM panier_items WHERE id_panier = %s", (panier['id'],))

        flash(f'Commande #{commande_id} confirmée avec succès !', 'success')
        return redirect(url_for('commandes.confirmation', commande_id=commande_id))

    return render_template('checkout.html', items=items, totaux=totaux, adresses=adresses)


@commandes_bp.route('/commande/confirmation/<int:commande_id>')
def confirmation(commande_id):
    if not session.get('client_id'):
        return redirect(url_for('index'))

    commande = query_one("""
        SELECT c.*, a.rue, a.ville, a.code_postal, a.pays
        FROM commandes c
        LEFT JOIN adresses a ON c.id_adresse_livraison = a.id
        WHERE c.id = %s AND c.id_client = %s
    """, (commande_id, session['client_id']))

    if not commande:
        return redirect(url_for('index'))

    lignes = query_all("""
        SELECT lc.*, p.nom, p.slug, p.image_principale
        FROM lignes_commande lc
        JOIN produits p ON lc.id_produit = p.id
        WHERE lc.id_commande = %s
    """, (commande_id,))

    return render_template('confirmation.html', commande=commande, lignes=lignes)
