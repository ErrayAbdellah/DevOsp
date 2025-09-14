#!/bin/bash


echo "==> DÉBUT DU PROVISIONING DU SERVEUR DE BASE DE DONNÉES..."

echo "--> Mise à jour des paquets système..."
sudo dnf update -y

echo "--> Installation du serveur MySQL 8.0..."
sudo dnf install -y mysql-server

echo "--> Démarrage et activation du service MySQL..."
sudo systemctl start mysqld
sudo systemctl enable mysqld


DB_ROOT_PASSWORD='root'

echo "--> Configuration du mot de passe root et des accès distants..."

sudo mysql -u root <<EOF
ALTER USER 'root'@'localhost' IDENTIFIED BY '${DB_ROOT_PASSWORD}';
CREATE USER IF NOT EXISTS 'root'@'%' IDENTIFIED BY '${DB_ROOT_PASSWORD}';
GRANT ALL PRIVILEGES ON *.* TO 'root'@'%' WITH GRANT OPTION;
FLUSH PRIVILEGES;
EOF

echo "--> Exécution du script de création de la table (create-table.sql)..."
sudo mysql -u root -p"${DB_ROOT_PASSWORD}" < /vagrant/database/create-table.sql

echo "--> Exécution du script d'insertion des données (insert-demo-data.sql)..."
sudo mysql -u root -p"${DB_ROOT_PASSWORD}" < /vagrant/database/insert-demo-data.sql

echo "==> PROVISIONING DU SERVEUR DE BASE DE DONNÉES TERMINÉ!"