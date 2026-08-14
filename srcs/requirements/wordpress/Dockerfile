FROM debian:bookworm

# Installina php8.2 w php8.2-fpm
RUN apt-get update -y && apt-get upgrade -y && \
    apt-get install -y wget php8.2 php8.2-fpm php8.2-mysql mariadb-client

RUN wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
    chmod +x wp-cli.phar && \
    mv wp-cli.phar /usr/local/bin/wp

# Chemin jdid dyal PHP 8.2 f Debian Bookworm
COPY conf/www.conf /etc/php/8.2/fpm/pool.d/www.conf
COPY tools/wp_script.sh /wp_script.sh

RUN chmod +x /wp_script.sh
RUN mkdir -p /var/www/wordpress && chown -R www-data:www-data /var/www/wordpress

WORKDIR /var/www/wordpress

ENTRYPOINT ["/wp_script.sh"]