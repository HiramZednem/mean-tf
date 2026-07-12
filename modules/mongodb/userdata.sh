#!/bin/bash
###############################################################
# Archivo.......: userdata.sh
# Módulo........: mongodb
# Proyecto......: Terraform MEAN Stack
# Autor.........: Carlos Hiram Culebro Mendez, Hugo Eloy Vargas Escorcia, Martin Ramirez Aboytes, Elizabeth Angulo Pizan
# Curso.........: Maestría en DevOps - Herramientas DevOps - Ejercicio Grupal
# Última actualización:
#   Julio 2026
###############################################################

set -e

exec > >(tee /var/log/user-data.log)
exec 2>&1

echo "======================================="
echo "Inicio de configuracion de MongoDB"
date
echo "======================================="

###############################################################
# Actualizacion del sistema
###############################################################

apt-get update -y
apt-get upgrade -y

###############################################################
# Instalacion de dependencias
###############################################################

apt-get install -y \
    curl \
    gnupg \
    ca-certificates

###############################################################
# Llave GPG de MongoDB
###############################################################

curl -fsSL https://pgp.mongodb.com/server-7.0.asc | \
gpg --dearmor -o /usr/share/keyrings/mongodb-server-7.0.gpg

###############################################################
# Repositorio oficial MongoDB
###############################################################

echo "deb [ signed-by=/usr/share/keyrings/mongodb-server-7.0.gpg ] https://repo.mongodb.org/apt/ubuntu jammy/mongodb-org/7.0 multiverse" | \
tee /etc/apt/sources.list.d/mongodb-org-7.0.list

###############################################################
# Instalacion MongoDB
###############################################################

apt-get update -y

apt-get install -y mongodb-org

###############################################################
# Configuracion de MongoDB
###############################################################

sed -i 's/^  bindIp: .*/  bindIp: 0.0.0.0/' /etc/mongod.conf

###############################################################
# Habilitar servicio
###############################################################

systemctl enable mongod

systemctl restart mongod

###############################################################
# Verificacion
###############################################################

systemctl status mongod --no-pager

echo "======================================="
echo "MongoDB instaldo correctamente"
date
echo "======================================="