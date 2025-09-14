

echo "==> DÉBUT DU PROVISIONING DU SERVEUR WEB..."

echo "--> Mise à jour des paquets système..."
sudo apt-get update -y

echo "--> Installation de Nginx et Git..."
sudo apt-get install -y nginx git

GIT_REPO="https://github.com/ErrayAbdellah/Host-Scrum-Board.git"
DEST_FOLDER="/var/www/html"
TEMP_FOLDER="/tmp/website_temp"

echo "--> Clonage du site web depuis GitHub..."
rm -rf $TEMP_FOLDER

git clone $GIT_REPO $TEMP_FOLDER

echo "--> Déploiement du site web dans $DEST_FOLDER"
sudo rm -rf $DEST_FOLDER/*

sudo cp -r $TEMP_FOLDER/* $DEST_FOLDER/

echo "--> Démarrage et activation du service Nginx..."
sudo systemctl start nginx
sudo systemctl enable nginx

echo "==> PROVISIONING DU SERVEUR WEB TERMINÉ!"