#!/bin/bash

# Kan-checkiw wach l'base de données deja kayna (wach l'dossier dyalha kayn)
if [ ! -d "/var/lib/mysql/${MYSQL_DATABASE}" ]; then
    echo "MariaDB: Initialisation de la base de données..."
    
    # Kan-demarriw l'service b lkhef bach n9dro n-configuriwh
    service mariadb start 
    sleep 10

    # Kan-creyiw l'base de données w l'utilisateur b les variables li jbnahom mn .env
    mysql -u root -e "CREATE DATABASE IF NOT EXISTS \`${MYSQL_DATABASE}\`;"
    mysql -u root -e "CREATE USER IF NOT EXISTS \`${MYSQL_USER}\`@'localhost' IDENTIFIED BY '${MYSQL_PASSWORD}';"
    mysql -u root -e "GRANT ALL PRIVILEGES ON \`${MYSQL_DATABASE}\`.* TO \`${MYSQL_USER}\`@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';"
    mysql -u root -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '${MYSQL_ROOT_PASSWORD}';"
    mysql -u root -e "FLUSH PRIVILEGES;"

    # Kan-tfew l'service li ch3elna f lwel (daba 7it derna mot de passe l root, khassna n-passiwha b -p)
    mysqladmin -u root -p$MYSQL_ROOT_PASSWORD shutdown
else
    echo "MariaDB: La base de données existe déjà. Démarrage normal..."
fi

# Kan-lanciw MariaDB f l'premier plan (foreground) bach l'container may-tffach
exec mysqld_safe