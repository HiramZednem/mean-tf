###############################################################
# Archivo.......: variables.tf
# Módulo........: security
# Proyecto......: Terraform MEAN Stack
# Autor.........: Carlos Hiram Culebro Mendez, Hugo Eloy Vargas Escorcia, Martin Ramirez Aboytes, Elizabeth Angulo Pizan
# Curso.........: Maestría en DevOps - Herramientas DevOps - Ejercicio Grupal
# Última actualización:
#   Julio 2026
###############################################################

###############################################################
# Nombre del proyecto
###############################################################
variable "project_name" {
  description = "Nombre del proyecto utilizado para nombrar y etiquetar los Security Groups."
  type        = string
}

###############################################################
# VPC donde se crearán los Security Groups
###############################################################
variable "vpc_id" {
  description = "Identificador de la VPC donde se crearán los Security Groups."
  type        = string
}

###############################################################
# Dirección IP autorizada para acceso SSH
###############################################################
variable "my_ip" {
  description = "Dirección IP pública autorizada para conectarse por SSH."
  type        = string
}