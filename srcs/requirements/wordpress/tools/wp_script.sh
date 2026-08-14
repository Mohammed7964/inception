#!/bin/bash

sleep 15

if [ ! -f /var/www/wordpress/wp-config.php ]; then
    cd /var/www/wordpress

    wp core download --allow-root

    wp config create --dbname=$MYSQL_DATABASE --dbuser=$MYSQL_USER --dbpass=$MYSQL_PASSWORD --dbhost=mariadb:3306 --allow-root

    wp core install --url=$DOMAIN_NAME --title="Inception" --admin_user=$WP_ADMIN_USER --admin_password=$WP_ADMIN_PASSWORD --admin_email=$WP_ADMIN_EMAIL --allow-root

    wp user create $WP_USER $WP_USER_EMAIL --role=author --user_pass=$WP_USER_PASSWORD --allow-root
fi

mkdir -p /run/php

# Hna fin bedelna l'commande l php-fpm8.2
exec php-fpm8.2 -F