#!/bin/bash

echo "Refreshing the server..."

dnf update 
dnf upgrade -y

echo "Installing the web tools..."

dnf install httpd -y
dnf install unzip -y

echo "Download and coping the archives of aplication..."

cd /tmp
wget  https://github.com/denilsonbonatti/linux-site-dio/archive/refs/heads/main.zip
unzip main.zip
cd linux-site-dio-main
cp -R * /var/www/html/
