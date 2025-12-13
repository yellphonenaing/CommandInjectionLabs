FROM debian:12

ENV DEBIAN_FRONTEND=noninteractive

RUN apt update && apt install -y \
    apache2 \
    mariadb-server \
    php \
    libapache2-mod-php \
    php-mysqli \
    php-pdo \
    php-mysql \
    php-cli \
    php-curl \
    php-gd \
    php-zip \
    php-xml \
    iputils-ping \
    curl \
    && apt clean


RUN a2enmod php* rewrite

COPY init.sql /init.sql

COPY start.sh /start.sh
RUN chmod +x /start.sh

RUN mkdir -p /tmp/mysql_files && chmod 777 /tmp/mysql_files
COPY mysql_secure.cnf /etc/mysql/conf.d/mysql_secure.cnf

RUN rm -rf /var/www/html/
COPY ./src/ /var/www/html

COPY flag.txt /etc/flag.txt


EXPOSE 80

CMD ["/start.sh"]
