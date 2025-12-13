#!/bin/bash

service mariadb start

if [ ! -f /root/mysql_root_password.txt ]; then
    ROOT_PASS=$(openssl rand -base64 32 | tr -d '\n')
    echo "$ROOT_PASS" > /root/mysql_root_password.txt
    chmod 600 /root/mysql_root_password.txt
    mysql -u root <<EOF
ALTER USER 'root'@'localhost' IDENTIFIED BY '${ROOT_PASS}';
FLUSH PRIVILEGES;
EOF
else
    ROOT_PASS=$(cat /root/mysql_root_password.txt)
fi

if [ ! -f /var/lib/mysql/.db_initialized ]; then
    mysql -u root -p"$ROOT_PASS" < /init.sql
    touch /var/lib/mysql/.db_initialized
fi

# Start Apache in the foreground
apachectl -D FOREGROUND
