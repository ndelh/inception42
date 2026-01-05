#!/bin/bash

nb_attemps=0
nb_max_attemps=10

curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar

chmod +x wp-cli.phar

export wp="./wp-cli.phar"
wp_path="--path=/var/www/html"

while ! nc -z mariadb 3306; do
	nb_attempts=$((attempts+1))
	if [ "$nb_attempts" -ge "$nb_max_attemps" ]; then
		echo "wordpress couldnt connect to mariad, forcing wordpress exit"
		exit 1
	fi
	echo "mariadb is not ready"
	sleep 6
done
echo "maria db detected as ready"
$wp core download $wp_path --allow-root 
$wp config create $wp_path --dbname="$DB_NAME" --dbuser="$DB_USER" --dbpass="$DB_PASS" --dbhost=mariadb --allow-root
$wp core install $wp_path --url="$DOMAIN_NAME" --title="Ndelhota inception" --admin_user="$WP_ADMIN_USER" --admin_password="$WP_ADMIN_PASS" --admin_email="$WP_ADMIN_MAIL" --allow-root
$wp user create $wp_path "$WP_FIRST_USER" "$WP_FIRST_MAIL" --role='editor' --user_pass="$WP_FIRST_PASS" $wp_path --allow-root
$wp theme install $wp_path twentytwentytwo --allow-root 
$wp theme activate $wp_path twentytwentytwo --allow-root
touch /var/www/html/.initflag
exec "$@"
