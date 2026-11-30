#!/bin/bash

set -e

# Instalação do Nginx e Git
dnf install -y nginx git

# Download da aplicação WebGL Globe
git clone --depth 1 https://github.com/cloudacademy/webgl-globe.git /tmp/webgl-globe

# Copia os arquivos da aplicação para o diretório do Nginx
cp -r /tmp/webgl-globe/src/. /usr/share/nginx/html/

# Remove os arquivos temporários
rm -rf /tmp/webgl-globe

# Habilitação e inicialização do Nginx
systemctl enable --now nginx