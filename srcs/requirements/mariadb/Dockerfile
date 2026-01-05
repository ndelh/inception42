FROM debian:bookworm
#install all the dependencies needed, gettexte base is here for environnement substitutions
RUN apt update -y && apt upgrade -y && apt install -y mariadb-server mariadb-client gettext-base

COPY ./conf/50-server.cnf /etc/mysql/mariadb.conf.d/50-server.cnf
#Expose is just a good practice here, doesnt produce any effect
EXPOSE 3306
#puting init with our params where its needed
RUN mkdir ./entrypoint-initdb.d
COPY ./conf/init.sql.template /entrypoint-initdb.d

#creating needed directory and transfering properites to user in charge of the build
RUN mkdir -p /run/mysqld && chown -R mysql:mysql /run/mysqld
#passing the script in the image, make it executable
COPY ./tools/entrypoint.sh ./
RUN chmod +x entrypoint.sh
ENTRYPOINT ["./entrypoint.sh"]
CMD ["mysqld"]
