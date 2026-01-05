LOGIN=ndelhota

up:	checkenv
	@mkdir -p /home/$(LOGIN)/data
	@mkdir -p /home/$(LOGIN)/data/mariadb
	@mkdir -p /home/$(LOGIN)/data/wordpress
	@mkdir -p /home/$(LOGIN)/data/nginx
	@docker compose -f ./srcs/docker-compose.yml up -d 

checkenv:
	@bash -c '\
	if [ ! -f ./srcs/.env ]; then \
		echo "error, cannot launch docker system without the .env file"; \
		exit 1; \
	fi; \
	set -a; \
	. ./srcs/.env; \
	set +a; \
	required=(DB_NAME DB_USER DB_PASS DB_ROOT_PASS DOMAIN_NAME WP_ADMIN_USER WP_ADMIN_PASS WP_ADMIN_MAIL WP_FIRST_USER WP_FIRST_PASS WP_FIRST_MAIL) \
	missing=0; \
	for var in "$${required[@]}"; do \
		if [ -z  "$${!var}" ]; then \
			echo "$$var" is missing or undefined in the .env; \
			missing=1; \
		fi; \
	done; \
	if [ $$missing -eq 1 ]; then \
		exit 1; \
	fi'

down:
	@docker compose -f ./srcs/docker-compose.yml down 

clean:
	@if [ "$$(whoami)" != root ]; then \
		echo "make clean and make fclean need to be im superuser(sudo) to be executed proprerly"; \
		exit 1; \
	fi
	@docker compose -f ./srcs/docker-compose.yml down -v
	@rm -rf /home/$(LOGIN)/data/mariadb
	@rm -rf /home/$(LOGIN)/data/wordpress
	@rm -rf /home/$(LOGIN)/data/nginx
	@rm -rf /home/$(LOGIN)/data

fclean: clean
	@docker image prune -af >/dev/null  
