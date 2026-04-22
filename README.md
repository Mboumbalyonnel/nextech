# NexTech — E-Commerce Electronics

Application e-commerce complète pour la vente d'électronique.  
Stack : **Flask** + **PostgreSQL** + **Tailwind CSS** (CDN)

---

## Structure du projet

```
nextech/
├── app.py               # Application Flask principale
├── database.py          # Connexion et helpers PostgreSQL
├── schema.sql           # Création des tables (14 tables)
├── data.sql             # Données fictives réalistes
├── requirements.txt
├── routes/
│   ├── produits.py      # Catalogue, détail produit, recherche
│   ├── clients.py       # Inscription, connexion, compte
│   ├── commandes.py     # Checkout, confirmation
│   └── panier.py        # Panier, codes promo
├── static/
│   └── js/main.js       # JavaScript vanilla
└── templates/
    ├── base.html         # Layout avec Tailwind CDN
    ├── index.html        # Accueil
    ├── catalogue.html    # Liste produits + filtres
    ├── produit.html      # Détail produit
    ├── panier.html       # Panier
    ├── checkout.html     # Finalisation commande
    ├── compte.html       # Espace client (login/register/dashboard)
    ├── confirmation.html # Confirmation commande
    ├── _produit_card.html# Composant carte produit
    ├── 404.html
    └── 500.html
```

---

## Installation

### 1. Prérequis

- Python 3.10+
- PostgreSQL 14+

### 2. Cloner et installer les dépendances

```bash
cd nextech
python -m venv venv
source venv/bin/activate        # Windows: venv\Scripts\activate
pip install -r requirements.txt
```

### 3. Configurer PostgreSQL

```sql
-- Dans psql
CREATE USER nextech WITH PASSWORD 'nextech';
CREATE DATABASE nextech OWNER nextech;
GRANT ALL PRIVILEGES ON DATABASE nextech TO nextech;
```

### 4. Initialiser la base de données

```bash
psql -U nextech -d nextech -f schema.sql
psql -U nextech -d nextech -f data.sql
```

Ou via Python :

```python
from database import init_db
init_db()
```

### 5. Variables d'environnement (optionnel)

Créer un fichier `.env` :

```env
DATABASE_URL=postgresql://nextech:nextech@localhost:5432/nextech
SECRET_KEY=votre-cle-secrete-ici
```

### 6. Lancer l'application

```bash
python app.py
```

Accéder à : **http://localhost:5000**

---

## Schéma de base de données (14 tables)

| Table | Description |
|-------|-------------|
| `categories` | 4 catégories avec hiérarchie parent/enfant |
| `marques` | 6 marques (Apple, Samsung, Sony, Dell, Logitech, Xiaomi) |
| `produits` | 21 produits avec prix, stock, featured |
| `produit_images` | Images supplémentaires par produit |
| `produit_attributs` | Specs techniques (RAM, CPU, écran...) |
| `clients` | 10 clients fictifs avec mots de passe bcrypt |
| `adresses` | Adresses de livraison/facturation |
| `commandes` | 15 commandes avec statuts variés |
| `lignes_commande` | Détail des commandes |
| `avis` | 30 avis clients (note 1-5) |
| `panier` | Paniers persistants |
| `panier_items` | Produits dans les paniers |
| `codes_promo` | 5 codes promo (% et montant fixe) |
| `wishlist` | Listes de souhaits |
| `historique_prix` | Historique des changements de prix |

---

## Comptes de test

Tous les comptes ont le mot de passe : `Password123!`

| Email | Prénom |
|-------|--------|
| sophie.martin@email.fr | Sophie |
| thomas.dubois@email.fr | Thomas |
| emma.bernard@email.fr | Emma |
| lucas.petit@email.fr | Lucas |

---

## Codes promo de test

| Code | Type | Valeur | Min |
|------|------|--------|-----|
| `BIENVENUE10` | % | 10% | 50€ |
| `LIVRAISON` | Fixe | 5.99€ | 0€ |
| `FIDELITE15` | % | 15% | 100€ |

---

## Pages disponibles

| URL | Description |
|-----|-------------|
| `/` | Accueil avec hero, featured, catégories |
| `/catalogue` | Catalogue avec filtres (catégorie, marque, prix, tri) |
| `/produit/<slug>` | Détail produit avec attributs et avis |
| `/panier` | Panier avec code promo |
| `/checkout` | Finalisation commande |
| `/commande/confirmation/<id>` | Confirmation après achat |
| `/connexion` | Connexion client |
| `/inscription` | Création de compte |
| `/compte` | Dashboard client avec historique |
| `/deconnexion` | Déconnexion |

---

## API

| Endpoint | Méthode | Description |
|----------|---------|-------------|
| `/api/produits/search?q=` | GET | Recherche live de produits |
| `/panier/ajouter` | POST | Ajouter au panier |
| `/panier/modifier` | POST | Modifier quantité / supprimer |
| `/panier/appliquer-promo` | POST | Valider un code promo |

---

## Migration vers MongoDB (objectif)

Ce schéma est conçu pour illustrer tous les cas de migration PostgreSQL → MongoDB :

- **Embedding** : `produit_attributs`, `produit_images` → sous-documents dans `products`
- **Referencing** : `commandes` → `clients`, `produits`
- **Dénormalisation** : `lignes_commande` avec `prix_unitaire` snapshot
- **Arrays** : `wishlist`, `panier_items`
- **Hierarchie** : `categories.categorie_parent_id`
- **Historique** : `historique_prix` → array dans le document produit
