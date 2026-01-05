#!/bin/bash

set -e
: "${DB_PASS:?missing atleatst a value in the env}"
: "${DB_NAME:?missing atleatst a value in the env}"
: "${DB_USER:?missing atleatst a value in the env}"
: "${DB_ROOT_PASS:?missing atleatst a value in the env}"

if [ -f /entrypoint-initdb.d/init.sql.template ]; then
	envsubst < /entrypoint-initdb.d/init.sql.template > /etc/mysql/init.sql
	rm /entrypoint-initdb.d/init.sql.template
fi

exec "$@"
