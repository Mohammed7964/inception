# Smyt l'fichier docker-compose dyalna
COMPOSE_FILE = srcs/docker-compose.yml

# La commande 'all' wla 'make' bo7dha ghadi tbni w t-lancer l'containers
all: up

# Kat-creer les images w kat-demarri les containers f l'arriere-plan (-d)
up:
	docker-compose -f $(COMPOSE_FILE) up -d --build

# Kat-7bess les containers w kat-msse7hom homa w les réseaux
down:
	docker-compose -f $(COMPOSE_FILE) down

# Kat-msse7 les containers w kat-zid tmsse7 7ta les volumes (l'blassa fin mkhebya l'data)
clean:
	docker-compose -f $(COMPOSE_FILE) down -v

# Kat-msse7 KOOOOOLCHI (containers, réseaux, volumes, w les images li t-creyaw) - katn9i systeme
fclean: clean
	docker system prune -af

# Kat-3awed t-lancer kolchi men jdid
re: fclean all
