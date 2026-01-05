#!/bin/bash
if [ ! -f /etc/nginx/ssl/certificate.key ]; then
	openssl req -x509 -nodes -out  /etc/nginx/ssl/certificate.crt -keyout /etc/nginx/ssl/certificate.key -subj "/C=FR/ST=NA/L=Angouleme/O=42/CN=${DOMAIN_NAME}"
fi
exec "$@"
