###############################################################
# Archivo.......: variables.tf
# Módulo........: web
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
  description = "Nombre del proyecto."
  type        = string
}

###############################################################
# Nombre de la instancia
###############################################################
variable "instance_name" {
  description = "Nombre de la instancia EC2."
  type        = string
}

###############################################################
# Tipo de instancia
###############################################################
variable "instance_type" {
  description = "Tipo de instancia EC2."
  type        = string
}

###############################################################
# Subred
###############################################################
variable "subnet_id" {
  description = "Identificador de la Subnet."
  type        = string
}

###############################################################
# Llave SSH
###############################################################
variable "key_name" {
  description = "Nombre del Key Pair."
  type        = string
}

###############################################################
# Security Group
###############################################################
variable "security_group_id" {
  description = "Security Group asociado a la instancia."
  type        = string
}

###############################################################
# Dirección IP pública
###############################################################
variable "associate_public_ip" {
  description = "Indica si la instancia tendrá IP pública."
  type        = bool
}

###############################################################
# Tamaño del volumen raíz
###############################################################
variable "root_volume_size" {
  description = "Tamaño del volumen raíz (GB)."
  type        = number
}

###############################################################
# Tipo del volumen raíz
###############################################################
variable "root_volume_type" {
  description = "Tipo del volumen EBS."
  type        = string
}

###############################################################
# Eliminar volumen al destruir
###############################################################
variable "delete_on_termination" {
  description = "Eliminar el volumen al destruir la instancia."
  type        = bool
}

###############################################################
# Codename de Ubuntu
###############################################################
variable "ubuntu_codename" {
  description = "Codename de Ubuntu utilizado para localizar la AMI."
  type        = string
}

###############################################################
# Puerto de la aplicación
###############################################################
variable "web_app_port" {
  description = "Puerto donde se ejecutará la aplicación Node.js."
  type        = number
}

###############################################################
# Dirección IP privada de MongoDB
###############################################################
variable "mongodb_host" {
  description = "Dirección IP privada del servidor MongoDB."
  type        = string
}