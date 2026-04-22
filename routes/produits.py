from flask import Blueprint, render_template, request, jsonify, abort
from database import query_all, query_one

produits_bp = Blueprint('produits', __name__)


def get_produit_complet(slug):
    produit = query_one("""
        SELECT p.*, c.nom as categorie_nom, c.slug as categorie_slug,
               m.nom as marque_nom, m.slug as marque_slug,
               COALESCE(AVG(a.note), 0) as note_moyenne,
               COUNT(DISTINCT a.id) as nb_avis
        FROM produits p
        LEFT JOIN categories c ON p.id_categorie = c.id
        LEFT JOIN marques m ON p.id_marque = m.id
        LEFT JOIN avis a ON a.id_produit = p.id
        WHERE p.slug = %s AND p.est_actif = TRUE
        GROUP BY p.id, c.nom, c.slug, m.nom, m.slug
    """, (slug,))
    return produit


@produits_bp.route('/catalogue')
def catalogue():
    # Filtres
    categorie_slug = request.args.get('categorie', '')
    marque_slug = request.args.get('marque', '')
    prix_min = request.args.get('prix_min', 0, type=float)
    prix_max = request.args.get('prix_max', 999999, type=float)
    tri = request.args.get('tri', 'nom_asc')
    q = request.args.get('q', '')

    order_map = {
        'nom_asc': 'p.nom ASC',
        'nom_desc': 'p.nom DESC',
        'prix_asc': 'p.prix ASC',
        'prix_desc': 'p.prix DESC',
        'date_desc': 'p.created_at DESC',
    }
    order_clause = order_map.get(tri, 'p.nom ASC')

    conditions = ["p.est_actif = TRUE", "p.prix BETWEEN %s AND %s"]
    params = [prix_min, prix_max]

    if categorie_slug:
        conditions.append("c.slug = %s")
        params.append(categorie_slug)
    if marque_slug:
        conditions.append("m.slug = %s")
        params.append(marque_slug)
    if q:
        conditions.append("(p.nom ILIKE %s OR p.description_courte ILIKE %s)")
        params.extend([f'%{q}%', f'%{q}%'])

    where_clause = " AND ".join(conditions)

    produits = query_all(f"""
        SELECT p.*, c.nom as categorie_nom, c.slug as categorie_slug,
               m.nom as marque_nom, m.slug as marque_slug,
               COALESCE(AVG(a.note), 0) as note_moyenne,
               COUNT(DISTINCT a.id) as nb_avis
        FROM produits p
        LEFT JOIN categories c ON p.id_categorie = c.id
        LEFT JOIN marques m ON p.id_marque = m.id
        LEFT JOIN avis a ON a.id_produit = p.id
        WHERE {where_clause}
        GROUP BY p.id, c.nom, c.slug, m.nom, m.slug
        ORDER BY {order_clause}
    """, params)

    categories = query_all("SELECT * FROM categories ORDER BY nom")
    marques = query_all("SELECT * FROM marques ORDER BY nom")

    return render_template('catalogue.html',
        produits=produits,
        categories=categories,
        marques=marques,
        categorie_active=categorie_slug,
        marque_active=marque_slug,
        prix_min=prix_min,
        prix_max=prix_max if prix_max < 999999 else '',
        tri=tri,
        q=q
    )


@produits_bp.route('/produit/<slug>')
def detail_produit(slug):
    produit = get_produit_complet(slug)
    if not produit:
        abort(404)

    attributs = query_all(
        "SELECT * FROM produit_attributs WHERE id_produit = %s ORDER BY nom_attribut",
        (produit['id'],)
    )
    images = query_all(
        "SELECT * FROM produit_images WHERE id_produit = %s ORDER BY ordre",
        (produit['id'],)
    )
    avis = query_all("""
        SELECT a.*, c.prenom, c.nom
        FROM avis a
        JOIN clients c ON a.id_client = c.id
        WHERE a.id_produit = %s
        ORDER BY a.created_at DESC
    """, (produit['id'],))

    # Produits similaires (même catégorie)
    similaires = query_all("""
        SELECT p.*, m.nom as marque_nom
        FROM produits p
        LEFT JOIN marques m ON p.id_marque = m.id
        WHERE p.id_categorie = %s AND p.id != %s AND p.est_actif = TRUE
        LIMIT 4
    """, (produit['id_categorie'], produit['id']))

    return render_template('produit.html',
        produit=produit,
        attributs=attributs,
        images=images,
        avis=avis,
        similaires=similaires
    )


@produits_bp.route('/api/produits/search')
def api_search():
    q = request.args.get('q', '')
    if len(q) < 2:
        return jsonify([])
    results = query_all("""
        SELECT p.id, p.nom, p.slug, p.prix, p.image_principale, m.nom as marque_nom
        FROM produits p
        LEFT JOIN marques m ON p.id_marque = m.id
        WHERE p.est_actif = TRUE AND (p.nom ILIKE %s OR p.description_courte ILIKE %s)
        LIMIT 6
    """, (f'%{q}%', f'%{q}%'))
    return jsonify([dict(r) for r in results])
