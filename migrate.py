import psycopg
from psycopg.rows import dict_row
from pymongo import MongoClient
from datetime import datetime, date
from decimal import Decimal

# ============================================================
# CONFIGURATION
# ============================================================
PG_CONFIG = {
    "host": "127.0.0.1",
    "port": 5432,
    "dbname": "nextech",
    "user": "postgres",
    "password": "nextech2024"
}

MONGO_URI = "mongodb://localhost:27017"
MONGO_DB  = "nextech"

# ============================================================
# CONNEXIONS
# ============================================================
print("=" * 60)
print("   MIGRATION NEXTECH : PostgreSQL -> MongoDB")
print("=" * 60)

print("\n[1/3] Connexion a PostgreSQL...", end=" ")
pg_conn   = psycopg.connect(**PG_CONFIG, row_factory=dict_row)
pg_cursor = pg_conn.cursor()
print("OK")

print("[2/3] Connexion a MongoDB...", end=" ")
mongo_client = MongoClient(MONGO_URI)
mongo_db     = mongo_client[MONGO_DB]
print("OK")

print("[3/3] Suppression des anciennes collections...", end=" ")
for col in ["categories", "marques", "produits", "clients",
            "commandes", "avis", "codes_promo"]:
    mongo_db[col].drop()
print("OK\n")

# ============================================================
# HELPERS
# ============================================================
def fetch(query, params=None):
    pg_cursor.execute(query, params)
    return pg_cursor.fetchall()

def to_dict(row):
    """Convertit une ligne en dict en gérant les types spéciaux."""
    d = {}
    for k, v in row.items():
        if isinstance(v, Decimal):
            d[k] = float(v)
        elif isinstance(v, date) and not isinstance(v, datetime):
            d[k] = datetime(v.year, v.month, v.day)
        else:
            d[k] = v
    return d

# ============================================================
# 1. CATEGORIES
# ============================================================
print("--- Migration categories ---")
categories_rows = fetch("SELECT * FROM categories")
categories_docs = []
cat_map = {}

for row in categories_rows:
    doc = to_dict(row)
    cat_map[doc["id"]] = doc
    categories_docs.append(doc)

for doc in categories_docs:
    parent_id = doc.get("categorie_parent_id")
    if parent_id and parent_id in cat_map:
        parent = cat_map[parent_id]
        parent.setdefault("sous_categories", []).append({
            "id": doc["id"],
            "nom": doc["nom"],
            "slug": doc["slug"]
        })

root_cats = [d for d in categories_docs if not d.get("categorie_parent_id")]
if root_cats:
    mongo_db["categories"].insert_many(root_cats)
    print(f"  {len(root_cats)} categories inserees (avec sous-categories embarquees)")
else:
    mongo_db["categories"].insert_many(categories_docs)
    print(f"  {len(categories_docs)} categories inserees")

# ============================================================
# 2. MARQUES
# ============================================================
print("--- Migration marques ---")
marques_rows = fetch("SELECT * FROM marques")
marques_docs = [to_dict(r) for r in marques_rows]
if marques_docs:
    mongo_db["marques"].insert_many(marques_docs)
print(f"  {len(marques_docs)} marques inserees")

# ============================================================
# 3. PRODUITS (avec images, attributs, historique prix, stats avis)
# ============================================================
print("--- Migration produits ---")
produits_rows = fetch("SELECT * FROM produits")
produits_docs = []

for row in produits_rows:
    doc = to_dict(row)
    pid = doc["id"]

    images = fetch(
        "SELECT url, alt_text, ordre FROM produit_images WHERE id_produit = %s ORDER BY ordre",
        (pid,)
    )
    doc["images"] = [to_dict(img) for img in images]

    attributs = fetch(
        "SELECT nom_attribut, valeur_attribut FROM produit_attributs WHERE id_produit = %s",
        (pid,)
    )
    doc["attributs"] = {a["nom_attribut"]: a["valeur_attribut"] for a in attributs}

    historique = fetch(
        "SELECT ancien_prix, nouveau_prix, changed_at FROM historique_prix WHERE id_produit = %s ORDER BY changed_at",
        (pid,)
    )
    doc["historique_prix"] = [to_dict(h) for h in historique]

    stats = fetch(
        "SELECT COUNT(*) as nb_avis, ROUND(AVG(note),1) as note_moyenne FROM avis WHERE id_produit = %s",
        (pid,)
    )
    if stats and stats[0]["nb_avis"]:
        doc["stats_avis"] = {
            "nb_avis": int(stats[0]["nb_avis"]),
            "note_moyenne": float(stats[0]["note_moyenne"] or 0)
        }
    else:
        doc["stats_avis"] = {"nb_avis": 0, "note_moyenne": 0}

    produits_docs.append(doc)

if produits_docs:
    mongo_db["produits"].insert_many(produits_docs)
