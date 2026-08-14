FROM debian:bookworm

RUN apt-get update -y && apt-get upgrade -y && \
    apt-get install nginx openssl -y

RUN mkdir -p /etc/nginx/ssl

# Kan-copiw l'conf w l'script
COPY conf/nginx.conf /etc/nginx/sites-available/default
COPY tools/nginx.sh /nginx.sh

# Kan-3tiw l'7e9 l l'script bach y-t-executa
RUN chmod +x /nginx.sh

ENTRYPOINT ["/nginx.sh"]