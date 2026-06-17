-- 1) Créer la base (si elle n'existe pas)
CREATE DATABASE IF NOT EXISTS Caisse
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_general_ci;

-- 2) Utiliser la base
USE Caisse;

-- 3) Créer la table produits
CREATE TABLE IF NOT EXISTS produits (
  idProduits INT UNSIGNED NOT NULL AUTO_INCREMENT,
  designation VARCHAR(150) NOT NULL,
  prix DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  qteStock INT UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (idProduits) 
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 4) Créer la table caisse
CREATE TABLE IF NOT EXISTS caisse (
    idCaisse INT UNSIGNED NOT NULL AUTO_INCREMENT,
    numero VARCHAR(150) NOT NULL,
    PRIMARY KEY (idCaisse)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci; -- CORRIGÉ : Harmonisation de la collation

-- 5) Créer la table achat
CREATE TABLE IF NOT EXISTS achat (
  idAchat INT UNSIGNED NOT NULL AUTO_INCREMENT,
  idProduit INT UNSIGNED NOT NULL,
  idCaisse INT UNSIGNED NOT NULL,
  montant DECIMAL(10,2) NOT NULL,
  created_at DATETIME NULL,
  updated_at DATETIME NULL,
  PRIMARY KEY (idAchat), 
  FOREIGN KEY (idProduit) REFERENCES produits(idProduits) ON DELETE CASCADE,
  FOREIGN KEY (idCaisse) REFERENCES caisse(idCaisse) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

USE Caisse;

-- 1) Insertion des 5 produits
INSERT INTO produits (designation, prix, qteStock) VALUES
('Café ', 14.99, 50),
('Biscuits', 2.50, 120),
('Bouteille d''eau', 0.65, 300),
('savon liquide', 8.90, 45),
('Chocolat', 1.95, 85);

-- 2) Insertion des 2 caisses
INSERT INTO caisse (numero) VALUES
('Caisse Centrale - 01'),
('Caisse Rapide - 02');