-- NexTech - Données fictives réalistes
-- =========================================

-- =========================================
-- CATEGORIES
-- =========================================
INSERT INTO categories (nom, slug, description, image_url) VALUES
('Smartphones', 'smartphones', 'Téléphones mobiles et accessoires connectés des meilleures marques mondiales.', 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=800'),
('Laptops', 'laptops', 'Ordinateurs portables haute performance pour professionnels et gamers.', 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=800'),
('Audio', 'audio', 'Casques, écouteurs et enceintes pour une expérience sonore immersive.', 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=800'),
('Accessoires', 'accessoires', 'Claviers, souris, chargeurs et tout le nécessaire pour votre setup.', 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=800');

-- =========================================
-- MARQUES
-- =========================================
INSERT INTO marques (nom, slug, pays_origine, description, logo_url, site_web) VALUES
('Apple', 'apple', 'États-Unis', 'Leader mondial de l''électronique grand public, connu pour l''iPhone, Mac et iPad.', 'https://upload.wikimedia.org/wikipedia/commons/f/fa/Apple_logo_black.svg', 'https://apple.com'),
('Samsung', 'samsung', 'Corée du Sud', 'Géant de la tech proposant smartphones, téléviseurs et composants électroniques.', 'https://upload.wikimedia.org/wikipedia/commons/2/24/Samsung_Logo.svg', 'https://samsung.com'),
('Sony', 'sony', 'Japon', 'Entreprise japonaise réputée pour ses produits audio, gaming et électronique grand public.', 'https://upload.wikimedia.org/wikipedia/commons/c/ca/Sony_logo.svg', 'https://sony.com'),
('Dell', 'dell', 'États-Unis', 'Fabricant américain d''ordinateurs portables et de bureau pour professionnels.', 'https://upload.wikimedia.org/wikipedia/commons/1/18/Dell_logo_2016.svg', 'https://dell.com'),
('Logitech', 'logitech', 'Suisse', 'Spécialiste des périphériques informatiques : souris, claviers, webcams et enceintes.', 'https://upload.wikimedia.org/wikipedia/commons/4/46/LogitechLogo.svg', 'https://logitech.com'),
('Xiaomi', 'xiaomi', 'Chine', 'Marque chinoise innovante proposant smartphones et objets connectés à prix compétitifs.', 'https://upload.wikimedia.org/wikipedia/commons/2/29/Xiaomi_logo.svg', 'https://xiaomi.com');

-- =========================================
-- PRODUITS (20+)
-- =========================================
INSERT INTO produits (nom, slug, description_courte, description_longue, prix, prix_barre, stock, id_categorie, id_marque, image_principale, est_actif, est_featured) VALUES

-- Smartphones
('iPhone 15 Pro', 'iphone-15-pro', 'Le smartphone le plus avancé d''Apple avec puce A17 Pro et titane.', 'L''iPhone 15 Pro représente le summum de la technologie mobile. Equipé de la puce A17 Pro gravée en 3nm, il offre des performances graphiques inégalées. Le boîtier en titane grade 5 est à la fois léger et résistant. L''appareil photo 48MP avec zoom optique 5x capture chaque détail avec une précision remarquable. L''écran Super Retina XDR de 6,1" avec ProMotion 120Hz offre une fluidité incomparable.', 1299.00, 1399.00, 45, 1, 1, 'https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=800', TRUE, TRUE),

('Samsung Galaxy S24 Ultra', 'samsung-galaxy-s24-ultra', 'Flagship Samsung avec S Pen intégré et IA Galaxy avancée.', 'Le Galaxy S24 Ultra redéfinit les standards du smartphone haut de gamme. Avec son processeur Snapdragon 8 Gen 3, ses 12 Go de RAM et son stylet S Pen intégré, il est conçu pour les utilisateurs exigeants. L''objectif téléphoto 200MP permet un zoom spatial sans précédent. La batterie 5000mAh avec charge rapide 45W garantit une autonomie d''une journée complète intense.', 1399.00, 1499.00, 30, 1, 2, 'https://images.unsplash.com/photo-1610945415295-d9bbf067e59c?w=800', TRUE, TRUE),

('Xiaomi 14 Pro', 'xiaomi-14-pro', 'Smartphone premium Xiaomi avec optique Leica et charge 120W.', 'Le Xiaomi 14 Pro est une prouesse technologique à prix compétitif. Équipé du Snapdragon 8 Gen 3 et d''un partenariat exclusif avec Leica pour son triple objectif, il rivalise avec les meilleurs du marché. La charge filaire HyperCharge 120W recharge la batterie de 0 à 100% en seulement 23 minutes. L''écran AMOLED 6,73" WQHD+ avec 120Hz adaptatif est parmi les meilleurs du marché.', 999.00, 1099.00, 55, 1, 6, 'https://images.unsplash.com/photo-1598327105666-5b89351aff97?w=800', TRUE, TRUE),

('Samsung Galaxy A55', 'samsung-galaxy-a55', 'Milieu de gamme Samsung avec design premium et triple caméra 50MP.', 'Le Galaxy A55 apporte l''expérience Samsung premium à un tarif accessible. Son processeur Exynos 1480 assure des performances fluides au quotidien. Le triple objectif avec capteur principal 50MP et OIS offre des photos de qualité dans toutes les conditions. L''écran Super AMOLED 6,6" FHD+ 120Hz et la batterie 5000mAh en font un excellent rapport qualité-prix.', 549.00, 599.00, 80, 1, 2, 'https://images.unsplash.com/photo-1592750475338-74b7b21085ab?w=800', TRUE, FALSE),

('iPhone 15', 'iphone-15', 'L''iPhone nouvelle génération avec Dynamic Island et USB-C.', 'L''iPhone 15 marque l''arrivée du Dynamic Island sur toute la gamme et le passage à l''USB-C. La puce A16 Bionic assure des performances excellentes pour les tâches quotidiennes et les jeux. L''appareil photo 48MP avec mode Portrait amélioré par l''IA produit des images spectaculaires. La résistance à l''eau IP68 et la construction en aluminium recyclé témoignent des engagements environnementaux d''Apple.', 969.00, NULL, 60, 1, 1, 'https://images.unsplash.com/photo-1695048360303-6f14e26f13fe?w=800', TRUE, FALSE),

-- Laptops
('MacBook Pro 14" M3 Pro', 'macbook-pro-14-m3-pro', 'Laptop professionnel Apple avec puce M3 Pro et écran Liquid Retina XDR.', 'Le MacBook Pro 14" avec puce M3 Pro établit de nouveaux standards en matière de performances pour les créatifs et les développeurs. La puce M3 Pro avec 11 cœurs CPU et 14 cœurs GPU délivre des performances incroyables tout en maintenant une autonomie de 18 heures. L''écran Liquid Retina XDR 3024x1964 pixels avec ProMotion 120Hz est le meilleur écran jamais intégré sur un laptop. Le système de refroidissement actif gère efficacement les charges de travail intensives.', 2299.00, 2499.00, 20, 2, 1, 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=800', TRUE, TRUE),

('Dell XPS 15 9530', 'dell-xps-15-9530', 'Laptop ultra-premium Dell avec écran OLED 3.5K et Intel Core i9.', 'Le Dell XPS 15 est la référence des laptops Windows premium. Équipé d''un processeur Intel Core i9-13900H et d''une GeForce RTX 4070, il gère sans peine les créations vidéo 4K et le jeu haute performance. L''écran OLED 3.5K de 15,6" avec 60Hz offre un rendu des couleurs exceptionnel avec une couverture DCI-P3 à 100%. Le châssis aluminium-carbone et ses 1,86 kg en font un laptop portable malgré sa puissance.', 2499.00, 2699.00, 15, 2, 4, 'https://images.unsplash.com/photo-1593642632559-0c6d3fc62b89?w=800', TRUE, TRUE),

('MacBook Air 13" M2', 'macbook-air-13-m2', 'Le laptop le plus fin d''Apple avec puce M2 et design sans ventilateur.', 'Le MacBook Air M2 redéfinit la productivité portable. Sans ventilateur, il fonctionne en silence absolu tout en délivrant des performances suffisantes pour la majorité des usages professionnels. L''écran Liquid Retina 13,6" 2560x1664 pixels avec 500 nits de luminosité est vif et contrasté. Avec jusqu''à 18 heures d''autonomie réelle et une recharge MagSafe, c''est le compagnon idéal pour le travail nomade.', 1499.00, NULL, 35, 2, 1, 'https://images.unsplash.com/photo-1611186871525-9bed1b8c59e6?w=800', TRUE, FALSE),

('Dell Inspiron 15 3520', 'dell-inspiron-15-3520', 'Laptop polyvalent Dell idéal pour les étudiants et le bureau.', 'Le Dell Inspiron 15 offre tout ce dont la plupart des utilisateurs ont besoin au quotidien. Processeur Intel Core i5-1235U, 8 Go de RAM DDR4 et SSD 512 Go en font un ordinateur réactif et agréable. L''écran FHD antireflet de 15,6" et le clavier confortable permettent de travailler efficacement. La batterie de 41Wh assure une autonomie correcte pour une journée de travail standard.', 699.00, 799.00, 40, 2, 4, 'https://images.unsplash.com/photo-1541807084-5c52b6b3adef?w=800', TRUE, FALSE),

('Xiaomi Book Pro 14 2024', 'xiaomi-book-pro-14-2024', 'Ultrabook Xiaomi avec écran OLED 120Hz et Intel Core Ultra 7.', 'Le Xiaomi Book Pro 14 surprend par sa qualité de construction et ses caractéristiques haut de gamme à prix contenu. L''écran OLED 2.8K 120Hz est tout simplement magnifique avec ses couleurs vibrantes. L''Intel Core Ultra 7 et ses 16 Go de RAM LPDDR5 assurent une fluidité parfaite. Le châssis aluminium ultra-fin (14,4mm) et léger (1,4kg) en fait l''ultrabook idéal pour les professionnels mobiles.', 1199.00, 1299.00, 25, 2, 6, 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=800', TRUE, FALSE),

-- Audio
('Sony WH-1000XM5', 'sony-wh-1000xm5', 'Meilleure réduction de bruit active du marché avec 30h d''autonomie.', 'Le Sony WH-1000XM5 établit le standard de référence pour les casques à réduction de bruit active. La technologie ANC Integrated Processor V1 supprime jusqu''à 98% des bruits ambiants, offrant une bulle de silence parfaite en voyage ou au bureau. Les 30 heures d''autonomie et la charge rapide (3h en 3 minutes) garantissent une utilisation continue. Le son LDAC haute résolution et les haut-parleurs 30mm custom délivrent une qualité audiophile.', 379.00, 419.00, 50, 3, 3, 'https://images.unsplash.com/photo-1618366712010-f4ae9c647dcb?w=800', TRUE, TRUE),

('Apple AirPods Pro 2', 'apple-airpods-pro-2', 'Écouteurs intra-auriculaires Apple avec ANC adaptatif et audio spatial.', 'Les AirPods Pro 2e génération sont les meilleurs écouteurs true wireless du marché pour l''écosystème Apple. La puce H2 gère une ANC deux fois plus efficace que la génération précédente. L''audio spatial personnalisé avec suivi de la tête crée une expérience immersive unique. La résistance IPX4 et le boîtier MagSafe avec 30h d''autonomie totale en font des compagnons de sport et de voyage indispensables.', 299.00, NULL, 70, 3, 1, 'https://images.unsplash.com/photo-1600294037681-c80b4cb5b434?w=800', TRUE, TRUE),

('Sony WF-1000XM5', 'sony-wf-1000xm5', 'Écouteurs true wireless Sony avec la meilleure ANC de la catégorie.', 'Les WF-1000XM5 sont les écouteurs true wireless les plus avancés de Sony. Plus petits que la génération précédente, ils intègrent la puce QN2e dédiée à la réduction de bruit. La qualité sonore LDAC avec codec haute résolution satisfera les audiophiles. L''autonomie de 8h (24h avec boîtier) et la charge rapide permettent un usage intensif au quotidien.', 319.00, 349.00, 40, 3, 3, 'https://images.unsplash.com/photo-1590658165737-15a047b7c35a?w=800', TRUE, FALSE),

('Samsung Galaxy Buds3 Pro', 'samsung-galaxy-buds3-pro', 'Écouteurs premium Samsung avec design blade et ANC intelligente.', 'Les Galaxy Buds3 Pro introduisent un nouveau design blade original qui se distingue des concurrents. L''ANC intelligente s''adapte en temps réel à l''environnement sonore. Le son Dolby Head Tracking crée une expérience immersive, notamment pour les vidéos et jeux. La compatibilité Galaxy AI améliore les appels téléphoniques avec isolation de la voix avancée.', 269.00, 299.00, 45, 3, 2, 'https://images.unsplash.com/photo-1614083959293-98f47b9c4e17?w=800', TRUE, FALSE),

-- Accessoires
('Logitech MX Master 3S', 'logitech-mx-master-3s', 'Souris ergonomique premium avec roulette MagSpeed et silence total.', 'La MX Master 3S est la souris de référence pour les professionnels. La roulette de défilement MagSpeed électromagnétique permet de parcourir 1000 lignes en une seconde avec une précision parfaite. Le capteur 8000 DPI fonctionne sur n''importe quelle surface, même le verre. La conception ergonomique réduit la fatigue lors des longues sessions de travail. La batterie offre 70 jours d''autonomie.', 109.00, 119.00, 90, 4, 5, 'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?w=800', TRUE, TRUE),

('Logitech MX Keys S', 'logitech-mx-keys-s', 'Clavier sans fil premium avec rétroéclairage intelligent et Multi-OS.', 'Le MX Keys S est le clavier de bureautique ultime pour les professionnels. Ses touches sphériques offrent un confort de frappe incomparable avec un feedback tactile précis. Le rétroéclairage adaptatif active les LED uniquement quand les mains approchent et ajuste l''intensité selon la luminosité ambiante. La compatibilité avec Windows, macOS et Linux et la connexion simultanée à 3 appareils via Easy-Switch en font un outil polyvalent.', 129.00, 139.00, 60, 4, 5, 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=800', TRUE, FALSE),

('Apple MagSafe Chargeur 30W', 'apple-magsafe-chargeur-30w', 'Chargeur rapide USB-C Apple 30W compact pour MacBook et iPhone.', 'L''adaptateur secteur USB-C 30W d''Apple est le chargeur compact idéal pour recharger rapidement iPhone, AirPods et MacBook Air. Sa conception USB Power Delivery permet une charge rapide jusqu''à 30W. Le câble USB-C tressé inclus offre une durabilité supérieure. Le design compact le rend idéal pour les voyages.', 59.00, NULL, 120, 4, 1, 'https://images.unsplash.com/photo-1583863788434-e58a36330cf0?w=800', TRUE, FALSE),

('Samsung 65W Chargeur Rapide', 'samsung-65w-chargeur-rapide', 'Chargeur USB-C 65W Samsung avec câble inclus pour charge ultra-rapide.', 'Le chargeur 65W de Samsung recharge votre Galaxy S24 Ultra de 0 à 65% en seulement 30 minutes. Compatible avec la charge rapide Super Fast Charging 2.0 et USB Power Delivery 3.0, il peut également recharger laptops et tablettes. Idéal pour les utilisateurs nomades qui veulent passer le minimum de temps branchés.', 49.00, 59.00, 100, 4, 2, 'https://images.unsplash.com/photo-1609091839311-d5365f9ff1c5?w=800', TRUE, FALSE),

('Logitech C920 Webcam HD Pro', 'logitech-c920-webcam-hd-pro', 'Webcam Full HD 1080p Logitech, référence pour le streaming et visioconférence.', 'La C920 HD Pro est la webcam de référence pour les professionnels et streamers. Elle capture en Full HD 1080p à 30fps avec une qualité d''image fluide et naturelle. Le double microphone stéréo avec réduction de bruit ambiant garantit une voix claire lors des appels. La correction automatique de la lumière assure une image optimale quelle que soit la luminosité. Compatible avec Zoom, Teams et OBS.', 89.00, 99.00, 75, 4, 5, 'https://images.unsplash.com/photo-1616763355548-1b606f439f86?w=800', TRUE, FALSE),

('Apple AirTag Pack 4', 'apple-airtag-pack-4', 'Pack de 4 traceurs Apple AirTag pour ne plus jamais perdre vos affaires.', 'Les AirTag utilisent le réseau Find My d''Apple fort de plus d''un milliard d''appareils pour localiser vos objets avec une précision centimétrique. La puce U1 avec Ultra Wideband permet une direction précise via Precision Finding sur iPhone. La résistance IP67 et la batterie CR2032 d''un an en font des traceurs durables. Le design sobre s''intègre discrètement dans portefeuilles, sacs et bagages.', 119.00, NULL, 85, 4, 1, 'https://images.unsplash.com/photo-1629654296514-9dcce7ea64c4?w=800', TRUE, FALSE),

('Xiaomi Power Bank 33W 20000mAh', 'xiaomi-power-bank-33w-20000mah', 'Batterie externe 20000mAh Xiaomi avec charge rapide 33W bidirectionnelle.', 'La batterie externe Xiaomi 20000mAh combine grande capacité et charge rapide. Le port USB-C 33W permet de recharger un smartphone moderne de 0 à 100% en moins d''une heure. Avec ses 20000mAh, elle peut recharger un iPhone 15 plus de 4 fois. L''affichage LED indique le niveau de charge restant. Sa conception slim facilite le transport au quotidien.', 45.00, 55.00, 150, 4, 6, 'https://images.unsplash.com/photo-1609592806597-4e79de2e87e4?w=800', TRUE, FALSE);

-- =========================================
-- PRODUIT IMAGES supplémentaires
-- =========================================
INSERT INTO produit_images (id_produit, url, alt_text, ordre) VALUES
(1, 'https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=800', 'iPhone 15 Pro - Vue face', 1),
(1, 'https://images.unsplash.com/photo-1695048360303-6f14e26f13fe?w=800', 'iPhone 15 Pro - Vue arrière', 2),
(2, 'https://images.unsplash.com/photo-1610945415295-d9bbf067e59c?w=800', 'Galaxy S24 Ultra - Vue face', 1),
(6, 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=800', 'MacBook Pro - Vue ouverte', 1),
(11, 'https://images.unsplash.com/photo-1618366712010-f4ae9c647dcb?w=800', 'Sony WH-1000XM5 - Vue principale', 1);

-- =========================================
-- PRODUIT ATTRIBUTS (détails techniques)
-- =========================================
INSERT INTO produit_attributs (id_produit, nom_attribut, valeur_attribut) VALUES
-- iPhone 15 Pro
(1, 'Processeur', 'Apple A17 Pro (3nm)'),
(1, 'RAM', '8 Go'),
(1, 'Stockage', '256 Go'),
(1, 'Ecran', '6.1" Super Retina XDR OLED 120Hz'),
(1, 'Batterie', '3274 mAh'),
(1, 'Appareil photo', '48MP + 12MP + 12MP'),
(1, 'Système d''exploitation', 'iOS 17'),
(1, 'Réseau', '5G'),
(1, 'Coloris', 'Titane naturel, Titane noir, Titane blanc, Titane bleu'),

-- Samsung Galaxy S24 Ultra
(2, 'Processeur', 'Snapdragon 8 Gen 3'),
(2, 'RAM', '12 Go'),
(2, 'Stockage', '256 Go'),
(2, 'Ecran', '6.8" Dynamic AMOLED 2X 120Hz'),
(2, 'Batterie', '5000 mAh'),
(2, 'Appareil photo', '200MP + 12MP + 10MP + 50MP'),
(2, 'Système d''exploitation', 'Android 14 One UI 6.1'),
(2, 'Réseau', '5G'),
(2, 'Stylet', 'S Pen intégré'),

-- Xiaomi 14 Pro
(3, 'Processeur', 'Snapdragon 8 Gen 3'),
(3, 'RAM', '12 Go'),
(3, 'Stockage', '256 Go'),
(3, 'Ecran', '6.73" AMOLED WQHD+ 120Hz'),
(3, 'Batterie', '4880 mAh'),
(3, 'Appareil photo', '50MP Leica + 50MP + 50MP'),
(3, 'Charge', '120W HyperCharge filaire, 50W sans fil'),
(3, 'Réseau', '5G'),

-- Samsung Galaxy A55
(4, 'Processeur', 'Samsung Exynos 1480'),
(4, 'RAM', '8 Go'),
(4, 'Stockage', '128 Go'),
(4, 'Ecran', '6.6" Super AMOLED FHD+ 120Hz'),
(4, 'Batterie', '5000 mAh'),
(4, 'Appareil photo', '50MP OIS + 12MP + 5MP'),
(4, 'Résistance', 'IP67'),

-- iPhone 15
(5, 'Processeur', 'Apple A16 Bionic'),
(5, 'RAM', '6 Go'),
(5, 'Stockage', '128 Go'),
(5, 'Ecran', '6.1" Super Retina XDR OLED'),
(5, 'Batterie', '3349 mAh'),
(5, 'Connecteur', 'USB-C'),
(5, 'Dynamic Island', 'Oui'),

-- MacBook Pro 14" M3 Pro
(6, 'Processeur', 'Apple M3 Pro (11 coeurs CPU, 14 coeurs GPU)'),
(6, 'RAM', '18 Go RAM unifiée'),
(6, 'Stockage', '512 Go SSD NVMe'),
(6, 'Ecran', '14.2" Liquid Retina XDR 3024x1964 120Hz'),
(6, 'Autonomie', '18 heures'),
(6, 'Ports', '3x Thunderbolt 4, HDMI, SD, MagSafe 3'),
(6, 'Poids', '1.61 kg'),

-- Dell XPS 15
(7, 'Processeur', 'Intel Core i9-13900H'),
(7, 'RAM', '32 Go DDR5'),
(7, 'Stockage', '1 To SSD NVMe'),
(7, 'Ecran', '15.6" OLED 3.5K 60Hz 100% DCI-P3'),
(7, 'Carte graphique', 'NVIDIA GeForce RTX 4070'),
(7, 'Autonomie', '13 heures'),
(7, 'Poids', '1.86 kg'),

-- MacBook Air M2
(8, 'Processeur', 'Apple M2 (8 coeurs CPU, 10 coeurs GPU)'),
(8, 'RAM', '16 Go RAM unifiée'),
(8, 'Stockage', '512 Go SSD'),
(8, 'Ecran', '13.6" Liquid Retina 2560x1664'),
(8, 'Autonomie', '18 heures'),
(8, 'Ventilation', 'Passif (sans ventilateur)'),
(8, 'Poids', '1.24 kg'),

-- Sony WH-1000XM5
(11, 'Type', 'Casque supra-auriculaire'),
(11, 'Réduction de bruit', 'ANC Integrated Processor V1'),
(11, 'Autonomie', '30 heures avec ANC'),
(11, 'Codec audio', 'LDAC, aptX HD, AAC, SBC'),
(11, 'Haut-parleurs', '30mm dynamic driver custom'),
(11, 'Pliable', 'Non'),
(11, 'Poids', '250g'),

-- AirPods Pro 2
(12, 'Type', 'Ecouteurs intra-auriculaires'),
(12, 'Puce', 'Apple H2'),
(12, 'ANC', 'Active Noise Cancellation adaptatif'),
(12, 'Autonomie', '6h (30h avec boîtier)'),
(12, 'Résistance', 'IPX4 (écouteurs et boîtier)'),
(12, 'Charge boîtier', 'MagSafe, Lightning, Qi'),

-- Logitech MX Master 3S
(15, 'Capteur', 'Darkfield 8000 DPI'),
(15, 'Connectivité', 'Bluetooth, USB Logi Bolt'),
(15, 'Autonomie', '70 jours'),
(15, 'Compatibilité', 'Windows, macOS, Linux'),
(15, 'Boutons', '7 boutons programmables'),
(15, 'Roulette', 'MagSpeed électromagnétique');

-- =========================================
-- CLIENTS (10 fictifs)
-- =========================================
-- Note: mot_de_passe_hash correspond à "Password123!" haché avec bcrypt
INSERT INTO clients (nom, prenom, email, mot_de_passe_hash, telephone, date_naissance, est_actif) VALUES
('Martin', 'Sophie', 'sophie.martin@email.fr', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewK3OlFbCjnHRnFy', '06 12 34 56 78', '1990-04-15', TRUE),
('Dubois', 'Thomas', 'thomas.dubois@email.fr', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewK3OlFbCjnHRnFy', '06 98 76 54 32', '1985-08-22', TRUE),
('Bernard', 'Emma', 'emma.bernard@email.fr', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewK3OlFbCjnHRnFy', '07 11 22 33 44', '1995-01-10', TRUE),
('Petit', 'Lucas', 'lucas.petit@email.fr', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewK3OlFbCjnHRnFy', '06 55 44 33 22', '1992-11-30', TRUE),
('Robert', 'Camille', 'camille.robert@email.fr', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewK3OlFbCjnHRnFy', '07 66 77 88 99', '1988-06-05', TRUE),
('Richard', 'Antoine', 'antoine.richard@email.fr', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewK3OlFbCjnHRnFy', '06 14 25 36 47', '1998-03-18', TRUE),
('Simon', 'Julie', 'julie.simon@email.fr', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewK3OlFbCjnHRnFy', '07 58 69 70 81', '1993-09-25', TRUE),
('Laurent', 'Nicolas', 'nicolas.laurent@email.fr', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewK3OlFbCjnHRnFy', '06 32 43 54 65', '1987-12-08', TRUE),
('Moreau', 'Léa', 'lea.moreau@email.fr', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewK3OlFbCjnHRnFy', '07 76 87 98 09', '2000-07-14', TRUE),
('Lefebvre', 'Maxime', 'maxime.lefebvre@email.fr', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewK3OlFbCjnHRnFy', '06 41 52 63 74', '1991-02-28', TRUE);

-- =========================================
-- ADRESSES
-- =========================================
INSERT INTO adresses (id_client, type_adresse, rue, complement, ville, code_postal, pays, est_defaut) VALUES
(1, 'livraison', '12 Rue de la Paix', 'Apt 4B', 'Paris', '75001', 'France', TRUE),
(1, 'facturation', '12 Rue de la Paix', 'Apt 4B', 'Paris', '75001', 'France', FALSE),
(2, 'livraison', '5 Avenue des Fleurs', NULL, 'Lyon', '69001', 'France', TRUE),
(3, 'livraison', '23 Boulevard Haussmann', 'Bât C', 'Paris', '75009', 'France', TRUE),
(4, 'livraison', '8 Rue Victor Hugo', NULL, 'Marseille', '13001', 'France', TRUE),
(5, 'livraison', '17 Allée des Roses', NULL, 'Toulouse', '31000', 'France', TRUE),
(6, 'livraison', '3 Rue de Bretagne', 'Rez-de-chaussée', 'Nantes', '44000', 'France', TRUE),
(7, 'livraison', '45 Rue du Commerce', NULL, 'Bordeaux', '33000', 'France', TRUE),
(8, 'livraison', '11 Impasse des Lilas', 'Villa 2', 'Lille', '59000', 'France', TRUE),
(9, 'livraison', '29 Rue de la République', NULL, 'Strasbourg', '67000', 'France', TRUE),
(10, 'livraison', '7 Chemin des Vignes', NULL, 'Nice', '06000', 'France', TRUE);

-- =========================================
-- COMMANDES (15)
-- =========================================
INSERT INTO commandes (id_client, id_adresse_livraison, statut, montant_sous_total, montant_livraison, montant_total, mode_paiement, note_client) VALUES
(1, 1, 'livree', 1598.00, 0.00, 1598.00, 'carte_bancaire', NULL),
(2, 3, 'livree', 2299.00, 0.00, 2299.00, 'carte_bancaire', 'Livraison en matinée si possible'),
(3, 4, 'expediee', 379.00, 5.99, 384.99, 'paypal', NULL),
(4, 5, 'confirmee', 1299.00, 0.00, 1299.00, 'carte_bancaire', NULL),
(5, 6, 'livree', 438.00, 0.00, 438.00, 'carte_bancaire', NULL),
(6, 7, 'livree', 549.00, 5.99, 554.99, 'carte_bancaire', 'Cadeau, ne pas mettre le prix'),
(7, 8, 'en_attente', 2499.00, 0.00, 2499.00, 'virement', NULL),
(8, 9, 'livree', 879.00, 0.00, 879.00, 'carte_bancaire', NULL),
(9, 10, 'confirmee', 169.00, 5.99, 174.99, 'paypal', NULL),
(10, 11, 'livree', 1499.00, 0.00, 1499.00, 'carte_bancaire', NULL),
(1, 1, 'livree', 299.00, 0.00, 299.00, 'carte_bancaire', NULL),
(2, 3, 'expediee', 999.00, 0.00, 999.00, 'carte_bancaire', NULL),
(3, 4, 'livree', 109.00, 5.99, 114.99, 'paypal', NULL),
(4, 5, 'annulee', 1399.00, 0.00, 1399.00, 'carte_bancaire', 'Annulation client'),
(5, 6, 'livree', 319.00, 0.00, 319.00, 'carte_bancaire', NULL);

-- =========================================
-- LIGNES COMMANDE
-- =========================================
INSERT INTO lignes_commande (id_commande, id_produit, quantite, prix_unitaire, sous_total) VALUES
(1, 5, 1, 969.00, 969.00),   -- iPhone 15
(1, 15, 1, 109.00, 109.00),  -- MX Master 3S
(1, 12, 1, 299.00, 299.00),  -- AirPods Pro
(1, 19, 1, 59.00, 59.00),    -- AirTag
(2, 6, 1, 2299.00, 2299.00), -- MacBook Pro M3
(3, 11, 1, 379.00, 379.00),  -- Sony WH-1000XM5
(4, 1, 1, 1299.00, 1299.00), -- iPhone 15 Pro
(5, 16, 1, 129.00, 129.00),  -- MX Keys S
(5, 15, 1, 109.00, 109.00),  -- MX Master 3S
(5, 19, 1, 89.00, 89.00),    -- Webcam C920
(6, 4, 1, 549.00, 549.00),   -- Galaxy A55
(7, 7, 1, 2499.00, 2499.00), -- Dell XPS 15
(8, 3, 1, 999.00, 999.00),   -- Xiaomi 14 Pro (prix hypothétique)
(8, 15, 1, 109.00, 109.00),  -- MX Master 3S
(9, 21, 1, 45.00, 45.00),    -- Xiaomi Power Bank  
(9, 17, 1, 59.00, 59.00),    -- Apple Chargeur
(9, 18, 1, 49.00, 49.00),    -- Samsung Chargeur
(10, 8, 1, 1499.00, 1499.00),-- MacBook Air M2
(11, 12, 1, 299.00, 299.00), -- AirPods Pro
(12, 3, 1, 999.00, 999.00),  -- Xiaomi 14 Pro
(13, 15, 1, 109.00, 109.00), -- MX Master 3S
(14, 2, 1, 1399.00, 1399.00),-- Galaxy S24 Ultra
(15, 13, 1, 319.00, 319.00); -- Sony WF-1000XM5

-- =========================================
-- AVIS (30 répartis)
-- =========================================
INSERT INTO avis (id_client, id_produit, note, titre, commentaire, est_verifie) VALUES
(1, 5, 5, 'Parfait', 'Mon iPhone 15 est excellent. L''USB-C change vraiment la vie et les photos sont bluffantes.', TRUE),
(2, 6, 5, 'MacBook Pro de rêve', 'La puce M3 Pro est une bête de performance. La batterie tient vraiment 18h. Investissement justifié.', TRUE),
(3, 11, 5, 'Meilleur casque du marché', 'La réduction de bruit est absolument incroyable. En avion, le silence est total. Son excellent.', TRUE),
(4, 1, 4, 'Très bon smartphone', 'L''iPhone 15 Pro est superbe mais le prix reste élevé. Les photos de nuit sont époustouflantes.', TRUE),
(5, 15, 5, 'Souris parfaite pour le bureau', 'La roulette MagSpeed est addictive. Après 3 ans sur MX Master 3, je passe à la 3S. Le silence est apprécié.', TRUE),
(6, 4, 4, 'Bon rapport qualité prix', 'Le Galaxy A55 offre beaucoup pour son prix. L''écran est superbe, les photos correctes. Recommandé.', TRUE),
(7, 7, 5, 'Laptop professionnel exceptionnel', 'Le Dell XPS 15 avec OLED est magnifique. Idéal pour la retouche photo et la vidéo. Construction top.', FALSE),
(8, 3, 5, 'Xiaomi a encore frappé', 'Le Xiaomi 14 Pro avec Leica est une bombe. Photos pro, charge ultra-rapide. Beaucoup mieux que prévu.', TRUE),
(9, 17, 4, 'Chargeur compact efficace', 'Le chargeur Apple 30W est petit et charge vite. Un peu cher pour ce que c''est mais qualité Apple.', TRUE),
(10, 8, 5, 'MacBook Air M2 parfait', 'Silencieux, léger, puissant. La combinaison parfaite pour le nomadisme. L''écran est superbe.', TRUE),
(1, 12, 5, 'AirPods Pro 2 indispensables', 'L''ANC est incroyable, la qualité sonore très bonne. L''audio spatial en film est immersif. Top produit.', TRUE),
(2, 2, 4, 'Flagship Samsung impressionnant', 'Le S24 Ultra est une bête. Le zoom 200MP bluffant, le S Pen utile. Un peu lourd mais complet.', TRUE),
(3, 16, 5, 'Clavier de rêve', 'Le MX Keys S est le meilleur clavier que j''ai utilisé. Frappe silencieuse et confortable. Parfait.', TRUE),
(4, 19, 4, 'AirTag bien pratique', 'Pack de 4 à bon prix. Localisation précise avec Precision Finding. Batterie longue durée.', FALSE),
(5, 13, 4, 'Très bons écouteurs Sony', 'Les WF-1000XM5 sont excellents. ANC efficace, son de qualité. Un cran en dessous des WH mais plus compacts.', TRUE),
(6, 18, 3, 'Chargeur correct', 'Le chargeur Samsung 65W fait le boulot mais le câble inclus est un peu court. Prix raisonnable.', TRUE),
(7, 20, 4, 'Bonne webcam pour son prix', 'La C920 est la référence entrée/milieu de gamme. Image correcte en Full HD, bon micro intégré.', TRUE),
(8, 1, 5, 'Titanium magnifique', 'Le titane donne un feeling premium inégalé. Camera pro redoutable. A17 Pro très rapide.', TRUE),
(9, 15, 4, 'Excellente souris', 'La MX Master 3S est parfaite. Seul bémol: les doigts glissent un peu sur le côté.', FALSE),
(10, 11, 4, 'Très bon casque', 'Sony WH-1000XM5 excellent pour les trajets. Confort longue durée parfait. Son équilibré.', TRUE),
(1, 6, 5, 'MacBook Pro M3 : la perfection', 'Deuxième MacBook Pro, passage de M1 Pro. Énorme gain en vitesse GPU. Productivité maximale.', TRUE),
(2, 8, 5, 'Meilleur ultrabook du marché', 'Pour un usage quotidien mixte pro/perso, le MacBook Air M2 est imbattable. Rapport perf/autonomie top.', TRUE),
(3, 14, 4, 'Galaxy Buds 3 Pro très bons', 'Design original, ANC efficace, intégration Samsung parfaite. Compatible Galaxy AI impressionnant.', FALSE),
(4, 10, 4, 'Xiaomi Book Pro convaincant', 'L''écran OLED du Xiaomi Book Pro est éblouissant. Intel Ultra 7 rapide. Rapport qualité prix excellent.', TRUE),
(5, 21, 5, 'Meilleure batterie externe', 'Xiaomi Power Bank 20000mAh et 33W: le parfait compagnon de voyage. Charge rapide et grande capa.', TRUE),
(6, 3, 5, 'Xiaomi 14 Pro imbattable', 'Pour ce prix, les specs sont folles. Leica camera, charge 120W, écran OLED... Apple devrait s''inquiéter.', TRUE),
(7, 5, 4, 'iPhone 15 solide', 'Le passage USB-C était attendu. Dynamic Island efficace. iOS très fluide. Photos excellentes.', TRUE),
(8, 2, 5, 'S24 Ultra : le meilleur Android', 'Samsung a tout réussi avec le S24 Ultra. S Pen, IA Galaxy, zoom 200MP... Difficile de trouver mieux.', TRUE),
(9, 4, 5, 'Galaxy A55 : rapport qualité prix imbattable', 'Pour 549€, ce smartphone offre tout ce qu''on peut vouloir. Ecran superbe, batterie solide, photos bonnes.', TRUE),
(10, 12, 4, 'AirPods Pro 2 excellent', 'Son de qualité, ANC très efficace. La transparence adaptative est bien pensée. Autonomie correcte.', TRUE);

-- =========================================
-- PANIERS
-- =========================================
INSERT INTO panier (id_client) VALUES (1), (3), (5), (7), (9);

INSERT INTO panier_items (id_panier, id_produit, quantite) VALUES
(1, 2, 1),   -- Sophie: Galaxy S24 Ultra
(1, 16, 1),  -- Sophie: MX Keys S
(2, 6, 1),   -- Emma: MacBook Pro M3
(3, 11, 1),  -- Camille: Sony WH-1000XM5
(4, 7, 1),   -- Julie: Dell XPS 15
(4, 15, 1),  -- Julie: MX Master 3S
(5, 9, 1),   -- Léa: Dell Inspiron
(5, 21, 2);  -- Léa: 2x Power Bank

-- =========================================
-- WISHLIST
-- =========================================
INSERT INTO wishlist (id_client, id_produit) VALUES
(1, 6),   -- Sophie veut MacBook Pro
(1, 11),  -- Sophie veut Sony WH-1000XM5
(2, 1),   -- Thomas veut iPhone 15 Pro
(3, 2),   -- Emma veut Galaxy S24 Ultra
(4, 8),   -- Lucas veut MacBook Air M2
(5, 12),  -- Camille veut AirPods Pro
(6, 7),   -- Antoine veut Dell XPS 15
(7, 3),   -- Julie veut Xiaomi 14 Pro
(8, 11),  -- Nicolas veut Sony WH-1000XM5
(10, 1);  -- Maxime veut iPhone 15 Pro

-- =========================================
-- CODES PROMO (5)
-- =========================================
INSERT INTO codes_promo (code, type_reduction, valeur, montant_minimum, date_debut, date_fin, usage_maximum, usage_actuel, est_actif) VALUES
('BIENVENUE10', 'pourcentage', 10.00, 50.00, '2024-01-01', '2025-12-31', 1000, 142, TRUE),
('NEXTECH20', 'pourcentage', 20.00, 200.00, '2024-06-01', '2024-12-31', 500, 87, FALSE),
('LIVRAISON', 'montant_fixe', 5.99, 0.00, '2024-01-01', '2025-12-31', NULL, 310, TRUE),
('SOLDES50', 'montant_fixe', 50.00, 500.00, '2024-07-01', '2024-07-31', 200, 200, FALSE),
('FIDELITE15', 'pourcentage', 15.00, 100.00, '2024-01-01', '2025-06-30', 300, 56, TRUE);

-- =========================================
-- HISTORIQUE PRIX
-- =========================================
INSERT INTO historique_prix (id_produit, ancien_prix, nouveau_prix, changed_at) VALUES
(1, 1399.00, 1299.00, '2024-03-15 10:00:00'),
(2, 1499.00, 1399.00, '2024-02-20 14:30:00'),
(6, 2499.00, 2299.00, '2024-04-01 09:00:00'),
(7, 2699.00, 2499.00, '2024-03-01 11:00:00'),
(11, 419.00, 379.00, '2024-05-10 16:00:00'),
(3, 1099.00, 999.00, '2024-06-01 08:00:00');
