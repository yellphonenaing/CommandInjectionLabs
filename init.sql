CREATE DATABASE IF NOT EXISTS commandinjection;

CREATE USER IF NOT EXISTS 'appuser'@'localhost' IDENTIFIED BY 'cmdlabpAss';

GRANT ALL PRIVILEGES ON commandinjection.* TO 'appuser'@'localhost';

FLUSH PRIVILEGES;
