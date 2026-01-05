FROM debian:bookworm

RUN apt update -y && apt upgrade -y && apt install -y curl php-fpm php-mysqli netcat-openbsd

#classic creation + change ownership
RUN mkdir -p /run/php && chown www-data:www-data /run/php

COPY ./conf/www.conf /etc/php/8.2/fpm/pool.d

#good practice no real effect for this expose
EXPOSE 9000

COPY ./tools/entrypoint.sh ./


RUN chmod +x ./entrypoint.sh

ENTRYPOINT ["./entrypoint.sh"]

CMD ["php-fpm8.2", "-F"]

