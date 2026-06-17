-- 1) Créer la base
CREATE DATABASE IF NOT EXISTS caisse
CHARACTER SET utf8mb4
COLLATE utf8mb4_general_ci;

-- 2) Utiliser la base
USE caisse;

-- 1) Table produits (Le type doit être INTEGER PRIMARY KEY AUTOINCREMENT en SQLite)
CREATE TABLE IF NOT EXISTS produits (
    idProduits INTEGER PRIMARY KEY AUTOINCREMENT,
    designation VARCHAR(150) NOT NULL,
    description TEXT NULL,
    prix DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    qteStock INTEGER NOT NULL DEFAULT 0
);

-- 2) Table caisse
CREATE TABLE IF NOT EXISTS caisse (
    idCaisse INTEGER PRIMARY KEY AUTOINCREMENT,
    numero VARCHAR(150) NOT NULL
);

-- 3) Table achat
CREATE TABLE IF NOT EXISTS achat (
    idAchat INTEGER PRIMARY KEY AUTOINCREMENT,
    idProduit INTEGER NOT NULL,
    idCaisse INTEGER NOT NULL,
    montant DECIMAL(10,2) NOT NULL,
    created_at DATETIME NULL,
    updated_at DATETIME NULL,
    FOREIGN KEY (idProduit) REFERENCES produits(idProduits) ON DELETE CASCADE,
    FOREIGN KEY (idCaisse) REFERENCES caisse(idCaisse) ON DELETE CASCADE
);

-- 4) Insertion des produits
INSERT INTO produits (designation, description, prix, qteStock)
VALUES
('Stylo', 'Stylo bleu', 1500.00, 100),
('Cahier', 'Cahier 200 pages', 5000.00, 50),
('Crayon', 'Crayon HB', 800.00, 200),
('biscuit', 'Biscuit au chocolat', 2000.00, 150),
('feutre', 'Feutre rouge', 1200.00, 80);

-- 5) Insertion des caisses
INSERT INTO caisse (numero)
VALUES
('CAISSE-01'),
('CAISSE-02');