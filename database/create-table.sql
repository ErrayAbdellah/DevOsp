-- Créer la base de données si elle n'existe pas
CREATE DATABASE IF NOT EXISTS demo_db;

-- Utiliser la base de données pour que les commandes suivantes s'appliquent dessus
USE demo_db;

-- Créer la table 'users' si elle n'existe pas déjà
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50),
    email VARCHAR(50),
    date_creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);