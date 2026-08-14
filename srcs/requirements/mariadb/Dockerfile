# Kan-bdaaw b image khawya dyal Debian
FROM debian:bookworm

# Kan-djiro mise à jour w kan-installiw MariaDB
RUN apt-get update -y && apt-get upgrade -y && \
    apt-get install mariadb-server -y

# Kan-copiw l'configuration w l'script dyalna mn l'VM l l'container
COPY conf/50-server.cnf /etc/mysql/mariadb.conf.d/50-server.cnf
COPY tools/mariadb.sh /mariadb.sh

# Kan-3tiw l'7e9 l l'script bach y-t-executa (executable)
RUN chmod +x /mariadb.sh

# L'commande li ghadi tkhdem mli l'container y-lanci
ENTRYPOINT ["/mariadb.sh"]