print(f"  {len(produits_docs)} produits inseres (avec images, attributs, historique prix)")

# ============================================================
# 4. CLIENTS (avec adresses, wishlist, panier embarques)
# ============================================================
print("--- Migration clients ---")
clients_rows = fetch("SELECT * FROM clients")
clients_docs = []

for row in clients_rows:
    doc = to_dict(row)
    cid = doc["id"]

    adresses = fetch(
        "SELECT type_adresse, rue, complement, ville, code_postal, pays, est_defaut FROM adresses WHERE id_client = %s",
        (cid,)
    )
    doc["adresses"] = [to_dict(a) for a in adresses]

    wishlist = fetch(
        "SELECT w.id_produit, p.nom, p.prix FROM wishlist w JOIN produits p ON p.id = w.id_produit WHERE w.id_client = %s",
        (cid,)
    )
    doc["wishlist"] = [to_dict(w) for w in wishlist]

    panier = fetch(
        """
        SELECT pi.id_produit, p.nom, p.prix, pi.quantite
        FROM panier pa
        JOIN panier_items pi ON pi.id_panier = pa.id
        JOIN produits p ON p.id = pi.id_produit
        WHERE pa.id_client = %s
        """,
        (cid,)
    )
    doc["panier"] = [to_dict(p) for p in panier]

    clients_docs.append(doc)

if clients_docs:
    mongo_db["clients"].insert_many(clients_docs)
print(f"  {len(clients_docs)} clients inseres (avec adresses, wishlist, panier)")

# ============================================================
# 5. COMMANDES (avec lignes embarquees + snapshots)
# ============================================================
print("--- Migration commandes ---")
commandes_rows = fetch("SELECT * FROM commandes")
commandes_docs = []

for row in commandes_rows:
    doc = to_dict(row)
    coid = doc["id"]

    lignes = fetch(
        """
        SELECT lc.quantite, lc.prix_unitaire, lc.sous_total,
               p.nom as produit_nom, p.slug as produit_slug,
               p.image_principale as produit_image
        FROM lignes_commande lc
        JOIN produits p ON p.id = lc.id_produit
        WHERE lc.id_commande = %s
        """,
        (coid,)
    )
    doc["lignes"] = [to_dict(l) for l in lignes]

    client = fetch(
        "SELECT nom, prenom, email FROM clients WHERE id = %s",
        (doc["id_client"],)
    )
    if client:
        c = client[0]
        doc["client_snapshot"] = {
            "nom": c["nom"],
            "prenom": c["prenom"],
            "email": c["email"]
        }

    if doc.get("id_adresse_livraison"):
        adresse = fetch(
            "SELECT rue, complement, ville, code_postal, pays FROM adresses WHERE id = %s",
            (doc["id_adresse_livraison"],)
        )
        if adresse:
            doc["adresse_livraison"] = to_dict(adresse[0])

    commandes_docs.append(doc)

if commandes_docs:
    mongo_db["commandes"].insert_many(commandes_docs)
print(f"  {len(commandes_docs)} commandes inserees (avec lignes et snapshots)")

# ============================================================
# 6. AVIS
# ============================================================
print("--- Migration avis ---")
avis_rows = fetch(
    """
    SELECT a.*, c.nom as client_nom, c.prenom as client_prenom,
           p.nom as produit_nom, p.slug as produit_slug
    FROM avis a
    JOIN clients c ON c.id = a.id_client
    JOIN produits p ON p.id = a.id_produit
    """
)
avis_docs = [to_dict(a) for a in avis_rows]
if avis_docs:
    mongo_db["avis"].insert_many(avis_docs)
print(f"  {len(avis_docs)} avis inseres")

# ============================================================
# 7. CODES PROMO
# ============================================================
print("--- Migration codes_promo ---")
promos_rows = fetch("SELECT * FROM codes_promo")
promos_docs = [to_dict(r) for r in promos_rows]
if promos_docs:
    mongo_db["codes_promo"].insert_many(promos_docs)
print(f"  {len(promos_docs)} codes promo inseres")

# ============================================================
# RESUME FINAL
# ============================================================
print("\n" + "=" * 60)
print("   RESUME DE LA MIGRATION")
print("=" * 60)
collections = ["categories", "marques", "produits", "clients",
               "commandes", "avis", "codes_promo"]
total = 0
for col in collections:
    count = mongo_db[col].count_documents({})
    total += count
    print(f"  {col:<20} : {count} documents")
print(f"  {'TOTAL':<20} : {total} documents")
print("=" * 60)
print("\nMigration terminee avec succes !")
print(f"Base MongoDB : {MONGO_DB}")
print("Ouvrez MongoDB Compass pour visualiser les donnees.")
print("URI : mongodb://localhost:27017\n")

# ============================================================
# FERMETURE
# ============================================================
pg_cursor.close()
pg_conn.close()
mongo_client.close()