#!/bin/bash

###############################################################
# Archivo.......: userdata.sh.tpl
# Módulo........: web
# Proyecto......: Terraform MEAN Stack
# Autor.........: Carlos Hiram Culebro Mendez, Hugo Eloy Vargas Escorcia, Martin Ramirez Aboytes, Elizabeth Angulo Pizan
# Curso.........: Maestría en DevOps - Herramientas DevOps - Ejercicio Grupal
# Última actualización:
#   Julio 2026
###############################################################

###############################################################
# Configuración inicial
###############################################################

set -euo pipefail

exec > >(tee -a /var/log/terraform-web-install.log)
exec 2>&1

echo "==============================================="
echo "Terraform MEAN Stack"
echo "Inicio de configuración"
echo "Fecha: $(date)"
echo "==============================================="

###############################################################
# Actualizar Ubuntu
###############################################################

export DEBIAN_FRONTEND=noninteractive

apt-get update -y

apt-get upgrade -y

apt-get install -y \
    curl \
    wget \
    unzip \
    ca-certificates \
    gnupg \
    software-properties-common

echo "==============================================="
echo "Etapa 1 completada correctamente."
echo "Sistema operativo preparado."
echo "==============================================="
###############################################################
# Etapa 2 - Instalación de Node.js y Nginx
###############################################################

echo "==============================================="
echo "Etapa 2 - Instalación de Node.js y Nginx"
echo "==============================================="

###############################################################
# Repositorio oficial de Node.js (NodeSource)
###############################################################

curl -fsSL https://deb.nodesource.com/setup_20.x | bash -

###############################################################
# Instalar Node.js
###############################################################

apt-get install -y nodejs

echo "Versión de Node.js:"
node --version

echo "Versión de npm:"
npm --version

###############################################################
# Instalar Nginx
###############################################################

apt-get install -y nginx

###############################################################
# Habilitar e iniciar Nginx
###############################################################

systemctl enable nginx

systemctl start nginx

systemctl status nginx --no-pager

echo "==============================================="
echo "Etapa 2 completada correctamente."
echo "Node.js y Nginx instalados."
echo "==============================================="
###############################################################
# Etapa 3 - Despliegue de la aplicación
###############################################################

echo "==============================================="
echo "Etapa 3 - Despliegue de la aplicación"
echo "==============================================="

###############################################################
# Crear estructura de directorios
###############################################################

APP_DIR="/opt/mean-app"

mkdir -p $${APP_DIR}/public

###############################################################
# package.json
###############################################################

cat > $${APP_DIR}/package.json <<'EOF'
{
  "name": "terraform-mean-stack",
  "version": "1.0.0",
  "private": true,
  "main": "server.js",
  "scripts": {
    "start": "node server.js"
  },
  "dependencies": {
    "express": "^4.21.2"
  }
}
EOF

###############################################################
# server.js
###############################################################

cat > $${APP_DIR}/server.js <<'EOF'
const express = require("express");
const path = require("path");

const app = express();

const PORT = process.env.PORT || 3000;
const MONGODB_HOST = process.env.MONGODB_HOST || "No configurado";

app.use(express.static(path.join(__dirname, "public")));

app.get("/health", (req, res) => {
    res.json({
        status: "UP",
        service: "Terraform MEAN Stack",
        mongodb_host: MONGODB_HOST,
        port: PORT,
        timestamp: new Date().toISOString()
    });
});

app.get("/config", (req, res) => {
    res.json({
        mongodb_host: MONGODB_HOST,
        port: PORT
    });
});

app.listen(PORT, () => {
    console.log("Terraform MEAN Stack iniciado");
});
EOF

###############################################################
# index.html
###############################################################

cat > $${APP_DIR}/public/index.html <<'EOF'
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Terraform MEAN Stack</title>
<style>
body{
    font-family:Arial;
    background:#f4f6f9;
    margin:40px;
}
table{
    border-collapse:collapse;
}
td{
    padding:8px 15px;
    border-bottom:1px solid #ddd;
}
</style>
</head>
<body>

<h1>Terraform MEAN Stack</h1>

<h2>Servidor Operativo</h2>

<table>

<tr><td>Estado</td><td id="status"></td></tr>

<tr><td>Servicio</td><td id="service"></td></tr>

<tr><td>MongoDB</td><td id="mongodb"></td></tr>

<tr><td>Puerto</td><td id="port"></td></tr>

<tr><td>Fecha</td><td id="timestamp"></td></tr>

</table>

<script>

async function cargar(){

    const response = await fetch("/health");

    const data = await response.json();

    document.getElementById("status").textContent=data.status;
    document.getElementById("service").textContent=data.service;
    document.getElementById("mongodb").textContent=data.mongodb_host;
    document.getElementById("port").textContent=data.port;
    document.getElementById("timestamp").textContent=data.timestamp;

}

cargar();

</script>

</body>
</html>
EOF

###############################################################
# Archivo .env
###############################################################

cat > $${APP_DIR}/.env <<EOF
PORT=${app_port}
MONGODB_HOST=${mongodb_host}
EOF

###############################################################
# Instalar dependencias
###############################################################

cd $${APP_DIR}

npm install

###############################################################
# Permisos
###############################################################

chown -R ubuntu:ubuntu $${APP_DIR}

echo "==============================================="
echo "Etapa 3 completada correctamente."
echo "Aplicación desplegada."
echo "==============================================="
###############################################################
# Etapa 4 - Configuración de servicios
###############################################################

echo "==============================================="
echo "Etapa 4 - Configuración de servicios"
echo "==============================================="

###############################################################
# Servicio systemd
###############################################################

cat > /etc/systemd/system/mean-app.service <<EOF
[Unit]
Description=Terraform MEAN Stack Application
After=network.target

[Service]
Type=simple

User=ubuntu
Group=ubuntu

WorkingDirectory=/opt/mean-app

EnvironmentFile=/opt/mean-app/.env

ExecStart=/usr/bin/npm start

Restart=always
RestartSec=5

StandardOutput=journal
StandardError=journal

[Install]
WantedBy=multi-user.target
EOF

###############################################################
# Configuración de Nginx
###############################################################

cat > /etc/nginx/sites-available/default <<EOF
server {

    listen 80;

    server_name _;

    location / {

        proxy_pass http://127.0.0.1:${app_port};

        proxy_http_version 1.1;

        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto \$scheme;

    }

}
EOF

###############################################################
# Validar configuración de Nginx
###############################################################

nginx -t

###############################################################
# Recargar systemd
###############################################################

systemctl daemon-reload

###############################################################
# Habilitar aplicación
###############################################################

systemctl enable mean-app

###############################################################
# Iniciar aplicación
###############################################################

systemctl start mean-app

###############################################################
# Reiniciar Nginx
###############################################################

systemctl restart nginx

###############################################################
# Verificar servicios
###############################################################

systemctl --no-pager --full status mean-app

systemctl --no-pager --full status nginx

echo "==============================================="
echo "Terraform MEAN Stack instalada correctamente."
echo "==============================================="
