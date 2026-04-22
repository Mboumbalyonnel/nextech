-- NexTech E-Commerce Schema PostgreSQL
-- =========================================

-- Extensions
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- =========================================
-- TABLE: categories
-- =========================================
CREATE TABLE IF NOT EXISTS categories (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    slug VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    image_url VARCHAR(500),
    categorie_parent_id INTEGER REFERENCES categories(id) ON DELETE SET NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_categories_slug ON categories(slug);
CREATE INDEX idx_categories_parent ON categories(categorie_parent_id);

-- =========================================
-- TABLE: marques
-- =========================================
CREATE TABLE IF NOT EXISTS marques (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    slug VARCHAR(100) NOT NULL UNIQUE,
    pays_origine VARCHAR(100),
    description TEXT,
    logo_url VARCHAR(500),
    site_web VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_marques_slug ON marques(slug);

-- =========================================
-- TABLE: produits
-- =========================================
CREATE TABLE IF NOT EXISTS produits (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(255) NOT NULL,
    slug VARCHAR(255) NOT NULL UNIQUE,
    description_courte VARCHAR(500),
    description_longue TEXT,
    prix NUMERIC(10,2) NOT NULL CHECK (prix >= 0),
    prix_barre NUMERIC(10,2) CHECK (prix_barre >= 0),
    stock INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0),
    id_categorie INTEGER REFERENCES categories(id) ON DELETE SET NULL,
    id_marque INTEGER REFERENCES marques(id) ON DELETE SET NULL,
    image_principale VARCHAR(500),
    est_actif BOOLEAN DEFAULT TRUE,
    est_featured BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_produits_slug ON produits(slug);
CREATE INDEX idx_produits_categorie ON produits(id_categorie);
CREATE INDEX idx_produits_marque ON produits(id_marque);
CREATE INDEX idx_produits_featured ON produits(est_featured);
CREATE INDEX idx_produits_actif ON produits(est_actif);
CREATE INDEX idx_produits_prix ON produits(prix);

-- =========================================
-- TABLE: produit_images
-- =========================================
CREATE TABLE IF NOT EXISTS produit_images (
    id SERIAL PRIMARY KEY,
    id_produit INTEGER NOT NULL REFERENCES produits(id) ON DELETE CASCADE,
    url VARCHAR(500) NOT NULL,
    alt_text VARCHAR(255),
    ordre INTEGER DEFAULT 0
);

CREATE INDEX idx_produit_images_produit ON produit_images(id_produit);

-- =========================================
-- TABLE: produit_attributs
-- =========================================
CREATE TABLE IF NOT EXISTS produit_attributs (
    id SERIAL PRIMARY KEY,
    id_produit INTEGER NOT NULL REFERENCES produits(id) ON DELETE CASCADE,
    nom_attribut VARCHAR(100) NOT NULL,
    valeur_attribut VARCHAR(255) NOT NULL
);

CREATE INDEX idx_produit_attributs_produit ON produit_attributs(id_produit);

-- =========================================
-- TABLE: clients
-- =========================================
CREATE TABLE IF NOT EXISTS clients (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    mot_de_passe_hash VARCHAR(255) NOT NULL,
    telephone VARCHAR(20),
    date_naissance DATE,
    est_actif BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_clients_email ON clients(email);

-- =========================================
-- TABLE: adresses
-- =========================================
CREATE TABLE IF NOT EXISTS adresses (
    id SERIAL PRIMARY KEY,
    id_client INTEGER NOT NULL REFERENCES clients(id) ON DELETE CASCADE,
    type_adresse VARCHAR(20) DEFAULT 'livraison' CHECK (type_adresse IN ('livraison', 'facturation')),
    rue VARCHAR(255) NOT NULL,
    complement VARCHAR(255),
    ville VARCHAR(100) NOT NULL,
    code_postal VARCHAR(10) NOT NULL,
    pays VARCHAR(100) NOT NULL DEFAULT 'France',
    est_defaut BOOLEAN DEFAULT FALSE
);

CREATE INDEX idx_adresses_client ON adresses(id_client);

-- =========================================
-- TABLE: commandes
-- =========================================
CREATE TABLE IF NOT EXISTS commandes (
    id SERIAL PRIMARY KEY,
    id_client INTEGER NOT NULL REFERENCES clients(id) ON DELETE RESTRICT,
    id_adresse_livraison INTEGER REFERENCES adresses(id) ON DELETE SET NULL,
    statut VARCHAR(20) NOT NULL DEFAULT 'en_attente' CHECK (statut IN ('en_attente','confirmee','expediee','livree','annulee')),
    montant_sous_total NUMERIC(10,2) NOT NULL DEFAULT 0,
    montant_livraison NUMERIC(10,2) NOT NULL DEFAULT 0,
    montant_total NUMERIC(10,2) NOT NULL DEFAULT 0,
    mode_paiement VARCHAR(50),
    note_client TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_commandes_client ON commandes(id_client);
CREATE INDEX idx_commandes_statut ON commandes(statut);
CREATE INDEX idx_commandes_date ON commandes(created_at);

-- =========================================
-- TABLE: lignes_commande
-- =========================================
CREATE TABLE IF NOT EXISTS lignes_commande (
    id SERIAL PRIMARY KEY,
    id_commande INTEGER NOT NULL REFERENCES commandes(id) ON DELETE CASCADE,
    id_produit INTEGER NOT NULL REFERENCES produits(id) ON DELETE RESTRICT,
    quantite INTEGER NOT NULL CHECK (quantite > 0),
    prix_unitaire NUMERIC(10,2) NOT NULL,
    sous_total NUMERIC(10,2) NOT NULL
);

CREATE INDEX idx_lignes_commande_commande ON lignes_commande(id_commande);
CREATE INDEX idx_lignes_commande_produit ON lignes_commande(id_produit);

-- =========================================
-- TABLE: avis
-- =========================================
CREATE TABLE IF NOT EXISTS avis (
    id SERIAL PRIMARY KEY,
    id_client INTEGER NOT NULL REFERENCES clients(id) ON DELETE CASCADE,
    id_produit INTEGER NOT NULL REFERENCES produits(id) ON DELETE CASCADE,
    note INTEGER NOT NULL CHECK (note BETWEEN 1 AND 5),
    titre VARCHAR(255),
    commentaire TEXT,
    est_verifie BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(id_client, id_produit)
);

CREATE INDEX idx_avis_produit ON avis(id_produit);
CREATE INDEX idx_avis_client ON avis(id_client);

-- =========================================
-- TABLE: panier
-- =========================================
CREATE TABLE IF NOT EXISTS panier (
    id SERIAL PRIMARY KEY,
    id_client INTEGER NOT NULL REFERENCES clients(id) ON DELETE CASCADE UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_panier_client ON panier(id_client);

-- =========================================
-- TABLE: panier_items
-- =========================================
CREATE TABLE IF NOT EXISTS panier_items (
    id SERIAL PRIMARY KEY,
    id_panier INTEGER NOT NULL REFERENCES panier(id) ON DELETE CASCADE,
    id_produit INTEGER NOT NULL REFERENCES produits(id) ON DELETE CASCADE,
    quantite INTEGER NOT NULL DEFAULT 1 CHECK (quantite > 0),
    added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(id_panier, id_produit)
);

CREATE INDEX idx_panier_items_panier ON panier_items(id_panier);

-- =========================================
-- TABLE: codes_promo
-- =========================================
CREATE TABLE IF NOT EXISTS codes_promo (
    id SERIAL PRIMARY KEY,
    code VARCHAR(50) NOT NULL UNIQUE,
    type_reduction VARCHAR(20) NOT NULL CHECK (type_reduction IN ('pourcentage', 'montant_fixe')),
    valeur NUMERIC(10,2) NOT NULL CHECK (valeur > 0),
    montant_minimum NUMERIC(10,2) DEFAULT 0,
    date_debut DATE,
    date_fin DATE,
    usage_maximum INTEGER,
    usage_actuel INTEGER DEFAULT 0,
    est_actif BOOLEAN DEFAULT TRUE
);

CREATE INDEX idx_codes_promo_code ON codes_promo(code);

-- =========================================
-- TABLE: wishlist
-- =========================================
CREATE TABLE IF NOT EXISTS wishlist (
    id SERIAL PRIMARY KEY,
    id_client INTEGER NOT NULL REFERENCES clients(id) ON DELETE CASCADE,
    id_produit INTEGER NOT NULL REFERENCES produits(id) ON DELETE CASCADE,
    added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(id_client, id_produit)
);

CREATE INDEX idx_wishlist_client ON wishlist(id_client);

-- =========================================
-- TABLE: historique_prix
-- =========================================
CREATE TABLE IF NOT EXISTS historique_prix (
    id SERIAL PRIMARY KEY,
    id_produit INTEGER NOT NULL REFERENCES produits(id) ON DELETE CASCADE,
    ancien_prix NUMERIC(10,2) NOT NULL,
    nouveau_prix NUMERIC(10,2) NOT NULL,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_historique_prix_produit ON historique_prix(id_produit);

-- =========================================
-- TRIGGER: updated_at automatique
-- =========================================
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

CREATE TRIGGER update_produits_updated_at
    BEFORE UPDATE ON produits
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_commandes_updated_at
    BEFORE UPDATE ON commandes
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_panier_updated_at
    BEFORE UPDATE ON panier
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
