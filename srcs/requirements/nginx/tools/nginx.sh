#!/bin/bash

# Kan-checkiw wach l'certificat deja t-généra wla ba9i
if [ ! -f /etc/nginx/ssl/inception.crt ]; then
    echo "Nginx: Generation dyal SSL Certificate..."
    openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
        -keyout /etc/nginx/ssl/inception.key \
        -out /etc/nginx/ssl/inception.crt \
        -subj "/C=MA/ST=Khouribga/L=Khouribga/O=1337/OU=Inception/CN=$DOMAIN_NAME"
fi

echo "Nginx: Server ghadi y-demarri daba..."
# Kan-lanciw Nginx f l'premier plan
exec nginx -g "daemon off;"