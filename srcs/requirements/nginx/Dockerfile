FROM debian:bookworm

RUN apt update -y && apt upgrade -y && apt -y install nginx openssl

RUN mkdir -p /etc/nginx/ssl

EXPOSE 443

RUN mkdir -p /var/run/nginx

COPY ./tools/entrypoint.sh .
RUN chmod +x entrypoint.sh
COPY ./conf/nginx.conf /etc/nginx/conf.d

ENTRYPOINT ["./entrypoint.sh"]

CMD ["nginx", "-g", "daemon off;"]
